# ISO-Profil

EddyOS baut seine Live-ISO mit [archiso](https://wiki.archlinux.org/title/Archiso). Statt ein
komplettes Profil zu kopieren, nimmt `build.sh` das offizielle Profil `releng` und legt nur die
EddyOS-Änderungen darüber. Neue archiso-Versionen kommen so automatisch mit.

| Datei | Zweck |
| --- | --- |
| `build.sh` | Setzt das Profil zusammen und ruft `mkarchiso` auf |
| `packages.x86_64` | Pakete zusätzlich zu releng (Plasma, Programme, Treiber) |
| `profiledef.append.sh` | Name, Label und Dateirechte der ISO |
| `airootfs/` | Dateien, die so ins Live-System kommen |
| `users/*.append` | Live-Benutzer `eddy` ohne Passwort, mit sudo |
| `keyring/` | CachyOS-Schlüssel für den Build-Rechner |
| `airootfs/etc/xdg/calamares/` | Ablauf und Module des Installers |
| `airootfs/usr/local/share/calamares/branding/eddyos/` | Design des Installers (Logo, Farben, Diashow) |
| `airootfs/usr/local/bin/eddyos-installer` | Startet den Installer mit Root-Rechten |
| `airootfs/usr/local/bin/eddyos-live-cleanup` | Räumt beim Installieren alles weg, was nur die Live-ISO braucht |

## Was die ISO kann (in einer VM getestet, noch nicht auf echter Hardware)

- Startet per UEFI und altem BIOS direkt in KDE Plasma 6 (Wayland), angemeldet als `eddy`.
- Deutsch als Sprache und Tastatur, alle anderen Sprachen sind vorhanden.
- CachyOS-Kernel (`linux-cachyos`) aus dem allgemeinen CachyOS-Repo, läuft auf jeder 64-Bit-CPU.
- Firefox, Dolphin, Konsole, NetworkManager, PipeWire.
- Installer (Calamares, noch ungetestet): startet nach der Anmeldung von selbst und steht im Startmenü
  als „EddyOS installieren“. Er kopiert das Live-System auf die Festplatte, also ohne Internet.
  btrfs, auf Wunsch verschlüsselt, Bootloader GRUB für UEFI und BIOS.

Noch nicht dabei: CPU-optimierte Repos, Limine mit Snapshots, EddyOS-Design. Siehe [Roadmap](../docs/de/roadmap.md).

## Installer

Das Paket `cachyos-calamares` bringt Calamares samt CachyOS-Vorgaben in `/etc/calamares` mit.
Die lassen wir unangetastet: `eddyos-installer` ruft `calamares -X` auf, so liest Calamares zuerst
unsere Dateien aus `/etc/xdg/calamares` und `/usr/local/share/calamares`. Module ohne eigene Datei
nehmen die Vorgabe des Pakets.

Ablauf beim Installieren: Live-Abbild entpacken, Live-Benutzer `eddy` löschen, `eddyos-live-cleanup`
(Kernel nach `/boot`, Live-Dienste und archiso-Hooks entfernen, Root sperren, CachyOS-Repo und
Schlüssel einrichten), dann initramfs, Benutzer, GRUB.

## Selbst bauen

Auf einem Arch-System (oder in einem Arch-Container mit `--privileged`):

```bash
sudo pacman -S archiso
sudo ./iso/build.sh
```

Die ISO landet in `out/`. Zum Testen ohne USB-Stick:

```bash
run_archiso -u -i out/eddyos-*.iso
```
