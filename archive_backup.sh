#!/bin/bash

# Usage: ./archive_backup.sh <directory_to_archive>

# 1. Check that an argument was given
if [ -z "$1" ]; then
    echo "Usage: $0 <directory_to_archive>"
    exit 1
fi

SRC_DIR="$1"
LOG_FILE="archive.log"

# 2. Check that the directory exists
if [ ! -d "$SRC_DIR" ]; then
    echo "Error: Directory '$SRC_DIR' does not exist."
    exit 1
fi

# 3. Build a timestamped archive name
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="$(basename "$SRC_DIR")_$TIMESTAMP.tar.gz"

# 4. Create the archive
tar -czf "$ARCHIVE_NAME" "$SRC_DIR" 2>/dev/null

# 5. Verify the archive was created successfully
if [ $? -eq 0 ] && [ -s "$ARCHIVE_NAME" ] && tar -tzf "$ARCHIVE_NAME" > /dev/null 2>&1; then
    STATUS="SUCCESS"
else
    STATUS="FAILED"
fi

# 6. Record details in the log file
CREATION_TIME=$(date +"%Y-%m-%d %H:%M:%S")
echo "Archive: $ARCHIVE_NAME | Created: $CREATION_TIME | Status: $STATUS" >> "$LOG_FILE"

# 7. Display result on screen
echo "Archive Name : $ARCHIVE_NAME"
echo "Created At   : $CREATION_TIME"
echo "Status       : $STATUS"
