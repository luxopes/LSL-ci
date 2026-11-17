# Configuring a machine from a normal LSL program. It changes the host
# (hostname, timezone, locale, packages, users, services) and needs root,
# so without the --apply argument it only prints the plan:
#     lsl system_setup.lsl            # dry run, changes nothing
#     sudo lsl system_setup.lsl --apply
load system

PACKAGES = ["git", "curl", "ca-certificates", "openssh-server"]

if "--apply" not in args:
    print "Dry run, nothing is changed. Planned steps:"
    print "  hostname luxos, timezone Europe/Prague, locale C.UTF-8"
    print "  refresh the package index, install", ", ".join(PACKAGES)
    print "  group developers, user lux (/usr/local/bin/luxsh; developers, sudo)"
    print "  /etc/motd, enable ssh.service"
    print "Run again with --apply (as root) to change this machine."
    exit(0)
end

call system.set_hostname("luxos")
call system.set_timezone("Europe/Prague")
call system.set_locale("C.UTF-8")
call system.refresh()
for package in PACKAGES:
    backend = system.install(package)
    print package, "installed by", backend
end

call system.ensure_group("developers")
call system.ensure_user("lux", "/usr/local/bin/luxsh", ["developers", "sudo"])
call system.write_file("/etc/motd", "Welcome to LuxOS\n", "0644")
call system.enable_service("ssh.service")
