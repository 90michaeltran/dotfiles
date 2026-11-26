# dotfiles

## Installation
Clone into the home directory and run the installer:

```
git clone git@github-personal:90michaeltran/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` is safe to re-run. It installs Homebrew, the formulae and apps listed at the top of the script, and oh-my-zsh if missing, then symlinks every config (zsh, vim, git, Hammerspoon, Karabiner, VS Code keybindings) into place. Anything already in the way is moved to `~/dotfiles_old/<timestamp>/`.

Rectangle stores its settings in macOS preferences, so `install.sh` imports `rectangle/com.knollsoft.Rectangle.plist` on every run, overwriting local Rectangle settings. After changing a Rectangle shortcut, save it back to the repo with `./install.sh --export-rectangle` and commit.

On a new Mac, grant once in System Settings > Privacy & Security:
- Accessibility: Hammerspoon
- Input Monitoring and the driver extension: Karabiner-Elements
- Accessibility: Rectangle

The `github-personal` host alias needs a matching entry in `~/.ssh/config` pointing at your personal key. On a fresh machine without it, clone over HTTPS instead.
