# connectors/: one page per outside service

A connector is one page that describes an outside service the project uses (a ticket tracker, a
website, a mailbox). It says in one place what a colleague does to connect, who gives the access
and how it is removed, what data may pass, and how the assistant checks and uses the connection.
The assistant reads the page before it uses the service.

`/connect <service>` walks a colleague through a page one step at a time, once per computer.
`/connect` alone shows which connections work on this computer.

**The rule:** each person signs in as themselves, and the project holds no secret.

The template ships no connector: each project adds the ones it needs. Two examples are at the end.

## Add a connector
Just say "add a connector for Jira". Or by hand:
1. Copy `_template.md` to `connectors/<service>.md` (lowercase: `/connect` finds it by its name).
2. Fill every part. A part that does not apply says "Nothing here" and why.
3. Write the wiring where your assistant looks for it. Claude Code: the file `.mcp.json` at the
   root of the project, saved with the project so the whole team gets it. Each colleague approves
   the server once, at its first use: a new outside tool is never switched on without a person's
   word. Another assistant has its own file: ask it to wire the server the page describes.

## Switch off a connector
Remove its wiring and move the page to `connectors/_archive/`. The person who gives the access
removes it on the service's side. A connector is on when its page is under `connectors/`, and
switched off when it is under `connectors/_archive/`: no list to keep.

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
     never the secret. The connector's page holds the name the secret is kept under, never its
     value.
3. **A secret that several people need** lives in the company's password manager. It is never
   passed on through the project, a chat or an e-mail.
4. **Say what data may pass.** What the tool returns also goes to the company that runs the
   assistant. Each connector names what may pass through it and what may not.

What backs this up: the guard refuses a save that holds a secret, and with Claude Code the
settings stop the assistant from opening the usual secret files (`.env`, key files). Neither is a
wall: an assistant that can run commands can in principle reach what its person can reach. A
control that a team must not be able to switch off belongs with the organisation (settings managed
by the company, push protection on GitHub), not in a project.

## Example: Jira, a service the assistant reaches
What `connectors/jira.md` would hold, in short:

- **How the project reaches it:** Atlassian's server, wired in `.mcp.json`. The address has changed
  before: check it on
  [Atlassian's page](https://support.atlassian.com/atlassian-rovo-mcp-server/docs/getting-started-with-the-atlassian-remote-mcp-server/).
- **Secrets involved:** the person's own Atlassian password, typed only in the browser.
- **Data:** tickets of this project only. No customer names copied into files of the project.
- **Before you start:** the person who gives the access invites you to the Jira site.
- **Connect:** in the Claude panel, type `/mcp`, choose **atlassian** and sign in in the browser.
- **The check:** one read of the signed-in account through the connection; an answer means signed in.
- **Remove the access:** the user is removed in Atlassian's administration, the same day they leave.
- **Rules of use:** never close or delete a ticket without the person's word.

```json
{
  "mcpServers": {
    "atlassian": { "type": "http", "url": "https://mcp.atlassian.com/v2/mcp" }
  }
}
```

The assistant then acts in Jira with that person's rights, and no more.

## Example: WordPress, a service only people reach
The simplest connector does nothing by itself: each colleague edits in the WordPress editor with
their own login, and the page only says who gives the access and that a session cannot check a
login in the browser.
