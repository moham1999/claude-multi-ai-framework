#!/usr/bin/env bash
# Sync Claude Multi-AI Framework to Global Configuration
# Usage: ./sync-claude-config.sh [--dry-run] [--yes] [--skills-only] [--commands-only] [--agents-only]

set -euo pipefail

# Configuration
FRAMEWORK_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GLOBAL_DIR="$HOME/.claude"
BACKUP_DIR="$GLOBAL_DIR/backups"
LOG_FILE="$GLOBAL_DIR/sync.log"
MAX_BACKUPS=10

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Flags
DRY_RUN=false
AUTO_YES=false
SYNC_SKILLS=true
SYNC_COMMANDS=true
SYNC_AGENTS=true

# Parse arguments
while [[ $# -gt 0 ]]; do
  case $1 in
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --yes|-y)
      AUTO_YES=true
      shift
      ;;
    --skills-only)
      SYNC_COMMANDS=false
      SYNC_AGENTS=false
      shift
      ;;
    --commands-only)
      SYNC_SKILLS=false
      SYNC_AGENTS=false
      shift
      ;;
    --agents-only)
      SYNC_SKILLS=false
      SYNC_COMMANDS=false
      shift
      ;;
    --help|-h)
      echo "Usage: sync-claude-config.sh [OPTIONS]"
      echo ""
      echo "Options:"
      echo "  --dry-run          Preview changes without applying them"
      echo "  --yes, -y          Skip confirmation prompts"
      echo "  --skills-only      Only sync skills directory"
      echo "  --commands-only    Only sync commands directory"
      echo "  --agents-only      Only sync agents directory"
      echo "  --help, -h         Show this help message"
      echo ""
      echo "Syncs Multi-AI Framework files to global Claude configuration."
      echo "Creates timestamped backups before making changes."
      exit 0
      ;;
    *)
      echo -e "${RED}Unknown option: $1${NC}"
      exit 1
      ;;
  esac
done

# Logging function
log() {
  local level=$1
  shift
  local message="$*"
  local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
  echo "[$timestamp] [$level] $message" >> "$LOG_FILE"

  case $level in
    ERROR)
      echo -e "${RED}✗ $message${NC}"
      ;;
    SUCCESS)
      echo -e "${GREEN}✓ $message${NC}"
      ;;
    WARNING)
      echo -e "${YELLOW}⚠ $message${NC}"
      ;;
    INFO)
      echo -e "${BLUE}ℹ $message${NC}"
      ;;
    *)
      echo "$message"
      ;;
  esac
}

# Check if framework repo is clean
check_framework_status() {
  log INFO "Checking framework repository status..."

  cd "$FRAMEWORK_DIR"

  if ! git rev-parse --is-inside-work-tree &>/dev/null; then
    log WARNING "Framework directory is not a git repository"
    return 0
  fi

  if [[ -n $(git status --porcelain) ]]; then
    log WARNING "Framework repository has uncommitted changes"
    log INFO "Consider committing changes before syncing"

    if [[ "$AUTO_YES" == false ]]; then
      read -p "Continue anyway? (y/N) " -n 1 -r
      echo
      if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        log ERROR "Sync cancelled by user"
        exit 1
      fi
    fi
  else
    log SUCCESS "Framework repository is clean"
  fi
}

# Create backup
create_backup() {
  local timestamp=$(date '+%Y-%m-%d-%H%M%S')
  local backup_path="$BACKUP_DIR/$timestamp"

  if [[ "$DRY_RUN" == true ]]; then
    log INFO "[DRY RUN] Would create backup at: $backup_path"
    return 0
  fi

  log INFO "Creating backup..."
  mkdir -p "$backup_path"

  # Backup directories that will be synced
  if [[ "$SYNC_SKILLS" == true && -d "$GLOBAL_DIR/skills" ]]; then
    cp -r "$GLOBAL_DIR/skills" "$backup_path/"
  fi

  if [[ "$SYNC_COMMANDS" == true && -d "$GLOBAL_DIR/commands" ]]; then
    cp -r "$GLOBAL_DIR/commands" "$backup_path/"
  fi

  if [[ "$SYNC_AGENTS" == true && -d "$GLOBAL_DIR/agents" ]]; then
    cp -r "$GLOBAL_DIR/agents" "$backup_path/"
  fi

  log SUCCESS "Backup created at: $backup_path"

  # Clean up old backups
  cleanup_old_backups
}

