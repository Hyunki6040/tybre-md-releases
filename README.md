<p align="right"><b>English</b> · <a href="./README.ko.md">한국어</a> · <a href="./README.es.md">Español</a> · <a href="./README.zh.md">中文</a></p>

<a href="https://tybre.md/en"><picture><source media="(max-width: 640px)" srcset="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/hero-en-m.webp" /><img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/hero-en.webp" alt="Tybre.md. Work less. Delegate more. Projects, documents, a terminal and your AI teammates, in one window." width="100%" /></picture></a>

<a href="#install"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/get-en-dark.png" /><img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/get-en.png" alt="Download free" height="48" /></picture></a>

macOS and Windows. Free for personal use.

On a Mac, open Terminal and paste:

```bash
curl -fsSL https://tybre.md/install.sh | bash
```

Windows commands and file downloads are [below](#install).

[Website](https://tybre.md/en) · [Phone app](https://tybre.md/en/mobile) · [Blog](https://tybre.md/en/blog) · [For companies](https://tybre.md/en/enterprise)

## Too many tabs, too many terminals

You copy an answer, paste it into a doc, and explain the same thing all over again. Meanwhile one terminal has been waiting on you for a while.

Scattered work settles into the project list, one project per row. Just open the folder you already have.

<picture><source media="(max-width: 640px)" srcset="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/rail-en-m.webp" /><img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/rail-en.webp" alt="The project list open over the app: five projects, each with its terminals and a dot that shows whether one is working, quiet or off" width="100%" /></picture>

<sub>The pictures show the 0.2.14 beta with sample projects.</sub>

**Every project, every terminal, one list**<br />Move the pointer over the project list on the left and it opens: each project with its terminals underneath. Click a name and you are in that project, in that terminal.

- **Green dot that breathes**: something is working in that terminal.
- **Grey dot**: the terminal is on and quiet.
- **Hollow ring, grey name**: no terminal is running. It has not been opened yet, or it was stopped to save memory. Click it and it starts.
- **Red number**: unread messages in that project.
- **New session** adds another terminal.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/document-en.webp" alt="A Markdown document in the middle, the project's files on the left, and a terminal running Claude Code on the right" width="100%" />

**Write in Markdown**<br />You see the formatting while you write, and the Markdown marks show up where your cursor is. Files stay plain `.md` on your computer, in the folder you already have.

**Terminal in the same window**<br />Run Claude Code, Codex, git or anything else beside your document. Each project keeps its own terminals. One that is off screen and quiet for an hour pauses, and a click brings back the same folder and conversation.

**Everything where you left it**<br />Reopen the app and your projects and tabs come back. `Ctrl+1` to `Ctrl+9` switches projects.

## Select, note, send

Select a paragraph in your document, add a note, and send it to AI. No commands to learn.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/approval-en.webp" alt="An AI task asking for permission to edit launch-plan.md, with the document open beside it" width="100%" />

**AI asks, you decide**<br />AI asks before it edits a file, unless you choose otherwise. A task that needs your answer is marked "Needs you". You can read the document beside it before you allow the edit.

## See who is waiting on you

Approval requests, finished reports and unread chats from every project gather in one row at the top of Home. Away from your desk? Connect your phone and answer from there.

### On your phone

Answer approval requests and open your computer's files and terminals from your phone. The phone app works through Tybre on your computer.

- **Android**: [download the APK](https://github.com/Hyunki6040/tybre-md-releases/releases/download/mobile/Tybre.apk). It is not on Google Play.
- **iPhone**: Tybre on a Mac or Linux computer installs it over a cable.

[Step-by-step guide](https://tybre.md/en/mobile)

## What already feels familiar

The same Markdown file is your document, your links, your graph and your table. Your AI teammates read that file too.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/graph-en.webp" alt="A graph of linked notes in one project" width="100%" />

**Links and graph**<br />`[[links]]`, backlinks and a graph of your notes are built in. Every document is a point and every link is a line. Tick other projects in the list to see them together.

**Folders as tables**<br />Give documents a date, a status or a rating, then view the folder as a table.

## Your files stay on your computer

Documents are saved on your computer. Sync, sharing and the phone connection start only when you turn them on. What you hand to AI is sent to the AI company you chose. AI tools such as Claude and Codex are separate programs made by their own companies.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/ground.webp" alt="" width="100%" />

<a id="install"></a>

## Time to land

Free for personal use. Start with one folder you already have.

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

### Updates

Tybre checks for a new version when it opens and installs it. If one comes out while you are working, press "Update now" in the notice. To try new features early, set the update channel to Beta in Settings.

## License

Free for personal, non-commercial use. Tybre.md is not open source: this repository holds the release files and the installers. To use it at work, see [Tybre for companies](https://tybre.md/en/enterprise). Full terms are in [LICENSE](./LICENSE).

Made in Korea by Intense Lab. [tybre.md](https://tybre.md/en)
