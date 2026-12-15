# 06 — Networking and SSH

**Status:** In progress

## Network configuration
```bash
ip addr
ip route
ip link
hostname -I
```

## Connectivity and name resolution
```bash
ping -c 4 127.0.0.1
getent hosts example.com
curl -I https://example.com
```

Some environments block ICMP; a failed ping does not necessarily mean a service is unreachable.

## Ports and sockets
```bash
ss -tulpen
ss -lnt
```

## SSH
```bash
ssh -V
ssh user@server-address
```

Never commit private keys, passwords, or tokens. Protect private keys with appropriate permissions and verify host fingerprints before accepting a new host.

## Practice tasks
- [ ] Identify the default route.
- [ ] Inspect interface addresses.
- [ ] Resolve a hostname.
- [ ] Identify listening TCP ports.
- [ ] Connect to a lab VM over SSH.
- [ ] Diagnose a connection failure by checking route, DNS, firewall, service, and credentials.

Only scan or connect to systems you own or are explicitly authorized to administer. Redact addresses and host details from evidence.