# Clean up old backups
cleanup_old_backups() {
  if [[ "$DRY_RUN" == true ]]; then
    return 0
  fi

  local backup_count=$(find "$BACKUP_DIR" -maxdepth 1 -type d | tail -n +2 | wc -l)

  if [[ $backup_count -gt $MAX_BACKUPS ]]; then
    log INFO "Cleaning up old backups (keeping last $MAX_BACKUPS)..."
    find "$BACKUP_DIR" -maxdepth 1 -type d | tail -n +2 | sort | head -n -$MAX_BACKUPS | xargs rm -rf
    log SUCCESS "Old backups cleaned up"
  fi
}

# Compare files and determine sync direction
compare_files() {
  local framework_file=$1
  local global_file=$2
  local rel_path=$3

  # If global file doesn't exist, sync from framework
  if [[ ! -f "$global_file" ]]; then
    echo "NEW"
    return 0
  fi

  # Compare sizes and timestamps
  local framework_size=$(stat -f %z "$framework_file" 2>/dev/null || echo 0)
  local global_size=$(stat -f %z "$global_file" 2>/dev/null || echo 0)
  local framework_time=$(stat -f %m "$framework_file" 2>/dev/null || echo 0)
  local global_time=$(stat -f %m "$global_file" 2>/dev/null || echo 0)

  # Special case: typescript-validation.md - global is more comprehensive
  if [[ "$rel_path" == "skills/typescript-validation.md" ]]; then
    if [[ $global_size -gt $framework_size ]]; then
      echo "CONFLICT:GLOBAL_NEWER"
      return 0
    fi
  fi

  # If framework is newer, sync from framework
  if [[ $framework_time -gt $global_time ]]; then
    echo "FRAMEWORK_NEWER"
    return 0
  fi

  # If sizes differ significantly, flag as conflict
  local size_diff=$((framework_size - global_size))
  if [[ ${size_diff#-} -gt 100 ]]; then  # More than 100 bytes difference
    if [[ $framework_time -eq $global_time ]]; then
      echo "CONFLICT:SIZE_MISMATCH"
      return 0
    fi
  fi

  # Files are in sync
  echo "SYNC"
  return 0
}

# Sync a single file
sync_file() {
  local source=$1
  local dest=$2
  local rel_path=$3

  local status=$(compare_files "$source" "$dest" "$rel_path")

  case $status in
    NEW)
      log INFO "New file: $rel_path"
      if [[ "$DRY_RUN" == false ]]; then
        mkdir -p "$(dirname "$dest")"
        cp "$source" "$dest"
      fi
      return 0
      ;;
    FRAMEWORK_NEWER)
      log INFO "Updating: $rel_path"
      if [[ "$DRY_RUN" == false ]]; then
        cp "$source" "$dest"
      fi
      return 0
      ;;
    CONFLICT:GLOBAL_NEWER)
      log WARNING "Conflict: $rel_path (global is more comprehensive)"
      log INFO "  Framework: $(stat -f %z "$source") bytes"
      log INFO "  Global:    $(stat -f %z "$dest") bytes"
      log WARNING "  Skipping (use manual review to resolve)"
      return 1
      ;;
    CONFLICT:SIZE_MISMATCH)
      log WARNING "Conflict: $rel_path (size mismatch)"
      log INFO "  Framework: $(stat -f %z "$source") bytes"
      log INFO "  Global:    $(stat -f %z "$dest") bytes"
      log WARNING "  Skipping (use --force or manual review)"
      return 1
      ;;
    SYNC)
      # File already in sync, skip silently
      return 2
      ;;
    *)
      log ERROR "Unknown status: $status for $rel_path"
      return 1
      ;;
  esac
}

