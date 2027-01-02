# Direct local MCP endpoint

MiniSecureSSHClient exposes a small MCP server so an AI client can list stored
servers, open and close sessions, read and type in the console, and read public
SSH keys. The tool catalogue does not expose vault credentials. Terminal
text can still include sensitive information, so grant access only to
the tabs a client needs.

## Architecture

```
MCP client  --Streamable HTTP on 127.0.0.1:42871/mcp-->  MiniSecureSSHClient
                                                          (UI thread, vault, logs)
```

- The desktop client binds the endpoint only to IPv4 loopback. The listener runs
  while a global mode is enabled or a live tab has an explicit grant.
- The endpoint accepts JSON-RPC POST requests and validates HTTP `Host` and
  `Origin` headers. Browser cross-origin requests are rejected.
- After `initialize` is approved, the endpoint returns a random
  `Mcp-Session-Id`. The client sends it on subsequent requests. A missing
  session ID is rejected and an unknown one receives HTTP 404. A successful
  initialization replaces the previous session and resets its grants.
- The GUI executes every tool call on its UI thread. The action is visible in
  the tab. Session activity is recorded as encrypted audit events.
- Requests are serialized through the GUI queue. **Block all** revokes the
  token, resets all tabs and restores **Ask first** for new connections.

## Start

1. Launch MiniSecureSSHClient from the Windows Start menu or run `./msssh`
   in the extracted Linux directory. Unlock the vault.
2. Select **AI** on **Profiles** and choose a global default,
   or leave it **Off** and select **AI access** on one terminal tab.
   Close open dialogs so the approval prompt can appear.
3. Connect the MCP client to `http://127.0.0.1:42871/mcp`. If prompted,
   approve the expected connection in MiniSecureSSHClient.
4. New tabs and existing tabs without overrides follow the global default.
   The **AI access** button displays the configured permission. The dialog
   also shows whether a client has been approved.

The endpoint has no tool for unlocking the vault or reading credentials.

## Client configuration

Codex CLI:

```sh
codex mcp add mini_secure_ssh --url http://127.0.0.1:42871/mcp
```

Other clients should select Streamable HTTP and use the same URL.

## Tools

| Tool | Purpose |
| --- | --- |
| `profiles.list` | all profiles with id, name, host, port, user, auth method, last connection, detected OS and verified host-key fingerprint |
| `profile.get` | one profile summary by id |
| `session.list` | granted tabs with session id, profile id, title, access level and connected and active flags |
| `session.open` | connect a stored profile and open a tab that inherits the global permission; **Read/Write** needs no extra approval |
| `session.close` | disconnect and remove a tab with a write grant |
| `console.read` | visible text from a tab with a read or write grant, last `max_lines` (default 200, max 2000) |
| `console.write` | type text into a tab with a write grant; a trailing newline runs the command |
| `keys.list` | public keys with id, label, algorithm and fingerprint |
| `key.public.get` | one public key in OpenSSH format |

All arguments are JSON objects with `additionalProperties: false`; the schema is
part of `tools/list`. Tool failures come back as MCP content with
`isError: true` (for example a denied dialog or a missing session), unknown
tools as a JSON-RPC error.

## Permission modes

The **AI** button on **Profiles** opens the global settings. Each launch
starts with **Off**. The selected default applies to current and future
tabs that have no individual setting.

| Global default | Inherited access | Behaviour after client approval |
| --- | --- | --- |
| Off | Denied | Only explicitly shared tabs are available. |
| Read only | Read only | Session changes require confirmation. An explicit write grant permits console input. |
| Read/Write | Read/Write | The client can type and open or close sessions without additional prompts. |
| Always ask | Read/Write | Every tool call requires confirmation, including reads. |

Select **AI access** on a live tab or use the tab's context menu. You can
do this before the MCP client connects. **Read only** allows listing and
reading the tab. **Read/Write** also permits console input and requesting
a session close. **Denied** hides the tab and blocks console access.
**Use global default** restores inheritance. An explicit choice survives
changes to the global default and client approval, even when it matches the
current default. A reopened SSH session starts with the global default.

With the default **Off**, an explicit grant starts the endpoint in
**AI: Tabs only** mode. Only `session.list`, `console.read`, `console.write`
and `session.close` are available, subject to tab permissions. Closing
a session asks for confirmation. Removing the last live grant stops the
listener and invalidates the session token. To remove all exceptions at
once, choose **Block all**. This switches the default off, resets each
tab to inheritance and disconnects the client.

After an unexpected SSH disconnect the approved client can see the granted
tab's `connected: false` flag and `diagnostic` while the grant and listener
remain active. Console access ends immediately.

## Connection approval

Both AI dialogs stay open while you change settings. The highlighted
buttons and the effective permission update immediately. **Close** or
Escape dismisses the dialog and keeps your choices. Close the dialog
before connecting the MCP client so the app can process its requests.

The second row in each AI dialog controls **New AI connections**.
**Ask first** is the default on every launch. The tab setting starts at
**Use global default** and can independently select **Ask first** or
**Allow automatically** for the lifetime of that tab. These choices do
not start the listener or grant read or write access on their own.

- With no automatically shared resource, you approve the connection
  once during `initialize`, as before. Declining keeps the current client.
