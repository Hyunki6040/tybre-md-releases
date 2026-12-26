# Installing the Tybre plugin

**한국어 요약** — `/plugin marketplace add Hyunki6040/tybre-md-releases` 실행 후
`/plugin install tybre@tybre-md-releases`를 실행하세요. Tybre.md 앱을 설치하면 `tybre` 바이너리가
자동으로 PATH에 등록됩니다 (`tybre --version`으로 확인). 공식/커뮤니티 마켓플레이스
디렉토리 제출은 나중에 여유가 있을 때 고려할 추가 노출 옵션일 뿐, 지금 당장 필요하지
않습니다.

**Resumen en español** — Ejecuta `/plugin marketplace add Hyunki6040/tybre-md-releases`
y luego `/plugin install tybre@tybre-md-releases`. El binario `tybre` se registra automáticamente
en el PATH al instalar la app Tybre.md (compruébalo con `tybre --version`). Enviar el
plugin a un directorio oficial/comunitario es solo una opción de visibilidad adicional
para más adelante, no un requisito.

**中文摘要** — 运行 `/plugin marketplace add Hyunki6040/tybre-md-releases`，然后运行
`/plugin install tybre@tybre-md-releases`。安装 Tybre.md 应用后，`tybre` 命令会自动注册到 PATH
（可用 `tybre --version` 验证）。提交到官方/社区插件目录只是以后可选的额外曝光方式，
现在不是必需项。

---

## English (detailed)

The Tybre plugin lets Claude Code talk to a [Tybre.md](https://github.com/Hyunki6040/tybre-md-releases)
vault (a folder of markdown notes) through the bundled `tybre` CLI and MCP
server — open/create/search/print notes, read cross-project crosslinks, and
(with the edge skills) adjust, verify, disconnect, and reconnect them.

### Prerequisites

- The `tybre` binary must be on `PATH`. The Tybre.md desktop app registers it
  the first time it runs, and also installs or updates this plugin when Claude
  Code is present, so the steps below are only needed if that didn't work.
  Settings → Integrations → "tybre CLI · MCP" shows the result.
- What the app changes: a link at `~/.local/bin/tybre` and, only if new
  terminals don't look in that folder, one line marked `# Tybre.md CLI` in your
  shell startup file. On Windows it adds the app folder to your user `PATH`.
  If you delete the line, the app doesn't add it again. The link and the plugin
  are put back the next time the app starts.
- Verify it resolves before installing the plugin:

  ```
  tybre --version
  ```

  If that fails, install/update the Tybre.md app first, then retry.

### Install (2 steps)

1. Add the marketplace — a public repo, so no authentication is needed:

   ```
   /plugin marketplace add Hyunki6040/tybre-md-releases
   ```

2. Install the plugin from it:

   ```
   /plugin install tybre@tybre-md-releases
   ```

That's it — `/tybre-help`, the `tybre` skill, the edge skills
(`edge-verify`/`edge-adjust`/`edge-disconnect`/`edge-reconnect`), the bundled
MCP server, and the activity hooks are all available immediately. See
[`README.md`](./README.md) for what each piece does and alternative
registration methods (direct `.mcp.json` entry, HTTP transport) if you'd
rather skip the plugin marketplace entirely.

### Updating

An install records the plugin version it fetched, and that record does **not**
follow later releases on its own. Refreshing the marketplace alone is not
enough: the marketplace cache and your installed copy are two separate things,
so a stale install keeps serving the command/skill files it was installed with
even after newer ones exist on disk. Observed drift: an install pinned at
`0.1.52` while the marketplace source had moved to `0.1.69`, which surfaced as
`/tybre-context` behaving like an older build.

Update both, in this order:

```
claude plugin marketplace update tybre-md-releases
claude plugin update tybre@tybre-md-releases
```

Then **restart Claude Code** — the CLI says so explicitly, and the newly
installed command/skill files are not picked up until you do.

Verify the recorded version afterwards:

```
claude plugin list        # look for tybre@tybre-md-releases
```

If it still reports the old version, reinstall:

```
claude plugin uninstall tybre@tybre-md-releases
claude plugin install tybre@tybre-md-releases
```

There is no version pinning/rollback UI yet; that lands once the
skill/hook/command surface stabilizes.

### Uninstall

Use Claude Code's plugin management to remove `tybre@tybre-md-releases`, or remove the
`tybre` entry from `.mcp.json` if you registered it manually (Option B/C in
[`README.md`](./README.md)).

### Optional: official/community plugin directories

Submitting to Anthropic's official or community plugin directory
(`clau.de/plugin-directory-submission`) is a separate, optional path for
extra visibility later — it requires vendor review and isn't needed to use
the plugin today. The steps above are the complete, immediately-usable
install path.