# Sync directory
sync_directory() {
  local source_dir=$1
  local dest_dir=$2
  local dir_name=$3

  log INFO "Syncing $dir_name..."

  local new_count=0
  local updated_count=0
  local conflict_count=0
  local synced_count=0

  # Create destination if it doesn't exist
  if [[ ! -d "$dest_dir" ]]; then
    if [[ "$DRY_RUN" == false ]]; then
      mkdir -p "$dest_dir"
    fi
    log INFO "Created directory: $dest_dir"
  fi

  # Sync all .md files
  local temp_file="/tmp/sync-files-$$"
  find "$source_dir" -type f -name "*.md" > "$temp_file"

  while IFS= read -r source_file; do
    local rel_path="${source_file#$source_dir/}"
    local dest_file="$dest_dir/$rel_path"

    set +e  # Temporarily disable exit on error
    sync_file "$source_file" "$dest_file" "$dir_name/$rel_path"
    local result=$?
    set -e  # Re-enable exit on error

    case $result in
      0)
        if [[ ! -f "$dest_file" ]]; then
          ((new_count++))
        else
          ((updated_count++))
        fi
        ;;
      1)
        ((conflict_count++))
        ;;
      2)
        ((synced_count++))
        ;;
    esac
  done < "$temp_file"

  rm -f "$temp_file"

  # Summary
  log SUCCESS "$dir_name sync complete:"
  if [[ $new_count -gt 0 ]]; then
    log INFO "  New: $new_count"
  fi
  if [[ $updated_count -gt 0 ]]; then
    log INFO "  Updated: $updated_count"
  fi
  if [[ $synced_count -gt 0 ]]; then
    log INFO "  Already synced: $synced_count"
  fi
  if [[ $conflict_count -gt 0 ]]; then
    log WARNING "  Conflicts: $conflict_count (manual review needed)"
  fi
}

# Main sync function
main() {
  log INFO "Starting Claude Config Sync"
  log INFO "Framework: $FRAMEWORK_DIR"
  log INFO "Global:    $GLOBAL_DIR"

  if [[ "$DRY_RUN" == true ]]; then
    log WARNING "DRY RUN MODE - No changes will be made"
  fi

  # Pre-sync checks
  check_framework_status

  # Show what will be synced
  echo ""
  log INFO "Will sync:"
  [[ "$SYNC_SKILLS" == true ]] && log INFO "  • Skills"
  [[ "$SYNC_COMMANDS" == true ]] && log INFO "  • Commands"
  [[ "$SYNC_AGENTS" == true ]] && log INFO "  • Agents"
  echo ""

  # Confirmation
  if [[ "$AUTO_YES" == false && "$DRY_RUN" == false ]]; then
    read -p "Continue with sync? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
      log INFO "Sync cancelled"
      exit 0
    fi
  fi

  # Create backup before syncing
  if [[ "$DRY_RUN" == false ]]; then
    create_backup
  fi

  echo ""

  # Sync directories
  if [[ "$SYNC_SKILLS" == true ]]; then
    sync_directory "$FRAMEWORK_DIR/skills" "$GLOBAL_DIR/skills" "skills"
    echo ""
  fi

  if [[ "$SYNC_COMMANDS" == true ]]; then
    sync_directory "$FRAMEWORK_DIR/commands" "$GLOBAL_DIR/commands" "commands"
    echo ""
  fi

  if [[ "$SYNC_AGENTS" == true ]]; then
    sync_directory "$FRAMEWORK_DIR/agents" "$GLOBAL_DIR/agents" "agents"
    echo ""
  fi

  # Final summary
  log SUCCESS "Sync complete!"

  if [[ "$DRY_RUN" == true ]]; then
    log INFO "This was a dry run. Run without --dry-run to apply changes."
  else
    log INFO "Backup location: $BACKUP_DIR/$(date '+%Y-%m-%d-%H%M%S')"
    log INFO "Log file: $LOG_FILE"
  fi
}

# Run main function
main
