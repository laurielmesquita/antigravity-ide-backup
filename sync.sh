#!/usr/bin/env bash

# -----------------------------------------------------------------------------
# Space Square Engineering - Antigravity IDE Configuration Scriptor
# -----------------------------------------------------------------------------
# Dynamic tool to synchronize, secure and restore IDE profiles in macOS environment.
# -----------------------------------------------------------------------------

# Exit on error
set -e

# ANSI Color Codes (Dracula Pro palette inspired)
PURPLE='\033[0;95m'
PINK='\033[0;91m'
CYAN='\033[0;96m'
GREEN='\033[0;92m'
YELLOW='\033[0;93m'
RESET='\033[0m'
BOLD='\033[1m'

# Resolve absolute paths dynamically
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIVE_SETTINGS_DIR="$HOME/Library/Application Support/Antigravity IDE/User"
LIVE_SETTINGS_FILE="$LIVE_SETTINGS_DIR/settings.json"
IDE_CLI="$HOME/.antigravity-ide/antigravity-ide/bin/antigravity-ide"

# Helper for stylized logging
log_info() {
    echo -e "${CYAN}${BOLD}[INFO]${RESET} $1"
}

log_success() {
    echo -e "${GREEN}${BOLD}[SUCCESS]${RESET} $1"
}

log_warn() {
    echo -e "${YELLOW}${BOLD}[WARNING]${RESET} $1"
}

log_error() {
    echo -e "${PINK}${BOLD}[ERROR]${RESET} $1"
}

show_header() {
    echo -e "${PURPLE}${BOLD}"
    echo "========================================================="
    echo "       Space Square - Antigravity IDE Sync Utility       "
    echo "========================================================="
    echo -e "${RESET}"
}

usage() {
    show_header
    echo "Usage: ./sync.sh [backup|restore]"
    echo ""
    echo "Commands:"
    echo "  backup    Save live settings and extension registry to repository."
    echo "  restore   Deploy repository configurations and extensions back to system."
    echo ""
    exit 1
}

# Validate that the CLI binary exists
validate_cli() {
    if [ ! -f "$IDE_CLI" ]; then
        log_error "Antigravity IDE CLI binary not found at:"
        echo "  $IDE_CLI"
        echo "  Please ensure the IDE is correctly installed."
        exit 1
    fi
}

# Backup Action
do_backup() {
    show_header
    log_info "Starting Antigravity IDE Profile Backup..."
    
    # 1. Back up Settings
    if [ -f "$LIVE_SETTINGS_FILE" ]; then
        log_info "Copying live settings.json..."
        cp "$LIVE_SETTINGS_FILE" "$SCRIPT_DIR/settings.json"
        log_success "settings.json backup generated successfully."
    else
        log_warn "No live settings.json found at: $LIVE_SETTINGS_FILE"
    fi
    
    # 2. Back up Extensions List
    validate_cli
    log_info "Fetching installed extensions registry..."
    "$IDE_CLI" --list-extensions | grep "\." | grep -v "\[" > "$SCRIPT_DIR/extensions.txt" || true
    
    log_success "extensions.txt updated with $(wc -l < "$SCRIPT_DIR/extensions.txt" | xargs) extensions."
    echo ""
    log_success "Backup sequence finalized. Ready to commit changes to remote repository."
}

# Restore Action
do_restore() {
    show_header
    log_info "Initializing Restoration Sequence..."
    
    # 1. Restore Settings
    if [ -f "$SCRIPT_DIR/settings.json" ]; then
        log_info "Ensuring target directories exist..."
        mkdir -p "$LIVE_SETTINGS_DIR"
        
        log_info "Deploying settings.json to system path..."
        cp "$SCRIPT_DIR/settings.json" "$LIVE_SETTINGS_FILE"
        log_success "settings.json restored successfully."
    else
        log_error "No settings.json found in backup repository to restore!"
        exit 1
    fi
    
    # 2. Restore Extensions
    if [ -f "$SCRIPT_DIR/extensions.txt" ]; then
        validate_cli
        log_info "Installing registered extensions from extensions.txt..."
        
        while IFS= read -r extension || [ -n "$extension" ]; do
            # Skip empty lines or comments
            [[ -z "$extension" || "$extension" =~ ^# ]] && continue
            
            log_info "Installing extension: ${BOLD}$extension${RESET}..."
            "$IDE_CLI" --install-extension "$extension" > /dev/null 2>&1 || log_warn "Failed to install $extension (may already be present or unavailable)"
        done < "$SCRIPT_DIR/extensions.txt"
        
        log_success "All extensions processed."
    else
        log_warn "No extensions.txt registry found. Skipping extension deployment."
    fi
    
    echo ""
    log_success "Restoration complete! Please restart your Antigravity IDE."
    echo -e "${YELLOW}${BOLD}Note:${RESET} Ensure Fira Code font is installed on your macOS system for optimal display."
}

# Entry point
case "$1" in
    backup)
        do_backup
        ;;
    restore)
        do_restore
        ;;
    *)
        usage
        ;;
esac
