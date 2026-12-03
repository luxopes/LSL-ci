load release_crypto as crypto

OFFICIAL = "https://lsl.lux-ai.cz/packages"
OFFICIAL_KEY = "61ee7f7d09e75279cebadf0e5080d200c32e68990ac6458e6bce67a51f3cd49d"

function key(server):
    configured = OFFICIAL_KEY if server == OFFICIAL else __lsl_getenv("LSL_REGISTRY_PUBLIC_KEY")
    if configured == None or configured == "":
        return None
    end
    if len(configured) != 64:
        Error(PackageError: "registry public key must have 64 lowercase hex digits")
    end
    decoded = crypto.hex_bytes(configured)
    if decoded == None:
        Error(PackageError: "registry public key must have 64 lowercase hex digits")
    end
    return decoded
end

function bytes(text):
    result = __lsl_byte_zeros(__lsl_text_byte_length(text))
    for i in rang(len(result)):
        result[i] = __lsl_text_byte(text, i)
    end
    return result
end

function verify(public_key, filename, digest, signature):
    signature = signature.strip()
    if len(signature) != 128:
        Error(PackageError: "invalid Ed25519 signature encoding for " + filename)
    end
    signature_bytes = crypto.hex_bytes(signature)
    if signature_bytes == None:
        Error(PackageError: "invalid Ed25519 signature encoding for " + filename)
    end
    message = "LSL-PACKAGE-REGISTRY-V1\n" + filename + "\n" + digest + "\n"
    if not crypto.ed25519_verify(signature_bytes, bytes(message), public_key):
        Error(PackageError: "registry signature verification failed for " + filename)
    end
end

function digest(content):
    return crypto.sha256_hex(bytes(content))
end
