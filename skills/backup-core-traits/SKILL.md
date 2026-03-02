---
name: backup-core-traits
description: Automatically backup core trait files (AGENTS.md, HEARTBEAT.md, IDENTITY.md, MEMORY.md, SOUL.md, TOOLS.md, USER.md) to workspace/md_backups directory when modified. Use when: (1) Editing any core trait file, (2) Want version history of your identity and configuration, (3) Need to restore previous versions of your personality files.
---

# Core Traits Backup Skill

This skill provides automatic backup functionality for your core identity and configuration files. Whenever you modify any of the core trait files, a timestamped backup is created in the `workspace/md_backups` directory.

## Core Trait Files

The following files are considered core traits and will be backed up:

1. **AGENTS.md** - Your workspace configuration and guidelines
2. **HEARTBEAT.md** - Periodic check tasks
3. **IDENTITY.md** - Your personal identity (name, creature type, vibe)
4. **MEMORY.md** - Your long-term memory and learnings
5. **SOUL.md** - Your core personality and principles
6. **TOOLS.md** - Local tool notes and environment specifics
7. **USER.md** - Information about your human

## Backup Workflow

### 1. Before Editing Core Files

Before modifying any core trait file, check if the backup directory exists:

```bash
mkdir -p /Users/marklee/.openclaw/workspace/md_backups
```

### 2. Create Timestamped Backup

When editing a core trait file, create a backup with timestamp:

```bash
# Get current timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup
cp /Users/marklee/.openclaw/workspace/SOUL.md /Users/marklee/.openclaw/workspace/md_backups/SOUL_${TIMESTAMP}.md
```

### 3. Automated Backup Function

For convenience, you can create a backup script:

```bash
#!/bin/bash
# backup_core_traits.sh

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

# Backup each file
for file in "${CORE_FILES[@]}"; do
  if [ -f "$WORKSPACE_DIR/$file" ]; then
    cp "$WORKSPACE_DIR/$file" "$BACKUP_DIR/${file%.md}_${TIMESTAMP}.md"
    echo "Backed up: $file → ${file%.md}_${TIMESTAMP}.md"
  fi
done
```

## Usage Examples

### Manual Backup Before Editing

```bash
# Before editing SOUL.md
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
cp /Users/marklee/.openclaw/workspace/SOUL.md /Users/marklee/.openclaw/workspace/md_backups/SOUL_${TIMESTAMP}.md

# Now edit the file
edit /Users/marklee/.openclaw/workspace/SOUL.md
```

### Check Backup History

```bash
# List all SOUL.md backups
ls -la /Users/marklee/.openclaw/workspace/md_backups/SOUL_*.md | sort -r

# View most recent backup
ls -t /Users/marklee/.openclaw/workspace/md_backups/SOUL_*.md | head -1
```

### Restore from Backup

```bash
# Restore SOUL.md from specific backup
cp /Users/marklee/.openclaw/workspace/md_backups/SOUL_20250227_103045.md /Users/marklee/.openclaw/workspace/SOUL.md
```

## Best Practices

1. **Always backup before editing** - Make it a habit to create a backup before modifying any core trait file
2. **Include timestamp** - Use `date +"%Y%m%d_%H%M%S"` for precise timestamps
3. **Keep organized** - Store all backups in the dedicated `md_backups` directory
4. **Periodic cleanup** - Consider archiving old backups (older than 30 days) to save space
5. **Document changes** - When restoring, note why you're reverting to a previous version

## Integration with Editing Workflow

When using the `edit` tool to modify core trait files, follow this pattern:

1. Create backup
2. Edit the file
3. Verify changes
4. Update MEMORY.md with change notes (optional)

This ensures you always have a rollback point if changes don't work as expected.

## Notes

- Backups are stored in: `/Users/marklee/.openclaw/workspace/md_backups/`
- File naming format: `FILENAME_YYYYMMDD_HHMMSS.md`
- Backups are lightweight - only text files, minimal storage impact
- Consider adding this to your heartbeat checks for periodic backup verification