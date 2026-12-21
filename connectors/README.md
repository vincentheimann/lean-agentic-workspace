# connectors/: one folder per outside tool

A connector is a folder that describes one outside tool the project uses (a ticket tracker, a
website, a mailbox): what it is for, how a person signs in, what data may pass through it, and the
rules that apply only there. The assistant reads the connector's `AGENTS.md` before it uses the tool.

The template ships none: each project adds the ones it needs. Two worked examples are at the end.

## Add a connector
Just say "add a connector for Jira". Or by hand:
1. Copy `_template/` to `connectors/<name>/` (lowercase, a short word or two joined by `-`).
2. Fill its `AGENTS.md`: scope, sign-in, wiring, data.
3. Write the wiring where your assistant looks for it. Claude Code: the file `.mcp.json` at the
   root of the project, which is saved with the project so the whole team gets it. Another
   assistant has its own file: ask it to wire the server described in the connector.
4. Add a row to the table below.

Each person signs in once on their own computer. Nothing about a sign-in is saved in the project.

## Switch off a connector
Remove its wiring, move the folder to `connectors/_archive/<name>/` and move its row to
"Archived". To bring it back, move it back and wire it again.

## Secrets
Everything the assistant reads is sent to the company that runs it. A password in a file it
opens, in a chat message or in the output of a command has left the computer. So a secret is kept
out of the assistant's sight, not only out of the project.

1. **Prefer no secret.** When the tool offers a sign-in in the browser, use it. The person signs
   in as themselves, gets their own rights and no more, and the access can be withdrawn from the
   tool's side. There is nothing to store.
2. **When a secret is needed:**
   - one per person and per tool, with the lowest role that does the job; never the main password
     of an account;
   - kept in the password store of the computer (Windows Credential Manager, macOS Keychain) or in
     the company's password manager; never in this folder, and not in an environment variable,
     which the assistant inherits and could print;
   - typed by the person, outside the chat. A secret pasted into the chat counts as leaked:
     withdraw it at the tool and create a new one;
   - fetched by the tool's own program when it starts, so the assistant sees the results and
     never the secret. The connector's `AGENTS.md` holds the name the secret is kept under, never
     its value.
3. **A secret that several people need** lives in the company's password manager. It is never
   passed on through the project, a chat or an e-mail.
4. **Say what data may pass.** What the tool returns also goes to the company that runs the
   assistant. Each connector names what may pass through it and what may not.

What backs this up: the guard refuses a save that holds a secret, and with Claude Code the
settings stop the assistant from opening the usual secret files (`.env`, key files). Neither is a
wall: an assistant that can run commands can in principle reach what its person can reach. A
control that a team must not be able to switch off belongs with the organisation (settings managed
by the company, push protection on GitHub), not in a project.

## Connectors of this project

| Connector | What it is for | Sign-in | Since |
|---|---|---|---|

## Archived

## Example: Jira, with a sign-in in the browser
`connectors/jira/AGENTS.md` would say:

- **Scope:** Jira of the company; the project reads and updates its own tickets.
- **Sign-in:** browser sign-in. No secret.
- **Wiring:** Atlassian's server, `https://mcp.atlassian.com/v2/mcp`. The address has changed
  before: check it on
  [Atlassian's page](https://support.atlassian.com/atlassian-rovo-mcp-server/docs/getting-started-with-the-atlassian-remote-mcp-server/).
- **Data:** tickets of this project only. No customer names copied into files of the project.
- **Rules:** never close or delete a ticket without the person's word.

With Claude Code, the wiring is this `.mcp.json` at the root:

```json
{
  "mcpServers": {
    "atlassian": { "type": "http", "url": "https://mcp.atlassian.com/v2/mcp" }
  }
}
```

At the first use the browser opens and the person signs in to Atlassian. The assistant then acts
with that person's rights in Jira.

## Example: WordPress, with a secret
WordPress has no sign-in in the browser for outside programs. It has Application Passwords: a
separate password per program, created in the user's profile, that can be withdrawn on its own
without touching the real password. The site must use `https`.

`connectors/wordpress/AGENTS.md` would say:

- **Scope:** the company website; the project writes drafts of posts.
- **Sign-in:** a secret. Each person creates an Application Password named `assistant` in their
  own WordPress profile. The account has the role Author, not Administrator.
- **Secret kept under:** `wordpress-<site>` in the password store of the computer.
- **Wiring:** the command that starts the WordPress program the team chose, through a small
  launcher that fetches the secret from the password store and hands it to that program only.
- **Data:** drafts and published posts. No comments of visitors, no user list.
- **Rules:** a post is saved as a draft; a person publishes it.

The template ships no launcher, because it differs per tool and per operating system. Write it
with the first connector that needs one, keep it in that connector's folder, and have the person
type the secret into the password store themselves.
