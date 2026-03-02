#!/bin/bash
# backup_core_traits.sh
# Automatically backup core trait files with timestamp

BACKUP_DIR="/Users/marklee/.openclaw/workspace/md_backups"
WORKSPACE_DIR="/Users/marklee/.openclaw/workspace"

# Ensure backup directory exists
mkdir -p "$BACKUP_DIR"

# List of core trait files
CORE_FILES=(
  "AGENTS.md"
  "HEARTBEAT.md"
  "IDENTITY.md"
  "MEMORY.md"
  "SOUL.md"
  "TOOLS.md"
  "USER.md"
)

# Create timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
echo "=== Core Traits Backup - $TIMESTAMP ==="

# Backup each file
BACKUP_COUNT=0
for file in "${CORE_FILES[@]}"; do
  SOURCE_FILE="$WORKSPACE_DIR/$file"
  BACKUP_FILE="$BACKUP_DIR/${file%.md}_${TIMESTAMP}.md"
  
  if [ -f "$SOURCE_FILE" ]; then
    cp "$SOURCE_FILE" "$BACKUP_FILE"
    echo "✅ Backed up: $file → ${file%.md}_${TIMESTAMP}.md"
    BACKUP_COUNT=$((BACKUP_COUNT + 1))
  else
    echo "⚠️  Skipped: $file (not found)"
  fi
done

echo "=== Backup complete: $BACKUP_COUNT files backed up ==="
echo "Backup directory: $BACKUP_DIR"