# ENIDA v146 — first public release (early access)

*One sees. The swarm learns. She protects.*

ENIDA watches the network traffic and logs of a machine and reports attacks as they happen: scans, brute force, lateral
movement, beacons, DNS and DHCP tricks, attempts to switch security tools off, and more. It is written in C++ and runs on
the machine itself.

**This free version shares what it sees with the ENIDA platform** — that is what makes it free. And you get something
back: what all other ENIDA installations see, your ENIDA knows too, so it recognises an attacker before it reaches you. It shares attacker data only: the attacking address, the kind of attack, when it was
seen. Never your files, never what you browse, never your computer's name or address: each installation is known to the
platform only by a random ID (such as `c-3f2a91c077de`). Organisations that want to choose what they share use ENIDA
Business.

This is the first release outside our own servers, for **Windows, Linux and macOS**. The Linux build has run on our own
servers through many versions; Windows and macOS are new. Read *Known limitations* before you install.

## Install in one line

**Linux and macOS** (in a terminal):

```
curl -fsSL https://github.com/TheCodingCompany/enida/releases/download/v146/install.sh | sudo sh
```

**Windows:** download and run [`enida-windows-setup.exe`](https://github.com/TheCodingCompany/enida/releases/download/v146/enida-windows-setup.exe).

That is all: no account, no server, no questions. ENIDA runs as a background service, starts with the computer, joins
the ENIDA platform by itself and shares what it sees there. To see the alerts: `enida-dashboard` (Linux, macOS) or *ENIDA dashboard* in the
Start menu (Windows); it opens in your browser and is reachable only from the computer itself.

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
reads the Security and System event logs.
*ENIDA status* in the Start menu shows whether the service runs and its last log lines.

**Linux.** The service is `nad` (`systemctl status nad`), with only the rights to see packets and read logs. It picks the
network interface and the log files itself (`/etc/nad/options`). Later versions: `sudo nad-update enida-linux-x86_64.sh`,
which only accepts packages signed with the ENIDA release key and can roll back.
*For organisations:* run `sudo bash enida-linux-x86_64.sh gateway` on one server for a shared dashboard over HTTPS, then
`... connect` on every machine with the code from that dashboard. What one machine sees, the others then know.

**macOS.** The service is `com.enida.nad` (`sudo launchctl print system/com.enida.nad`), watching the interface of the
default route. Remove: `sudo /usr/local/enida/uninstall.sh`.

## Known limitations of this early access release

- **Windows:** the installer and `nad.exe` are signed with Authenticode by The Coding Company B.V. (Microsoft Artifact
  Signing). As a new publisher, SmartScreen may still show a warning for the first downloads until the signature has built
  up reputation (*More info* shows our name; then *Run anyway*). The service and the event log reading were tested under
  Wine, not yet on many real Windows machines; please report what you see.
- **macOS:** not yet notarized by Apple; the one-line installer works, opening the download from Finder does not. Apple silicon only. The LaunchDaemon install has not yet been tested on many Macs.
- **Language:** the installers and some texts (the Windows read-me, installer messages) are in Dutch for now; English follows.
- **Updates:** this version does not tell you yet when a new one is out. Watch this repository's releases.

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
