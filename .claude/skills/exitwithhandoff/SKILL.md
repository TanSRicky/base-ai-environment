---
name: exitwithhandoff
description: Write a full end-of-session handoff to a memory file and print a copy-paste version for a fresh Claude session. Use when the user types /exitwithhandoff, or says they are wrapping up and want a handoff.
argument-hint: "[optional notes to include]"
---

# Exit with handoff

Write a handoff that lets a fresh session, with none of this conversation, pick up the work. Include any notes the user passed: $ARGUMENTS

## 1. Check the current state

Run the checks; don't rely on what you remember from the session.

- In a git repo: branch, full HEAD SHA and message, `git status -sb`, recent log, remotes, stashes. Find the last pushed commit with `git ls-remote` (if it fails, use the local tracking ref and say it wasn't checked live).
- What is deployed, where, and at which commit. If nothing is deployed, say so. If you can't check, write "not verified".
- Background tasks still running that this session started.
- Any earlier handoff in the memory directory: carry over its unfinished tasks and drop the finished ones.

Change nothing but memory files. Do not commit, push, stash, clean up or stop anything; list uncommitted or unpushed work in the handoff instead.

## 2. Write the memory file

Save to this project's memory directory (the path is in your system prompt) as `session-handoff-YYYY-MM-DD.md`, using today's date and the memory frontmatter format with `type: project`. If today's file exists, read it and update it. If there is no memory directory, ask where to save it.

Sections, in this order:

1. **Project**: absolute path, and what it is in one or two sentences.
2. **State**: last commit SHA and message, last pushed SHA, uncommitted or untracked files, remote, what's deployed.
3. **Shipped this session**: what changed and why, with file paths.
4. **Remaining tasks**: numbered, next one first, each with file paths and enough detail to start on it.
5. **Open decisions**: anything waiting on the user. Omit if none.
6. **Verified facts**: things confirmed this session, with source URLs, or the command or file that showed it. Put anything unconfirmed under "Not verified".
7. **How the user works**: preferences that came up; link existing feedback memories rather than repeating them. Omit if none.
8. **Resume line**: one line to paste into a fresh session, naming the handoff file's absolute path, the state and the next step.

Never write secret values (keys, tokens, passwords, `.env` contents). Name the variable or file instead.

## 3. Update the index

In `MEMORY.md`, keep one line for the latest handoff, and make sure its SHA and status match the file you just wrote. Leave older handoff files in place.

## 4. Print it

Reply with:

1. The handoff file's absolute path.
2. Uncommitted, unpushed or still-running work, if any, so the user can deal with it before leaving.
3. The whole handoff in one fenced block, ready to paste. It must stand alone, because another machine can't open this memory file: no `[[links]]`, and spell out anything they pointed to. Use a four-backtick fence if the content contains code fences.
4. The resume line in its own fenced block.
5. A last line telling the user to type `/exit` to leave. You can't end the session for them.
