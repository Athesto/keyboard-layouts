# Accents on a US Keyboard

Type ñ, é and ç on Windows, macOS, and Linux while keeping quotes and
punctuation on their usual keys.

<div class="badge">

![Supported Platforms][badge-platforms]

<div class="platform-icons">

<img src="pictures/icons/windows.svg" alt="Windows" width="18">
<img src="pictures/icons/macos.svg" alt="macOS" width="18">
<img src="pictures/icons/linux.svg" alt="Linux" width="18">

</div>

<div class="repository-badges">

[![MIT License][badge-license]][license]
[![GitHub stars][badge-stars]][stars]

</div>

</div>

![US International keyboard layout overview][keyboard-preview]

For all four character levels on every key, see the
[complete keyboard layout][keyboard-full].

<div class="downloads">

<div class="download-button">

[Download Windows installer][windows-download]

</div>

<div class="download-button">

[Download macOS layout file][mac-download]

</div>

[Linux setup][linux-setup]

</div>


## Features

- Familiar US keyboard layout.
- Easy access to accented letters and other international characters.
- Standard punctuation and programming symbols.
- Dead keys activated through AltGr.
- Consistent character mappings across operating systems.
- Native OS integration.
- No additional background applications or services.

## Usage

Use **AltGr** (right Alt) on Windows and Linux, or **Option** on macOS,
to access international characters.

### Common character shortcuts

Use these direct combinations. Add Shift for uppercase letters.

| Keys | Result |
| --- | --- |
| AltGr + A / E / I / O / U | á / é / í / ó / ú |
| AltGr + N | ñ |
| AltGr + Y | ü |
| AltGr + comma | ç |
| AltGr + / | ¿ |
| Shift + AltGr + 1 | ¡ |

### Dead keys

For other accents, press the dead key, **release all keys**, then type
one letter.

The grave key is the backtick key to the left of 1 on a US layout.

| Accent | Dead key | Then type | Result |
| --- | --- | --- | --- |
| Acute | AltGr + quote | a | á |
| Grave | AltGr + grave | a | à |
| Circumflex | AltGr + 6 | a / e / o | â / ê / ô |
| Tilde | Shift + AltGr + grave | a / o | ã / õ |

## How it works

This project uses the native keyboard layout mechanism provided by
each operating system.

It defines how the operating system translates keystrokes into
characters, without modifying keyboard firmware or intercepting
keystrokes through an external application.

| Platform | Where the layout lives |
| --- | --- |
| Windows | The MSI puts the DLL in the system folder and registers it under `HKLM`. |
| macOS | Input Sources loads the `.keylayout` file from `~/Library/'Keyboard Layouts'`. |
| Linux | Keyboard settings select the XKB variant `us(altgr-intl)` where available. |

### Resource usage

No additional background applications, services, or external
runtimes are required.

Keyboard input is handled by the operating system, just like any
built-in keyboard layout. There is no dedicated background process
consuming CPU or RAM.

## Installation

Select your operating system to view the installation instructions.

<details>
<summary>
  <img src="pictures/icons/windows.svg" alt="" width="18"> Windows
</summary>

Download and run the MSI installer for your system: **x64** or **x86**.

<div class="download-button">

[Download Windows installer][windows-download]

</div>

Add **US International — AltGr dead keys** under English (United States)
in Windows language settings.

Sign out and back in if the layout does not appear.

**Notes:**

- Administrator approval is required.
- Installers are unsigned.
- ARM64 is not supported.
- Pre-releases are intended for testing.

For more information, see the [Windows guide][windows-guide].

</details>

<details>
<summary>
  <img src="pictures/icons/macos.svg" alt="" width="18"> macOS
</summary>

Run the following command in Terminal:

```sh
curl --fail --create-dirs -L \
  --output ~/Library/'Keyboard Layouts'/us-intl-altgr.keylayout \
  https://athesto.github.io/keyboard-layouts/mac/us-intl-altgr.keylayout
```

Log out and back in, then open **System Settings → Keyboard → Text Input**,
click **Edit…** next to **Input Sources**, click **+**, scroll to **Others**
at the bottom of the language list, select
**US International — AltGr dead keys**, and click **Add**.

![macOS System Settings visual guide: Keyboard → Text Input → Input Sources → Edit → + → Others → US International — AltGr dead keys][macos-setup-guide]

When updating, switch to ABC before replacing the file.

For manual installation, download the layout file and place it in
`~/Library/Keyboard Layouts` (Finder: `⇧⌘G`).

<div class="download-button">

[Download macOS layout file][mac-download]

</div>

</details>

<details>
<summary id="linux-setup">
  <img src="pictures/icons/linux.svg" alt="" width="18"> Linux
</summary>

The layout is already available through XKB. No additional
download or installation is required on systems that include it.

Select **English (intl., with AltGr dead keys)** in your
keyboard settings.

