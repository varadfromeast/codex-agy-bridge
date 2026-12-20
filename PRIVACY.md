# AGY Bridge privacy policy

Effective December 20, 2026.

AGY Bridge is an independent, open-source integration that runs as a local
process on your computer. The project maintainer does not operate a bridge
backend or collect telemetry from the bridge.

## Data and processing

The bridge receives prompts, workspace paths, session identifiers, settings,
terminal input and related tool-call arguments from your MCP client. It uses
them to run and monitor your locally installed Antigravity CLI. It reads CLI
conversation metadata, trajectories and terminal output, and returns requested
status and results to the calling MCP client. These can include source code,
file paths, prompts and generated content.

The bridge stores run state, logs and results on your computer (by default
under `~/.local/state/codex-agy-bridge/` or a configured
`AGY_BRIDGE_STATE_DIR`). Antigravity also retains its own local session data.
The bridge uses the CLI's existing login and does not intentionally read or
copy Antigravity OAuth credentials.

The MCP client (for example, ChatGPT or Codex) and the Antigravity CLI may send
prompts, tool outputs and workspace information to their respective AI
services. They are separate services with their own privacy policies,
account settings and retention controls. The bridge also relies on separately
installed system tooling. When installed from a package registry, the installer
may contact that registry to download software.

## Retention and controls

Local state remains on your device until you remove it. Consult the respective providers' settings to manage
their separate chat, CLI and hosted service data. Avoid delegating workspaces
or prompts containing sensitive information unless you are permitted to share
that information with the providers you use.

You can cancel runs from the MCP client, uninstall or disable the plugin, and
manage the local files and account credentials through their respective tools.
The bridge invokes Antigravity with its permission-skip policy and therefore
can perform actions with your operating-system privileges.

## Contact

For questions, use the repository's [issue tracker](https://github.com/varadfromeast/codex-agy-bridge/issues).
For private security reports, use
[GitHub private vulnerability reporting](https://github.com/varadfromeast/codex-agy-bridge/security/advisories/new).
Do not include credentials, private source code or conversation data in public
issues.
