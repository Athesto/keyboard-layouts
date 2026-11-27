# US Keyboard Layout for Spanish and Portuguese

Type ñ, á, and ç on a US keyboard while keeping quotes and punctuation
on their usual keys. Use the right Alt key (AltGr) on Windows and Linux,
or Option on macOS. For example, **AltGr + A → á**.

<p class="badges" align="center">
  <a class="stars-badge" href="https://github.com/Athesto/keyboard-layouts/stargazers">
    <img src="https://img.shields.io/github/stars/Athesto/keyboard-layouts?style=flat&amp;logo=github&amp;color=gold" alt="GitHub stars">
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-A31F34" alt="MIT License">
  </a>
  <img src="https://img.shields.io/badge/Supported%20platforms-555" alt="Supported platforms">
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.16.0/icons/windows8/windows8-original.svg" alt="Windows" width="18" height="18">
  <img src="https://cdn.simpleicons.org/apple/808080" alt="macOS" width="18" height="18">
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.16.0/icons/linux/linux-original.svg" alt="Linux" width="18" height="18">
</p>

![US International keyboard layout overview](pictures/keyboard-preview.svg)

For all four character levels on every key, see the
[complete keyboard layout](pictures/us-intl-altgr.png).

[Download Windows installer][releases] · [Download macOS layout file][mac-download] · [Linux setup](#linux-setup)


## Features

- Familiar US keyboard layout.
- Easy access to Spanish and Portuguese characters.
- Standard punctuation and programming symbols.
- Dead keys activated through AltGr.
- Consistent character mappings across operating systems.
- Native OS integration.
- No additional background applications or services.

## Usage

Use **AltGr** (right Alt) on Windows and Linux, or **Option** on macOS,
to access international characters.

### Spanish and Portuguese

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
| Windows | The MSI installs a keyboard layout DLL in the system folder and registers it under `HKLM`. |
| macOS | Input Sources loads the `.keylayout` file from `~/Library/Keyboard Layouts`. |
| Linux | Keyboard settings select the existing XKB variant `us(altgr-intl)` on systems that include it. |

### Resource usage

No additional background applications, services, or external
runtimes are required.

Keyboard input is handled by the operating system, just like any
built-in keyboard layout. There is no dedicated background process
consuming CPU or RAM.

## Installation

Select your operating system to view the installation instructions.

<details markdown="1">
<summary><img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.16.0/icons/windows8/windows8-original.svg" alt="" width="18" height="18"> Windows</summary>

Download and run the MSI installer for your system: **x64** or **x86**.

[Download Windows installer][releases]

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

<details markdown="1">
<summary><img src="https://cdn.simpleicons.org/apple/808080" alt="" width="18" height="18"> macOS</summary>

Run the following command in Terminal:

```sh
curl --fail --create-dirs -L \
  --output "$HOME/Library/Keyboard Layouts/us-intl-altgr.keylayout" \
  https://athesto.github.io/keyboard-layouts/mac/us-intl-altgr.keylayout
```

Log out and back in, then add
**US International — AltGr dead keys** in Input Sources.

When updating, switch to ABC before replacing the file.

For manual installation, download the layout file.

[Download macOS layout file][mac-download]

</details>

<details markdown="1">
<summary id="linux-setup"><img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.16.0/icons/linux/linux-original.svg" alt="" width="18" height="18"> Linux</summary>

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

## Compatibility

The main character mappings follow the Linux `us(altgr-intl)` layout.

Some dead-key compositions and operating system shortcuts may differ
across platforms.

See the [compatibility report][compatibility-report] for details.

<!-- github-only:start -->

## Roadmap

- [ ] Add support for the additional key found on ISO keyboards,
      below Tab and to the left of 1.

<!-- github-only:end -->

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

See the [LICENSE](LICENSE) file for details.

---

<p align="center">
  <a href="https://github.com/Athesto/keyboard-layouts">Source code</a>
  ·
  <a href="https://athesto.github.io/keyboard-layouts/">Project website</a>
</p>

[releases]: https://github.com/Athesto/keyboard-layouts/releases
[mac-download]: https://athesto.github.io/keyboard-layouts/mac/us-intl-altgr.keylayout
[windows-guide]: https://github.com/Athesto/keyboard-layouts/blob/main/windows/README.md
[linux-guide]: https://github.com/Athesto/keyboard-layouts/blob/main/linux/README.md
[compatibility-report]: https://github.com/Athesto/keyboard-layouts/blob/main/linux/COMPARISON.md
[mac-original]: https://github.com/xv0x7c0/osx-us-altgr-intl
[xkeyboard-config]: https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config
[mac-reference]: https://www.twam.info/hardware/us-international-on-os-x
[win-reference]: https://github.com/thomasfaingnaert/win-us-intl-altgr
