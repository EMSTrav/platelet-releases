<p align="center">
  <a href="https://platelet.wilkerson.app"><img src="img/banner.png" alt="Platelet, best for YOUR media"></a>
</p>

<h3 align="center"><a href="https://github.com/EMSTrav/platelet-releases/releases/latest/download/Platelet-Setup.exe">Download for Windows</a> · <a href="https://github.com/EMSTrav/platelet-releases/releases/latest/download/Platelet-x86_64.AppImage">Download for Linux</a></h3>
<p align="center">Free. 64-bit Windows 10 and 11, about 29 MB. Linux on x86-64, about 35 MB.<br><a href="https://platelet.wilkerson.app">Website</a> · <a href="https://github.com/EMSTrav/platelet-releases/releases">All versions</a> · <a href="https://github.com/EMSTrav/platelet-releases/issues">Report a problem</a></p>

![The film Big Buck Bunny playing in Platelet](img/film.webp)
<sub>Big Buck Bunny, © 2008 Blender Foundation, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/)</sub>

**Films with DTS or TrueHD sound stay silent in Chrome, Edge and Firefox. In Platelet, you hear them from your own local media
or a Pley server.**

Platelet is a free web browser for your own films and music. Its engine is written from scratch in
[Blood](https://blood-lang.org). There is no Chromium in it.

## What the others don't play

| Platelet plays | Chrome 159, Edge 159 and Firefox 162 |
|---|---|
| Films with DTS sound. DTS-HD Master Audio, too: up to 7.1, without audible loss | The picture, without sound |
| Films with Dolby TrueHD sound, up to 7.1, without loss | The picture, without sound |
| Xvid and DivX 5 films in AVI files | No |
| MPEG-2 films in VOB files | No |
| Apple Lossless and AIFF music | No |
| WMA 1 and 2 music | No |

We opened the same files in the other three on Windows in December 2026.

## What it plays

| Plays | Good to know |
|---|---|
| H.265 (HEVC), 8 and 10 bit, up to 4096 x 2304 | On Windows with Microsoft's HEVC Video Extensions, which many PCs already have. Settings, About says whether it plays on yours. On Linux with the libavcodec of your system, versions 59 to 62 |
| H.264, AV1, VP9, MPEG-2, Xvid and DivX 5 | In MKV, MP4, MOV, WebM, TS, VOB, MPG and AVI files |
| HDR10 and HLG | On Windows in HDR, if the screen has it turned on. In natural colors everywhere else |
| Surround sound, 5.1 and 7.1 | For speakers, and for headphones with Dolby Atmos turned on. Atmos films play as the 5.1 or 7.1 inside them |
| DTS, Dolby TrueHD, AC-3 and E-AC-3 sound | TrueHD without loss, and DTS-HD Master Audio without audible loss |
| FLAC, Apple Lossless, MP3, AAC, Opus, Ogg Vorbis, WAV, AIFF, WMA 1 and 2 | Your music |
| **Not** WMV and ProRes films | You hear them, but there is no picture yet |
| **Not** Netflix and other copy-protected video | Platelet has no licensed copy protection |

Found a file that won't play? [Tell us](https://github.com/EMSTrav/platelet-releases/issues).

Have a Pley server? The more Platelet plays by itself, the less your server has to convert. Films load up to two minutes ahead. No server? Type
the path of a folder into the address bar and pick a file.

## What else is in it

- **Ads and trackers left out** from the first page, YouTube's own ads as well.
- **Chrome's shortcuts.** Your hands already know them.
- **Tabs you can find again.** One search for tabs, bookmarks and the pages you visited. After a restart, every window is back where it was.
- **Pages side by side**, up to four in one window.
- **Eight colors**, dark and light.
- **Passwords, addresses and bookmarks**, with import from Chrome, Edge, Firefox and others.
- **Small plugins**, three files at most. Platelet tells you what one may do before you add it.
- **No account and no usage statistics.**

## Linux

Download the [AppImage](https://github.com/EMSTrav/platelet-releases/releases/latest/download/Platelet-x86_64.AppImage), make it executable and open it. Or install Platelet for yourself with this
line, which also updates it:

```sh
curl -fsSL https://raw.githubusercontent.com/EMSTrav/platelet-releases/main/install.sh | sh
```

It needs x86-64 with AVX2 and glibc 2.34 or later, from 2021. Only on Windows so far: films on the graphics card, HDR on HDR screens, passkeys of a
phone, Windows Hello, and a profile that is encrypted on the disk. So on Linux, whoever can read your files can read your history and cookies. 0.8.0
is the first release for Linux: [tell us what breaks](https://github.com/EMSTrav/platelet-releases/issues).

## Before you install

> [!WARNING]
> Platelet is in alpha, and nobody outside the project has reviewed its security. Keep using your present browser for banking and other
> important accounts.

- **Windows will warn you.** The installer isn't signed with a paid certificate, so Windows doesn't know who made it. Choose "More info", then "Run anyway".
- **It needs a processor with AVX2**, which most made since 2015 have. It doesn't need administrator rights.
- **Not in yet:** extensions made for other browsers, sync, and copy-protected video such as Netflix. Some sites look wrong or refuse to work.

## Updates

An installed Platelet asks GitHub at its start and every four hours whether there is a newer version, and "About Platelet" has a switch for that.
From 0.6.3 on, updates install by themselves and count from the next restart.

## Check your download

`SHA256SUMS` lists the files of a release, and `SHA256SUMS.sig` is its Ed25519 signature, for the key in `key.pem`. In PowerShell:

```powershell
Get-FileHash .\Platelet-Setup.exe
```

On Linux:

```sh
sha256sum --ignore-missing -c SHA256SUMS
```

## Source and license

Platelet is a changed version of [Hemoglobin](https://github.com/G-man3207/Hemoglobin) by Gustaf Ekfeldt, who wrote the engine, the network code and
most of the window. Both are under the GNU General Public License, version 3, without any warranty. The installer puts the complete source code
of its version into `licenses\source.zip`, in the folder of the program. On Linux it is `share/doc/platelet/source.zip`.
