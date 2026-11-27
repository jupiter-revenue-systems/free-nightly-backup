# Set the Nightly Timer

The timer runs `backup.sh` at the same time every day. Pick a time the computer is on. Your AI does this part with you. This page is its reference, and yours if you're curious.

In every example, the backup runs at 2:00 AM. Change the time to yours.

## Mac

Macs have a built-in timer called launchd. If the Mac is asleep at the set time, it runs the backup when the Mac wakes up.

1. Save the block below as a file named `com.business.backup.plist` in the folder `~/Library/LaunchAgents/`.
2. Replace `YOUR-USER-NAME` with your Mac user name (2 places).
3. Turn it on with the command under the block.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>com.business.backup</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/sh</string>
    <string>/Users/YOUR-USER-NAME/business-backup/backup.sh</string>
  </array>
  <key>StartCalendarInterval</key>
  <dict>
    <key>Hour</key>
    <integer>2</integer>
    <key>Minute</key>
    <integer>0</integer>
  </dict>
  <key>StandardErrorPath</key>
  <string>/Users/YOUR-USER-NAME/backup-error.log</string>
</dict>
</plist>
```

Turn it on:

```
launchctl load ~/Library/LaunchAgents/com.business.backup.plist
```

## Linux

Linux uses a timer list called cron. Open it with `crontab -e` and add this one line:

```
0 2 * * * /bin/sh "$HOME/business-backup/backup.sh"
```

Cron doesn't catch up on a missed night. If the computer was off at 2:00 AM, the next run is the next night.

## Windows

Windows uses Task Scheduler. You'll need Git for Windows installed, because it brings the small program that can run `backup.sh`.

1. Open Task Scheduler and choose Create Basic Task.
2. Name it `Nightly Backup`. Trigger: Daily, 2:00 AM.
3. Action: Start a program.
4. Program: `C:\Program Files\Git\bin\sh.exe`
5. Arguments: the full path to your `backup.sh`, like `C:\Users\YOUR-USER-NAME\business-backup\backup.sh`
6. In the task's settings, tick "Run task as soon as possible after a scheduled start is missed".

Your AI will check the Git path on your computer, because it can be different.

## Check the timer worked

The morning after, open `backup.log` in your backup folder. You should see a new line with last night's date. It says one of 3 things:

- `backed up`: new changes were saved to GitHub
- `nothing changed`: the timer ran, and there was nothing new to save
- `BACKUP DID NOT FINISH`: open Claude in the backup folder and say "read backup.log and help me"

## The sign-in has to work without you

The timer runs when you're not there, so GitHub has to already know it's you. Sign in once with the GitHub Desktop app or the GitHub command line tool, on this computer, as this user. Never save a password or key in a file inside the backup folder.
