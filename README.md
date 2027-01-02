<div align="center">

<a href="https://tybre.md/en"><img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/icon.png" width="96" height="96" alt="Tybre.md" /></a>

# Tybre.md

### Projects, documents, a terminal and your AI teammates, in one window.

macOS and Windows. Free for personal use.

[Website](https://tybre.md/en) · [Download](#install) · [Phone app](https://tybre.md/en/mobile) · [Blog](https://tybre.md/en/blog) · [For companies](https://tybre.md/en/enterprise)

[![download](https://img.shields.io/github/v/release/Hyunki6040/tybre-md-releases?label=download&color=4A7FBF)](https://github.com/Hyunki6040/tybre-md-releases/releases/latest)
[![platform](https://img.shields.io/badge/platform-macOS%20%7C%20Windows-555)](#install)
[![license](https://img.shields.io/badge/license-personal%20use-555)](./LICENSE)

**English** · [한국어](./README.ko.md) · [Español](./README.es.md) · [中文](./README.zh.md)

<br />

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/document-en.png" alt="A Markdown document in the middle, the project's files on the left, and a terminal running Claude Code on the right" width="880" />

<sub>The pictures show the 0.2.14 beta with sample projects.</sub>

</div>

## What it does

- **Write in Markdown**: You see the formatting while you write, and the Markdown marks show up where your cursor is. Files stay plain `.md` on your computer, in the folder you already have.
- **Terminal in the same window**: Run Claude Code, Codex, git or anything else beside your document. Each project keeps its own terminals. One that is off screen and quiet for an hour pauses, and a click brings back the same folder and conversation.
- **Hand work to AI**: Select a paragraph, add a note and send it. AI asks before it edits a file, unless you choose otherwise.
- **See who is waiting on you**: Approval requests, finished reports and unread chats from every project gather in one row at the top of Home.
- **Links and graph**: `[[links]]`, backlinks and a graph of your notes are built in.
- **Folders as tables**: Give documents a date, a status or a rating, then view the folder as a table.
- **Everything where you left it**: Reopen the app and your projects and tabs come back. `Ctrl+1` to `Ctrl+9` switches projects.

## AI asks, you decide

A task that needs your answer is marked "Needs you". You can read the document beside it before you allow the edit.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/approval-en.png" alt="An AI task asking for permission to edit launch-plan.md, with the document open beside it" width="880" />

## See how your notes connect

Every document is a point and every link is a line. Tick other projects in the list to see them together.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/graph-en.png" alt="A graph of linked notes in one project" width="880" />

## Install

### macOS

Open Terminal and paste:

```bash
curl -fsSL https://tybre.md/install.sh | bash
```

Works on Apple Silicon and Intel.

### Windows

In PowerShell:

```powershell
irm https://tybre.md/install.ps1 | iex
```

In Command Prompt:

```batch
curl -fsSL https://tybre.md/install.cmd -o install.cmd && install.cmd && del install.cmd
```

Installs the 64-bit version for your account. No administrator rights needed.

### Or download a file

Every version is on the [Releases](https://github.com/Hyunki6040/tybre-md-releases/releases) page.

| Computer | File |
| --- | --- |
| macOS, Apple Silicon | `Tybre.md_*_aarch64.dmg` |
| macOS, Intel | `Tybre.md_*_x64.dmg` |
| Windows, 64-bit | `Tybre.md_*_x64-setup.exe` |

## On your phone

Answer approval requests and open your computer's files and terminals from your phone. The phone app works through Tybre on your computer.

- **Android**: [download the APK](https://github.com/Hyunki6040/tybre-md-releases/releases/download/mobile/Tybre.apk). It is not on Google Play.
- **iPhone**: Tybre on a Mac or Linux computer installs it over a cable.

[Step-by-step guide](https://tybre.md/en/mobile)

## Updates

Tybre checks for a new version when it opens and installs it. If one comes out while you are working, press "Update now" in the notice. To try new features early, set the update channel to Beta in Settings.

## Your files and AI

Documents are saved on your computer. Sync, sharing and the phone connection start only when you turn them on. What you hand to AI is sent to the AI company you chose. AI tools such as Claude and Codex are separate programs made by their own companies.

## License

Free for personal, non-commercial use. Tybre.md is not open source: this repository holds the release files and the installers. To use it at work, see [Tybre for companies](https://tybre.md/en/enterprise). Full terms are in [LICENSE](./LICENSE).

Made in Korea by Intense Lab. [tybre.md](https://tybre.md/en)
