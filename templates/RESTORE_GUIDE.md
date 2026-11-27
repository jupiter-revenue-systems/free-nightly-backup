# Restore Guide (one page)

Something broke. Breathe. Yesterday's copy is saved. Follow this page from the top.

My GitHub repo: `github.com/MY-NAME/business-backup` (fill in)
My backup folder: `business-backup` in my home folder

## Rule for today

**Never put the old copy on top of the current one.** Bring the old copy back as a new file, next to the current one. Compare. Then decide.

## Way 1: on the GitHub website (no commands)

1. Sign in to GitHub and open your `business-backup` repo.
2. Click through the folders to the file you need.
3. Click **History**. You'll see a list of dates.
4. Click the date from before the problem.
5. Open the file from that date and click the **Download** button (or **Raw**, then save the page).
6. Save it with the date in its name, like `homepage-code RESTORED 2026-11-26.txt`.
7. Open both files side by side. Copy what you need back into your site or automation tool by hand, or import the file into your tool.

## Way 2: ask Claude (it does the typing)

Open Claude in the backup folder and paste:

```
Use this RESTORE_GUIDE.md. I need the copy of [file name] from [date, or "before yesterday's change"].
Show me the list of saved dates for that file first.
Then save the old copy as a NEW file next to the current one, with RESTORED and the date in its name.
Don't replace, move or delete the current file.
```

For the technical: that's `git log --oneline -- path/to/file` to list the dates, then `git show COMMIT:path/to/file > "file RESTORED date"` to write the old copy out as a new file. No checkout, no reset, nothing rewritten.

## After the restore

1. Check the live thing. Does the page or automation work again? Look at it yourself.
2. Write one line in your change log: the date, what broke, which dated copy you restored.
3. Tonight's backup saves the fixed version. Nothing else to do.

## If the file isn't in the backup

It was never exported into the backup folder. Check your tool's own version history next. Then add that file to `BACKUP_PLAN.md` so it's covered from now on.

## I practiced this on

Date: __________ File: __________ It worked: yes / no
