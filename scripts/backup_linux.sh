#!/bin/bash
# backup_linux.sh - archives ~/assignment/linux into ~/assignment/backups/linux-<timestamp>.tar.gz

SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$BACKUP_DIR/linux-$TIMESTAMP.tar.gz"

# Stop with an error if the folder we want to back up is missing
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: source folder $SOURCE does not exist. Backup cancelled." >&2
    exit 1
fi

# Create the backup folder if it is missing (-p = no error if it already exists)
mkdir -p "$BACKUP_DIR"

# -c create, -z gzip, -f file name; -C moves into ~/assignment so the archive holds "linux/..."
if tar -czf "$ARCHIVE" -C "$HOME/assignment" linux; then
    echo "Backup created: $ARCHIVE"
else
    echo "ERROR: tar failed while creating $ARCHIVE" >&2
    exit 1
fi
