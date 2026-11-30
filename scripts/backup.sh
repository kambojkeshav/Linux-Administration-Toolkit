
#!/bin/bash

echo "=================================="
echo "       BACKUP MANAGEMENT"
echo "=================================="

SOURCE="$HOME/Linux_Admin_Toolkit"
DEST="$SOURCE/backups"

mkdir -p "$DEST"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE="$DEST/backup_$DATE.tar.gz"

tar -czf "$BACKUP_FILE" \
    --exclude="$DEST" \
    -C "$(dirname "$SOURCE")" \
    "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
else
    echo "Backup creation failed!"
fi

echo "=================================="

