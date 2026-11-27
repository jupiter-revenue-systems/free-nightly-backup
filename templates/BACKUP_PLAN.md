# My Backup Plan

Filled in on: YYYY-MM-DD

## The basics

| | |
|---|---|
| My computer | Mac / Windows / Linux |
| Backup folder | `business-backup` in my home folder |
| GitHub repo name | `business-backup` |
| Is the repo private? | Yes (checked on: YYYY-MM-DD) |
| Backup runs at | __:__ every night |
| Where I see the last run | `backup.log` in the backup folder, and the dates on GitHub |

## What's in the backup

| Folder | What's in it | Where it comes from | How it gets there |
|---|---|---|---|
| `site/` | | | I export before each change |
| `automations/` | | | I export before each change |
| `prompts/` | | | Saved here directly |

## What's NOT in the backup (and where it's kept)

| Thing | Where a copy lives |
|---|---|
| CRM contacts | |
| Payment records | |
| | |

## My weekly 1-minute check

Every Monday:

1. Open GitHub. Is there a line from the last few nights?
2. Open `backup.log`. Any line that says DID NOT FINISH?
3. Did I change anything online last week that I didn't export?

## If the backup stops

Open Claude in the backup folder and say:

```
Read backup.log and BACKUP_PLAN.md. My nightly backup stopped. Tell me in plain words what went wrong. Don't delete anything and don't force anything. Give me one step at a time.
```
