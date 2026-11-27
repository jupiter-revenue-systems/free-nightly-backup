# The Backup You'll Never Think About

A pack you drop into Claude. It sets up a nightly backup of your site code and automations to GitHub, plus a one-page restore guide.

**The promise:** in about 30 minutes you'll have a backup that saves to a private GitHub repo every night, and you'll have restored one file from it. If anything breaks, you're one step from yesterday.

## Who it's for

Coaches, agency owners and creators with a live site and a few automations, and no copy of either. You don't need to be technical. Claude asks one question at a time and does the typing.

I'm Ekai Stone. My own backup runs every night on an always-on Mac mini, without me. This is the starter version of that.

## What's inside

| File | What it is |
|---|---|
| `START_HERE.md` | Written to the AI. It holds the whole plan and the safety rules |
| `templates/WHAT_TO_BACK_UP.md` | A checklist: the 3 folders to start with, and what never goes in |
| `templates/BACKUP_PLAN.md` | Your plan, filled in during the interview |
| `templates/backup.sh` | The small script the nightly timer runs. It only adds. It never deletes |
| `templates/gitignore.txt` | Keeps passwords and keys out of the backup |
| `templates/SCHEDULE.md` | How the nightly timer gets set on Mac, Linux and Windows |
| `templates/RESTORE_GUIDE.md` | One page for the bad day |

## How to use it

1. Unzip this pack.
2. Open the folder in Claude Code or Claude Cowork. In Claude Chat or ChatGPT, upload the files instead and it'll walk you through by hand.
3. Paste: `Read START_HERE.md in this folder and follow it. Interview me one question at a time. Don't run any command until you've told me in plain words what it does and I've said OK.`
4. Answer the questions. Sign in to GitHub yourself when asked. Never paste a password or key into a chat.
5. Look at GitHub with your own eyes after the first backup.
6. Practice one restore with `RESTORE_GUIDE.md`.

## What it doesn't do

- It backs up what's in the backup folder. Online tools need an export into that folder. The pack sets that up for one tool, not all of them.
- It doesn't back up CRM contacts, payment records or a database.
- Your computer has to be on at backup time.
- It doesn't warn you when a night gets missed. You check the log.

## Next

- More free training: https://ekaistone.com/training
- Your site is safe from loss. Next, protect it from copycats with the free guide "Someone Copied Your Site. Now What?" on the training page.
- A client portal built for your business: https://ekaistone.com/portal-system

Free to use. (c) Jupiter Revenue Systems. Don't resell.
