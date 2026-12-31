# ENIDA™ — Enterprise Network Intelligence Defence Architecture

**One sees. The swarm learns. She protects.**

ENIDA is a native, network-first intrusion detection system (IDS) and attack detector for servers,
data centers, businesses and home users. It watches network traffic and logs, detects attacks in
real time, and shares what it learns across every ENIDA sensor, so that one sensor seeing an
attacker helps all the others recognize it.

> **Latest release:** [ENIDA for Windows, Linux and macOS](https://github.com/TheCodingCompany/enida/releases/latest).
> Watch or star this repository to hear about new releases.

## Install

**Linux and macOS**, in a terminal:

```
curl -fsSL https://github.com/TheCodingCompany/enida/releases/latest/download/install.sh | sudo sh
```

**Windows:** download and run
[enida-windows-setup.exe](https://github.com/TheCodingCompany/enida/releases/latest/download/enida-windows-setup.exe)
(signed by The Coding Company B.V.).

**With apt** (Debian, Ubuntu; updates come with `apt upgrade`):

```
sudo install -d -m 755 /etc/apt/keyrings
sudo curl -fsSL https://github.com/TheCodingCompany/enida/releases/latest/download/enida-repo-key.asc -o /etc/apt/keyrings/enida.asc
sudo curl -fsSL https://github.com/TheCodingCompany/enida/releases/latest/download/enida.sources -o /etc/apt/sources.list.d/enida.sources
sudo apt update && sudo apt install enida
```

**With dnf** (Fedora, RHEL, AlmaLinux): see the [release notes](https://github.com/TheCodingCompany/enida/releases/latest).

No account and no server needed. ENIDA runs as a background service. The free version shares attacker data
(attacking address, kind of attack, time; never files, never your computer's name or address) with the ENIDA platform; that is
what makes it free. In return your ENIDA knows what all other installations see, so it recognises attackers before they
reach you; `enida-dashboard` (or *ENIDA dashboard* in the Windows Start menu) shows the alerts
in your browser, and tells you when a new version is out (it never installs one by itself). How to check a download before you run it: [SECURITY.md](SECURITY.md). All files and
the release notes: [Releases](https://github.com/TheCodingCompany/enida/releases).

---

## Why ENIDA

- **Network first.** Detection from network traffic (live interface, pcap/pcapng, NetFlow, sFlow),
  with logs as an extra layer of detail: syslog, web server logs, Zeek and Windows Event Log. On Windows it also
  sees every connection the PC makes, per program, and what the Windows firewall stops, without any driver.
- **The swarm.** Sensors share attacker signals through a gateway, within one organization, across
  sites and data centers, and (optionally) with the wider ENIDA community. Evidence is weighed per
  independent source, so a single compromised sensor cannot poison the rest.
- **A human stays in control.** ENIDA detects and recommends; blocking always needs a human's
  approval, and it is time-limited.
- **Native and lightweight.** Written in modern C++17, with no runtime, no JVM, no Python and no
  cloud dependency. In our lab it handles 20 Gbit/s of traffic on a single CPU core.
- **Runs without root.** It runs as an unprivileged service user with only the capabilities it needs.
  It also has an observe-only mode for cautious rollouts.

## What it detects

Port scans and service probing · SSH, RDP and web login brute force · password spraying ·
web attacks and secret-file probing · command-and-control (C2) beaconing · DNS abuse and tunneling ·
Kerberos attacks (AS-REP roasting, Kerberoasting, pass-the-hash patterns) · DCE/RPC abuse ·
rogue DHCP/DHCPv6 and layer-2 attacks · network floods, reflection and amplification (also through sFlow) ·
data exfiltration patterns · attempts to disable updates or antivirus. Coverage is mapped to **MITRE ATT&CK**, with the
evidence for each technique; every release is tested again against real attacks.

## Integrations

Splunk (HEC) · Microsoft Sentinel · IBM QRadar · Elastic · Google SecOps (Chronicle) ·
syslog (CEF/JSON, also over TLS) · webhooks · STIX/TAXII · ServiceNow · Zabbix · PRTG ·
SolarWinds · Suricata and Sigma · firewalls and routers (Fortinet, Palo Alto, Cisco, MikroTik,
OPNsense, F5 and more) · **MCP** for AI assistants (read-only by design).

## Dashboard

A live attack map, incidents with explanations, recommended mitigations, a list of agents and what
each one learned, and a mobile admin app (PWA) for emergency control on the go.

## Editions (coming soon)

| | **ENIDA Community** | **ENIDA Business** |
|---|---|---|
| Price | Free | Paid subscription |
| For | Home users and consumers | Companies, MSPs, data centers |
| Threat sharing | Always on: anonymized attacker signals are shared with the ENIDA platform. That is what makes it free. | Your choice: share, share within your own organization only, or not at all |
| Multi-site / multi-datacenter | — | ✓ |
| SIEM integrations, central policy, support | — | ✓ |

ENIDA Community shares only what is needed to recognize attackers, such as the attacker's address,
the kind of attack and the time. It never shares your own address, user names, host names or the
content of your traffic.

## Platforms

Linux (x86_64, ARM64) · Windows 10/11 and Windows Server (as a Windows service) · macOS ·
containers and Kubernetes.

## Security of ENIDA itself

Signed releases with rollback, a software bill of materials (SBOM), reproducible builds, hardened
builds (memory guards, ASLR), continuous fuzzing of the parsers, and tamper-evident, signed alert
chains. Every release lists its SHA-256 checksums. See [SECURITY.md](SECURITY.md) to report a
vulnerability.

## Get in touch

- Website: *coming soon*
- Early access, partnerships and press: open an issue or contact us via the
  [TheCodingCompany](https://github.com/TheCodingCompany) profile.

---

**Keywords:** intrusion detection system, IDS, network anomaly detection, NIDS, threat
intelligence sharing, collaborative security, port scan detection, brute force detection,
C2 beacon detection, SIEM integration, MITRE ATT&CK, Windows security, Linux security,
data center security, open threat exchange, swarm security.

ENIDA™ is a trademark of its owner. © 2026 TheCodingCompany. All rights reserved.
