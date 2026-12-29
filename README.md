<p align="center">
  <a href="https://platelet.wilkerson.app"><img src="img/banner.png" alt="Platelet, best for YOUR media"></a>
</p>

<h3 align="center"><a href="https://github.com/EMSTrav/platelet-releases/releases/latest/download/Platelet-Setup.exe">Download for Windows</a></h3>
<p align="center">Free. 64-bit Windows 10 and 11, about 22 MB.<br><a href="https://platelet.wilkerson.app">Website</a> · <a href="https://github.com/EMSTrav/platelet-releases/releases">All versions</a> · <a href="https://github.com/EMSTrav/platelet-releases/issues">Report a problem</a></p>

![The film Big Buck Bunny playing in Platelet](img/film.webp)
<sub>Big Buck Bunny, © 2008 Blender Foundation, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/)</sub>

Platelet is a free web browser for your own films and music, from your own server or a folder on your PC. Its engine is written from scratch in
[Blood](https://blood-lang.org). There is no Chromium in it.

## What it plays

| Plays | Good to know |
|---|---|
| H.265 (HEVC), 8 and 10 bit, up to 4096 x 2304 | On Windows with Microsoft's HEVC Video Extensions, which many PCs already have. Settings, About says whether it plays on yours |
| MKV files | As they are |
| HDR10 and HLG in H.265 | The colors are fitted to a normal screen. It isn't real HDR |
| AC-3 and E-AC-3 sound (Dolby Digital and Dolby Digital Plus) | Mixed to stereo |
| H.264, AV1, VP9 | In MP4, MKV and WebM files |
| FLAC, MP3, AAC, Opus, Ogg Vorbis, WAV | Your music |
| **Not** DTS, TrueHD and Apple Lossless sound | Not yet |
| **Not** Netflix and other copy-protected video | Platelet has no licensed copy protection |

AV1, HDR, AC-3, and the newest fixes for MKV and for heavy 4K films came out on December 28 and 29, 2026. They haven't been confirmed on
Windows yet, so [tell us about a film that won't play](https://github.com/EMSTrav/platelet-releases/issues).

Have a Pley server? The more Platelet plays by itself, the less your server has to convert. No server? Type the path of a folder into the
address bar and pick a file.

## What else is in it

- **Ads and trackers left out** from the first page, YouTube's own ads as well.
- **Chrome's shortcuts.** Your hands already know them.
- **Tabs you can find again.** Search them, pin them, and have them back after a restart.
- **Eight colors**, dark and light.
- **Passwords, addresses and bookmarks**, with import from Chrome, Edge, Firefox and others.
- **No account and no usage statistics.**

![Tab search in Platelet: a search field over the page, with the open tabs under it](img/tab-search.webp)

## Before you install

> [!WARNING]
> This is an early version, and nobody outside the project has reviewed its security. Keep using your present browser for banking and other
> important accounts.

- **Windows will warn you.** The installer isn't signed with a paid certificate, so Windows doesn't know who made it. Choose "More info", then "Run anyway".
- **It needs a processor with AVX2**, which most made since 2015 have. It doesn't need administrator rights.
- **Not in yet:** extensions, sync, copy-protected video such as Netflix, real HDR and surround sound. Some sites look wrong or refuse to work.

## Updates

An installed Platelet asks GitHub at its start and every four hours whether there is a newer version, and "About Platelet" has a switch for that.
From 0.6.3 on, updates install by themselves and count from the next restart.

## Check your download

`SHA256SUMS` lists the files of a release, and `SHA256SUMS.sig` is its Ed25519 signature, for the key in `key.pem`. In PowerShell:

```powershell
Get-FileHash .\Platelet-Setup.exe
```

## Source and license

Platelet is a changed version of [Hemoglobin](https://github.com/G-man3207/Hemoglobin) by Gustaf Ekfeldt, who wrote the engine, the network code and
most of the window. Both are under the GNU General Public License, version 3, without any warranty. The installer puts the complete source code
of its version into `licenses\source.zip`, in the folder of the program.