| Setting | Value |
| --- | --- |
| Layout | `us` |
| Variant | `altgr-intl` |

For more information, see the [Linux reference][linux-guide].

</details>

## FAQ

### How is this different from the international layouts built into Windows and macOS?

Windows and macOS already let you type accented letters. This layout
brings the main key combinations from Linux’s US International layout
with AltGr dead keys to both systems.

- **Windows.** With the built-in United States-International layout, the
  apostrophe key waits for another keystroke, so you can type an
  apostrophe by pressing it and then Space. With this layout, pressing
  the apostrophe key types it immediately. To type **á**, press
  **right Alt + A**. [Microsoft’s layout guide][windows-international]
- **macOS.** Built-in layouts such as ABC and ABC Extended use their
  own Option shortcuts. For example, ABC uses **Option + I**, then
  **A**, to type **â**. This layout uses **Option + 6**, then **A**,
  matching the Linux combination with Option in place of right Alt.
  [Apple’s guide to typing accents][mac-accents]

### Do I need a new keyboard?

You can keep your physical US keyboard. Select the layout in your
operating system’s keyboard settings.

### Can I switch back to my usual layout?

Yes. Keep both layouts enabled and use your system’s keyboard selector
to switch between them.

### Why does nothing appear when I press an accent key?

Some combinations activate a dead key, which waits for the next letter.
For example, press **AltGr + 6** (or **Option + 6** on macOS), release
the keys, then press **A** to type **â**. See [Dead keys][dead-keys]
for more examples.

### Do I need to install anything on Linux?

If your system already offers **English (intl., with AltGr dead keys)**,
you can select it in your keyboard settings. See
[Linux setup][linux-setup].

### Which US International layout should I choose on Linux?

Choose **English (intl., with AltGr dead keys)** (`us(altgr-intl)`).
This is the variant the project brings to Windows and macOS. Pressing
the apostrophe key types an apostrophe immediately. Hold **AltGr** while
pressing that key to start an acute accent, then type a letter.

With **English (US, intl., with dead keys)** (`us(intl)`), the apostrophe
key starts an acute accent on its own. Press it followed by **Space**
to type a plain apostrophe.

## Compatibility

The main character mappings follow the Linux `us(altgr-intl)` layout.

Some dead-key compositions and operating system shortcuts may differ
across platforms.

See the [compatibility report][compatibility-report] for details.

<div class="only-github">

## Roadmap

- [ ] Add support for the additional key found on ISO keyboards,
      below Tab and to the left of 1.

</div>

## Acknowledgments

The macOS and Windows layouts are based on the `us(altgr-intl)` variant from
[xkeyboard-config][xkeyboard-config], which provides keyboard layout definitions
for Linux.

References and related projects:

- [xv0x7c0 — macOS US AltGr International][mac-original]
- [Tobias Müller — US International on OS X][mac-reference]
- [Thomas Faingnaert — Windows US International AltGr][win-reference]

## License

This project's original work is licensed under the MIT License.

See the [LICENSE][license] file for details.

---

<div align="center">

[Source code][source-code] ·
[Project website][project-website]

</div>

[windows-guide]: https://github.com/Athesto/keyboard-layouts/blob/main/windows/README.md
[linux-guide]: https://github.com/Athesto/keyboard-layouts/blob/main/linux/README.md
[compatibility-report]: https://github.com/Athesto/keyboard-layouts/blob/main/linux/COMPARISON.md
[license]: https://github.com/Athesto/keyboard-layouts/blob/main/LICENSE
[windows-international]: https://mskb.pkisolutions.com/kb/306560
[mac-accents]: https://support.apple.com/en-in/guide/pages/tanec2c2fdfd/mac
[mac-original]: https://github.com/xv0x7c0/osx-us-altgr-intl
[xkeyboard-config]: https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config
[mac-reference]: https://www.twam.info/hardware/us-international-on-os-x
[win-reference]: https://github.com/thomasfaingnaert/win-us-intl-altgr

[badge-platforms]: https://img.shields.io/badge/Supported%20Platforms-555
[badge-license]: https://img.shields.io/badge/License-MIT-A31F34
[badge-stars]: https://img.shields.io/github/stars/Athesto/keyboard-layouts?logo=github&color=gold
[stars]: https://github.com/Athesto/keyboard-layouts/stargazers

[keyboard-preview]: pictures/keyboard-preview.svg
[keyboard-full]: pictures/us-intl-altgr.png
[macos-setup-guide]: pictures/macos-setup-guide.svg
[windows-download]: https://github.com/Athesto/keyboard-layouts/releases
[mac-download]: https://athesto.github.io/keyboard-layouts/mac/us-intl-altgr.keylayout
[linux-setup]: #linux-setup
[dead-keys]: #dead-keys
[source-code]: https://github.com/Athesto/keyboard-layouts
[project-website]: https://athesto.github.io/keyboard-layouts/
