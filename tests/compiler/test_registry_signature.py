#!/usr/bin/env python3
"""Exercise the Linux package CLI against an isolated, signed registry."""

import functools
import hashlib
import http.server
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import threading


class QuietHandler(http.server.SimpleHTTPRequestHandler):
    def log_message(self, *args):
        pass


def test(cli, work):
    key = work / "key.pem"
    subprocess.run(["openssl", "genpkey", "-algorithm", "ED25519", "-out", key], check=True)
    public = subprocess.check_output(["openssl", "pkey", "-in", key, "-pubout", "-outform", "DER"])[-32:]
    root = work / "registry"
    root.mkdir()
    home = work / "home"
    home.mkdir()

    def publish(filename, body):
        digest = hashlib.sha256(body).hexdigest()
        message = work / "message"
        message.write_bytes(f"LSL-PACKAGE-REGISTRY-V1\n{filename}\n{digest}\n".encode())
        signature = subprocess.check_output(["openssl", "pkeyutl", "-sign", "-rawin", "-inkey", key, "-in", message])
        (root / filename).write_bytes(body)
        (root / f"{filename}.sig").write_text(signature.hex() + "\n")
        if filename.endswith(".lsl"):
            (root / filename).with_suffix(".sha256").write_text(digest + "\n")
        return digest

    body = b'function greeting():\n    return "hello"\nend\n'
    digest = publish("signed_demo.lsl", body)
    original_signature = (root / "signed_demo.lsl.sig").read_bytes()
    publish("second_demo.lsl", body)
    catalog = json.dumps({"schema": 1, "packages": [
        {"name": "signed_demo", "version": "1.0.0", "description": "Příručka", "license": "MIT",
         "source": "signed_demo.lsl", "sha256": digest, "size": len(body)}]}, ensure_ascii=False).encode()
    publish("catalog.json", catalog)

    handler = functools.partial(QuietHandler, directory=root)
    with http.server.ThreadingHTTPServer(("127.0.0.1", 0), handler) as server:
        worker = threading.Thread(target=server.serve_forever, daemon=True)
        worker.start()
        env = {**os.environ, "HOME": str(home), "LSL_REGISTRY": f"http://127.0.0.1:{server.server_port}",
               "LSL_REGISTRY_PUBLIC_KEY": public.hex()}

        def run(*args, failure=None, key_override=None):
            test_env = env if key_override is None else {**env, "LSL_REGISTRY_PUBLIC_KEY": key_override}
            result = subprocess.run([cli, *args], env=test_env, capture_output=True, text=True, timeout=30)
            if failure is None:
                assert result.returncode == 0, (args, result.stderr, result.stdout)
            else:
                assert result.returncode != 0 and failure in result.stderr, (args, result.stderr, result.stdout)
            return result.stdout

        try:
            installed = home / ".local/lib/lsl/stdlib/signed_demo.lsl"
            assert "signed_demo" in run("search", "signed_demo")
            run("install", "signed_demo")
            assert installed.read_bytes() == body
            assert digest in run("origin", "signed_demo")

            replacement = body.replace(b"hello", b"other")
            (root / "signed_demo.lsl").write_bytes(replacement)
            run("update", "signed_demo", failure="SHA-256 mismatch")
            (root / "signed_demo.sha256").write_text(hashlib.sha256(replacement).hexdigest() + "\n")
            run("update", "signed_demo", failure="registry signature verification failed")
            assert installed.read_bytes() == body

            publish("signed_demo.lsl", replacement)
            run("update", "signed_demo")
            assert installed.read_bytes() == replacement
            (root / "signed_demo.lsl.sig").unlink()
            run("update", "signed_demo", failure="download failed")
            (root / "second_demo.lsl.sig").write_bytes(b"xx\n")
            run("install", "second_demo", failure="invalid Ed25519 signature encoding")
            (root / "second_demo.lsl.sig").write_bytes(original_signature)
            run("install", "second_demo", failure="registry signature verification failed")
            publish("second_demo.lsl", body)
            run("install", "second_demo", failure="registry signature verification failed", key_override="00" * 32)

            (root / "catalog.json").write_bytes(catalog + b"\n")
            run("search", "signed_demo", failure="registry signature verification failed")
            # Existing unsigned custom registries are still supported when no key is configured.
            run("install", "second_demo", key_override="")
        finally:
            server.shutdown()
            worker.join()


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="lsl-registry-") as directory:
        test(Path(sys.argv[1]).resolve(), Path(directory))
    print("Signed registry install, update and search passed")
