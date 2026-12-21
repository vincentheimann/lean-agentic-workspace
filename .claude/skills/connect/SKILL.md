---
name: connect
description: Connect this computer to an outside service the project uses (a ticket tracker, a website, a mailbox), one step at a time from its page in connectors/, or show which connections work on this computer. Use when the person asks to connect, sign in to or repair a service, or asks what is connected.
argument-hint: "[service, e.g. jira; empty = the status of this computer]"
---

Connect: **$ARGUMENTS**

The person may be a new, non-technical colleague. Talk plainly, one action at a time. Never ask
them to edit a file or to run a git command. Each service has one page in `connectors/`.
**The page is the procedure: this command adds no step of its own.**

## Before everything else
- **Never ask for, read, print, copy or store a password, a token, a code or a key.** The person
  types a secret only where the page says: in the browser or in their own terminal, never in the chat.
- **A secret pasted into the chat** counts as leaked: tell the person at once to change it where it
  was made (the page says where), and do not repeat it.
- **Never edit `.mcp.json`, `.claude/settings.json` or the guard** to make a check pass. Say in plain
  words what is missing and who can help (the page names them).

## With a service named (`/connect jira`)
1. **Find the page** `connectors/<name>.md`, in any letter case. `README.md` and `_template.md` are
   not services. No such page: list the pages that exist, one line each, and ask which one was
   meant. A service with no page yet is added first (`connectors/README.md` § Add a connector).
2. **Read the whole page.** A `[FILL:` or `[VERIFY]` left in it: say that the page is not finished
   and what is missing, and go on only with the parts that are written.
3. **Before you start:** ask whether the person has what "Before you start" names (an account, an
   invitation). If not, that step belongs to the person who gives the access: say who, say what
   to ask for, and stop there.
4. **Guide one action at a time,** in the order of "Connect": say what they will see, wait for
   their word, then go on. Never paste the whole procedure at once.
5. **Check it yourself** with the page's check, when the page allows it, and report in plain
   words: connected (and as whom, when the check says so), or not, with the fix from "When it does
   not work", most common cause first.
6. **End** with one line: what now works on this computer, and what is left for someone else.

## With no service named (`/connect`)
Show a short table, one row per page of `connectors/`: the service, and its state on this computer
read with the page's check. Use only a check that reads the person's own account at the service;
never one that opens a sign-in, writes anything or tests a live system the project works on (a
server, a live website). Otherwise the row says "see its page". Then one line: "to connect or repair one,
type `/connect <service>`".

If a page turned out to be wrong or out of date, end with a `📌 Proposed lesson:` block.
