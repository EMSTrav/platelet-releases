<p align="center">
  <a href="https://platelet.wilkerson.app"><img src="img/banner.png" alt="Platelet: no Chromium in its blood"></a>
</p>

<h3 align="center"><a href="https://github.com/EMSTrav/platelet-releases/releases/latest/download/Platelet-Setup.exe">Download for Windows</a></h3>
<p align="center">Free. 64-bit Windows 10 and 11, about 17 MB.<br><a href="https://platelet.wilkerson.app">Website</a> · <a href="https://github.com/EMSTrav/platelet-releases/releases">All versions</a> · <a href="https://github.com/EMSTrav/platelet-releases/issues">Report a problem</a></p>

![A new tab in Platelet, with tabs and bookmarks along the top](img/window.webp)

Platelet is a web browser with an engine of its own, written from scratch in [Blood](https://blood-lang.org). There is no Chromium in it.

- **Ads and trackers left out** from the first page.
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
- **Not in yet:** extensions, sync, and copy-protected video such as Netflix. Some sites look wrong or refuse to work.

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
