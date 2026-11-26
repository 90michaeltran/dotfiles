#!/usr/bin/env bash
############################
# Sets up a Mac from ~/dotfiles. Safe to re-run: installs what's missing,
# upgrades Homebrew formulae, and symlinks configs. Anything already in the
# way of a symlink is moved to ~/dotfiles_old/<timestamp>/, never deleted.
############################
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/dotfiles_old/$(date +%Y%m%d-%H%M%S)"
RECTANGLE_PLIST="$DOTFILES/rectangle/com.knollsoft.Rectangle.plist"

if [ "${1:-}" = "--export-rectangle" ]; then
  defaults export com.knollsoft.Rectangle "$RECTANGLE_PLIST"
  plutil -convert xml1 "$RECTANGLE_PLIST"
  for key in "NSStatusItem Preferred Position Item-0" "NSWindow Frame SUUpdateAlert" \
             SULastCheckTime SUHasLaunchedBefore lastVersion internalTilingNotified; do
    plutil -remove "$key" "$RECTANGLE_PLIST" 2>/dev/null || true
  done
  echo "exported Rectangle settings to $RECTANGLE_PLIST"
  exit 0
fi

FORMULAE=(cmake fzf pyenv git-lfs gh)
CASKS=(
  "hammerspoon:Hammerspoon"
  "karabiner-elements:Karabiner-Elements"
  "rectangle:Rectangle"
)
LINKS=(
  "zshrc:$HOME/.zshrc"
  "vimrc:$HOME/.vimrc"
  "vim:$HOME/.vim"
  "gitconfig:$HOME/.gitconfig"
  "hammerspoon:$HOME/.hammerspoon"
  "karabiner:$HOME/.config/karabiner"
  "vscode/keybindings.json:$HOME/Library/Application Support/Code/User/keybindings.json"
)

log() { printf '\n==> %s\n' "$*"; }

link() {
  local src="$DOTFILES/$1" dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "ok      $dst"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$BACKUP_DIR"
    mv "$dst" "$BACKUP_DIR/"
    echo "backup  $dst -> $BACKUP_DIR/"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "linked  $dst -> $src"
}

if [ "$(uname)" != "Darwin" ]; then
  echo "This script only supports macOS." >&2
  exit 1
fi

log "Homebrew"
if [ -x /opt/homebrew/bin/brew ]; then
  BREW=/opt/homebrew/bin/brew
elif [ -x /usr/local/bin/brew ]; then
  BREW=/usr/local/bin/brew
else
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  BREW=/opt/homebrew/bin/brew
fi
eval "$("$BREW" shellenv)"
brew update

log "Formulae (installs missing, upgrades outdated)"
brew install "${FORMULAE[@]}"

log "Apps"
for entry in "${CASKS[@]}"; do
  cask="${entry%%:*}" app="${entry#*:}"
  if [ -d "/Applications/$app.app" ]; then
    echo "ok      $app (updates itself)"
  else
    brew install --cask "$cask"
  fi
done

log "oh-my-zsh"
if [ -d "$HOME/.oh-my-zsh" ]; then
  echo "ok      ~/.oh-my-zsh (updates itself)"
else
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

log "Symlinks"
for entry in "${LINKS[@]}"; do
  link "${entry%%:*}" "${entry#*:}"
done

log "Rectangle settings"
# Rectangle keeps settings in macOS preferences, not a file, so they're imported
# rather than symlinked. Save local changes first with: ./install.sh --export-rectangle
if pkill -x Rectangle 2>/dev/null; then sleep 1; fi
defaults import com.knollsoft.Rectangle "$RECTANGLE_PLIST"
echo "imported $RECTANGLE_PLIST"

log "Vim plugins"
vim -E -s -u "$HOME/.vimrc" +'PlugInstall --sync' +qa || echo "PlugInstall reported errors; open vim and run :PlugInstall"

log "Starting apps"
launchctl kickstart -k "gui/$(id -u)/org.pqrs.service.agent.karabiner_console_user_server" 2>/dev/null || true
open -g -a Karabiner-Elements
open -g -a Hammerspoon
open -g -a Rectangle

cat <<'EOF'

Done. On a new Mac, grant these once in System Settings > Privacy & Security:
  - Accessibility: Hammerspoon
  - Input Monitoring + driver extension: Karabiner-Elements
  - Accessibility: Rectangle
Then open a new terminal (or run: source ~/.zshrc).
EOF
