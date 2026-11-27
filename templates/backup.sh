#!/bin/sh
# Nightly backup.
# Plain words: this takes a dated snapshot of your backup folder and sends it
# to your private GitHub repo. It only adds. It never deletes or rewrites history.

# Make sure the timer can find git.
PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$PATH"

BACKUP_DIR="$HOME/business-backup"
LOG="$BACKUP_DIR/backup.log"
NOW="$(date '+%Y-%m-%d %H:%M')"

cd "$BACKUP_DIR" || { echo "$NOW could not open $BACKUP_DIR" >> "$HOME/backup-error.log"; exit 1; }

# Stage every new or changed file. .gitignore keeps secrets and the log out.
git add -A

# Nothing changed since last night? Write that down and stop.
if git diff --cached --quiet; then
  echo "$NOW nothing changed" >> "$LOG"
  exit 0
fi

# Take the dated snapshot, then send it to GitHub.
if git commit -q -m "Nightly backup $NOW" && git push -q origin main; then
  echo "$NOW backed up" >> "$LOG"
else
  echo "$NOW BACKUP DID NOT FINISH. Open Claude and say: read backup.log and help me." >> "$LOG"
  exit 1
fi
