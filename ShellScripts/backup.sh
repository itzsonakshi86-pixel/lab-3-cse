
#!/bin/bash

# Author: Sonakshi Gupta
# Purpose: Create a backup of project files

SOURCE="../"
BACKUP="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

echo "Starting backup..."

tar -czf "$BACKUP" \
  --exclude="../.git" \
  --exclude="../ShellScripts/backup_*.tar.gz" \
  -C .. .

echo "Backup created successfully!"
echo "Backup file: $BACKUP"

