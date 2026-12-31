# ENIDA v151

*One sees. The swarm learns. She protects.*

ENIDA watches the network traffic and logs of a machine and reports attacks as they happen: scans, brute force, lateral
movement, beacons, DNS and DHCP tricks, attempts to switch security tools off, and more. It is written in C++ and runs on
the machine itself.

**This free version shares what it sees with the ENIDA platform** — that is what makes it free. And you get something
back: what all other ENIDA installations see, your ENIDA knows too, so it recognises an attacker before it reaches you. It shares attacker data only: the attacking address, the kind of attack, when it was
seen. Never your files, never what you browse, never your computer's name or address: each installation is known to the
platform only by a random ID (such as `c-3f2a91c077de`). Organisations that want to choose what they share use ENIDA
Business.

## Install in one line

**Linux and macOS** (in a terminal):

```
curl -fsSL https://github.com/TheCodingCompany/enida/releases/download/v151/install.sh | sudo sh
```

**Windows:** download and run [`enida-windows-setup.exe`](https://github.com/TheCodingCompany/enida/releases/download/v151/enida-windows-setup.exe).

That is all: no account, no server, no questions. ENIDA runs as a background service, starts with the computer, joins
the ENIDA platform by itself and shares what it sees there. To see the alerts: `enida-dashboard` (Linux, macOS) or *ENIDA dashboard* in the
Start menu (Windows); it opens in your browser and is reachable only from the computer itself.

**With your package manager.** Debian and Ubuntu, with updates through `apt upgrade`:

```
sudo install -d -m 755 /etc/apt/keyrings
sudo curl -fsSL https://github.com/TheCodingCompany/enida/releases/latest/download/enida-repo-key.asc -o /etc/apt/keyrings/enida.asc
sudo curl -fsSL https://github.com/TheCodingCompany/enida/releases/latest/download/enida.sources -o /etc/apt/sources.list.d/enida.sources
sudo apt update && sudo apt install enida
```

Fedora, RHEL and AlmaLinux:

```
sudo rpm --import https://github.com/TheCodingCompany/enida/releases/latest/download/enida-repo-key.asc
sudo dnf install --setopt=localpkg_gpgcheck=1 https://github.com/TheCodingCompany/enida/releases/latest/download/enida-linux-x86_64.rpm
sudo systemctl enable --now nad nad-learn.timer nad-workloads.timer
```

The one-line installer is a short script you can read first. It downloads the package for your system from this release,
checks it against the SHA-256 written in the script, and only then installs it.

## Downloads

| System | File | What it is |
|---|---|---|
| Linux, macOS | `install.sh` | The one-line installer above |
| Windows 10/11 (x64) | `enida-windows-setup.exe` | Installer: ENIDA as a Windows service, Start menu shortcuts |
| | `enida-windows-x86_64.zip` | The same files, without installer |
| Linux x86_64 (systemd) | `enida-linux-x86_64.sh` | The installer itself, signed (Debian 12, Ubuntu 22.04/24.04, Fedora 42, RHEL/AlmaLinux 9/10) |
| | `enida-linux-x86_64.tar.gz` | The signed package inside it |
| macOS 13+ (Apple silicon) | `enida-macos-arm64.tar.gz` | Background service (LaunchDaemon) and dashboard |
| All | `SHA256SUMS.txt`, `SHA256SUMS.txt.asc` | Checksums, and their PGP signature |
| Debian, Ubuntu | `enida_151_amd64.deb`, `Packages`, `InRelease`, `enida.sources` | The apt repository (above): package and signed lists |
| Fedora, RHEL | `enida-linux-x86_64.rpm` | The package, signed with the repository key |
| All | `enida-repo-key.asc` | The key of the package repository |
| All | `enida-latest.txt` | The newest version, signed: what ENIDA reads to tell you about updates |

## Verify before you run

Every file can be checked three ways (details in [SECURITY.md](https://github.com/TheCodingCompany/enida/blob/main/SECURITY.md)):

```
curl -fsSLO https://raw.githubusercontent.com/TheCodingCompany/enida/main/ENIDA-release-key.asc
gpg --import ENIDA-release-key.asc        # fingerprint 34FA DA5D 5AB0 2ED7 A640  339C 0B7E 0A00 5066 99C5
gpg --verify SHA256SUMS.txt.asc SHA256SUMS.txt
sha256sum --ignore-missing -c SHA256SUMS.txt
gh attestation verify <file> --repo TheCodingCompany/enida
```

The Linux package also carries a signed manifest that the installer and `nad-update` check against the ENIDA release key.
On Windows, right-click the installer → *Properties* → *Digital Signatures*: it is signed by **The Coding Company B.V.**

## More about each system

**Windows.** ENIDA runs as the service *ENIDA* (Services → ENIDA; it starts with Windows and restarts after a failure) and
reads the Security and System event logs, the connections the Windows firewall stops, and every connection the computer
makes itself, per program.
*ENIDA status* in the Start menu shows whether the service runs and its last log lines.

**Linux.** The service is `nad` (`systemctl status nad`), with only the rights to see packets and read logs. It picks the
network interface and the log files itself (`/etc/nad/options`). Later versions: `sudo nad-update enida-linux-x86_64.sh`,
which only accepts packages signed with the ENIDA release key and can roll back.
*For organisations:* run `sudo bash enida-linux-x86_64.sh gateway` on one server for a shared dashboard over HTTPS, then
`... connect` on every machine with the code from that dashboard. What one machine sees, the others then know.

**macOS.** The service is `com.enida.nad` (`sudo launchctl print system/com.enida.nad`), watching the interface of the
default route. Remove: `sudo /usr/local/enida/uninstall.sh`.

## Good to know

- **Windows:** the installer is signed by The Coding Company B.V. If SmartScreen asks, *More info* shows our name; then
  *Run anyway*.
- **macOS:** install with the one-line installer above (Apple silicon, macOS 13 or later).
- **Updates:** ENIDA tells you itself when a new version is out: in the dashboard, and in its log. Once a day it reads a
  small file on this release page, signed with the ENIDA release key. It sends nothing but its version number, and it never
  installs anything by itself: you choose when. Organisations can point it at a mirror of their own, or switch it off
  (`--update-check off`).

## Changes in v151

- **Network floods and reflection, measured in full.** Every release is now tested against every kind of network
  denial-of-service ENIDA knows, with real tools and real services:
  - floods seen only through sFlow, as a switch samples them;
  - emptying a DHCP or DHCPv6 address pool;
  - taking away every new IPv6 address (THC-IPv6);
  - reflection through DNS, NTP, memcached, SSDP, CLDAP, chargen and SNMP;
  - your own DNS or memcached service being abused as an amplifier;
  - a machine sending packets out with forged senders.

  That is 80 and 90 attacks per release, next to ordinary traffic that must stay quiet, such as a Monday morning of DHCP
  renewals or many machines starting at once after a power cut.
- **The real rate of a flood.** A flood seen through sFlow is now reported at its real rate. Before, a flood of 120,000
  packets a second could be reported as "about 50k": the threshold, not the flood.

## Changes in v150

- **Windows sees its own connections.** ENIDA now sees every connection a Windows computer makes or accepts, with the
  program and the amount of data, through Windows' own event tracing: no driver and no extra software. So it notices on an
  ordinary PC what was only visible on the network before, such as a program that keeps calling home at a fixed rhythm.
- **Scans, measured.** Every release is now tested against real scans with nmap, from outside and from inside the network,
  done a different way each run. Looking for computers and scanning their ports were found in 60 of 60 runs, with no false
  alarms. A sweep that spreads its targets over several ports is now recognised too.
- **Vulnerability scanners, also in disguise.** Some scanners call themselves a web browser. ENIDA now recognises them by what
  they do: many kinds of attack on many pages of one site within a minute. Tested with nmap, Nikto and gobuster: found in 60
  of 60 runs, no false alarms.
- **SYN floods from real tools.** ENIDA now also counts the connection requests themselves, so a SYN flood is recognised even
  when each forged sender repeats the same request over and over, the way nping does. Every release is tested against six kinds
  of SYN flood.

## Changes in v149

- **Windows sees what its firewall stops.** The installer asks Windows to record the connections its firewall blocks, and
  ENIDA reads them: port scans and attempts on closed ports against a Windows computer are now alerts, with no driver
  and no extra software. Uninstalling puts that Windows setting back as it was.
- **Install with apt or dnf.** Debian and Ubuntu can now `apt install enida` straight from this release page, and get new
  versions with `apt upgrade`; Fedora, RHEL and AlmaLinux install the signed rpm with `dnf`. Both join the ENIDA platform by
  themselves, like the one-line installer.
- **English installers.** The Windows installer speaks English, and Dutch on a Dutch Windows; the Linux installer follows
  the system language the same way. Next to LEESMIJ.txt there is now README.txt.

## Changes in v148

- ENIDA tells you when a new version is out, in the dashboard and in its log, with a link to the release notes. A security
  update is shown as such.
- Every release now carries `enida-latest.txt`: the newest version, signed with the ENIDA release key.
- `nad update-check` checks by hand.

## Changes in v147

- The first production release: the same programs as v146, checked in full again, with a tidier gateway inside.

## Changes in v146

- Installing never waits for ever when the ENIDA platform is busy: after a minute it goes on, and joins on a later run.
- Windows: only the ENIDA service and administrators can read its key, not the other users of the computer.
- Linux: `connect` (to a gateway of your own) also works on a machine that joined the platform first.
- The platform keeps even less: no names of virtual machines or containers from the free version.

## Changes in v145.1

- Clearer texts in the Windows installer and in the read-me files for Windows and macOS. The programs are the same as in
  v145.

## Changes in v145

- The free version joins the ENIDA platform by itself when it is installed and shares attacker data there, on Windows,
  Linux and macOS. Each installation is known only by a random ID; no machine name and no address are kept.
- v144 was withdrawn: it shared nothing.

## Also new since v143 (from the withdrawn v144)

- Logs on exFAT/FAT disks are no longer read twice after a copy-and-truncate rotation.
- Release packages no longer contain the dashboard demonstration with made-up attacks.
- Windows: ENIDA runs as a real Windows service, with a new installer.
- Linux installs on its own in one line, without a gateway; connecting to a gateway is `connect`.
- A package for macOS.
- Releases are signed: PGP over the checksums, build provenance from GitHub, a signed manifest in the Linux package, and
  Authenticode on Windows.

## Reporting

Security issues: privately, as described in [SECURITY.md](https://github.com/TheCodingCompany/enida/blob/main/SECURITY.md). Everything else: the Issues tab.