- With **Allow automatically**, any local program that can reach the
  endpoint can connect and replace the current client. The setting does
  not identify or remember a particular AI agent.
- Because `initialize` has no tab ID, an automatic connection starts with
  access only to the automatically shared scopes. `session.list` omits
  protected tabs. A direct request for a protected tab prompts once for
  that tab. You can also select **Allow current client on this tab** in
  the tab dialog. The next client needs its own approval.
- A tab exception does not authorize global tools. If global access is on
  and requires approval, a request for profiles, public keys or opening a
  session asks for that scope and tabs inheriting the connection choice.
  Explicit **Ask first** tabs remain separate.
- Returning to **Ask first** withdraws automatic approval in that scope.
  An explicit tab choice survives changes to the global setting. **Block
  all** and restarting the app restore the initial settings.

Action confirmations, sudo rules and logging still apply. In particular,
**Always ask** confirms each action even on an automatic connection.

## Sudo delegation

There is deliberately no `sudo.run` tool. The AI types `sudo …` through
`console.write` like a person would, so the credential never leaves the GUI
process and every step stays visible in the tab. Each profile stores a sudo mode:

| Mode | Behaviour for an AI-typed `sudo` |
| --- | --- |
| `manual` (default) | the client only watches; the AI has to ask the person for the password outside the tool layer |
| `assist` | after approval the client types the vaulted login password at the detected sudo prompt |
| `nopasswd` | the server has a sudoers rule; the AI types `sudo -n …` and the client injects nothing |

`assist` guards the secret with four independent rules:

1. The expectation is armed only by a command the client itself typed whose
   shell segment starts with `sudo` (options, environment and command prefixes
   are skipped), it expires after 15 seconds, and the prompt must sit on the
   cursor row. Server output alone can never trigger an injection.
2. The person approves each invocation, or once per window. The profile stores
   `sudo_window_seconds` (0 = ask every time, otherwise 300/900/3600). An open
   window appends `- sudo m:ss` to the session status line, so it is always
   visible.
3. An optional per-profile allowlist constrains AI-originated sudo commands
   only (comma separated command names, `*`/empty = everything, `shell` covers
   `sudo -i`/`-s`). A command outside the list does not receive a delegated
   password. Set command and argument authorization on the server in `sudoers`.
4. Console reads are disabled for sessions with password assistance. Changing
   the profile or its credentials revokes delegation in existing tabs.

`assist` and `nopasswd` both give the AI root-equivalent power on that server.
The profile dialog says so; use them only on hosts where that is intended.

## Deadlines and console limits

The UI rechecks the 180-second request deadline after approvals and before
actions, including individual characters in typing mode. A timeout does
not retract input already queued to SSH. Inspect the console before retrying.
A partial typed write records the number of bytes accepted by the local
queue without recording the partial command.

Reads ignore blank rows below the last occupied line before applying
`max_lines`. If the result would exceed 65,536 UTF-8 bytes the client
rejects the request. Retry with fewer lines.

## Logging

Open **Profiles → Logs** in the unlocked client to review encrypted
session logs. In the default full mode successful `console.write` calls record the original command
text and sent byte count. Successful `console.read` calls record the
requested line limit after clamping and the exact text returned to the
AI. Repeated reads produce separate entries, even for identical text.

**Log settings** can omit console text, cap the encrypted size per session
and opt into removal of completed logs at unlock. Recording stops when
the cap is reached. The default is unlimited and keeps all logs.

The approval prompt warns that full entries can include sensitive
information. A read can include previously typed commands and server
output visible in the terminal. The client never records raw keystrokes
or injected passwords. Rejected calls do not add their arguments.
The viewer does not expose a log-reading tool to MCP. Older files remain
readable in the GUI and with `logdump`.

## Troubleshooting

| Symptom | Cause |
| --- | --- |
| Connection refused | Unlock the GUI and set a global mode or grant access to a live tab. |
| AI access shows Denied | Select a permission in the tab's AI access dialog or use the global default if it allows access. |
| Port open but no reply | Close pending dialogs. In v1.6.1 an interrupted request could stop the listener. Update to v1.6.2 or restart AI mode and reconnect. |
| `The connection ... could not be opened` | server unreachable or host key changed; the status bar and dialog in the GUI show the reason |
| `This client does not have the requested access` | Check both rows in the AI access dialog. A protected tab can be approved for the current client only. |
| `This tab has not granted the requested access` | the tab is closed or the grant is missing, insufficient or expired |
| `The user denied ...` | the confirmation dialog was answered with No, or dismissed |

## Limits

- Planned but not implemented: profile create/update/delete, `console.resize`,
  streaming `console.watch`, `key.generate`, `sudo.run`.
- Sudo handling works on the visible shell only (prompt detection, approval and
  injection live in the GUI). A command that prints a sudo prompt somewhere other
  than the cursor row, or a password prompt from `su`, is not served.
- The console tools work on the visible screen and scrollback; there is no
  separate command channel.
- Requests are served one at a time. HTTP headers and body must arrive within
  two seconds on loopback. A complete request can wait up to three minutes
  for the GUI, including interactive approval. A port check or failed HTTP
  transfer closes only the affected socket.
