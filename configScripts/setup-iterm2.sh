#!/usr/bin/env bash
set -e

# iTerm2 config, set up to mirror configs/kitty.conf as closely as iTerm2 allows.
# Profile settings (font, colors, key bindings) live in a Dynamic Profile.
# App-wide settings that profiles can't hold are written with `defaults`.

if [[ $OSTYPE != 'darwin'* ]]; then
    ./print.sh "iTerm2 is macOS only. Skipping iTerm2 config..."
    exit 0
fi

# Must match "Guid" in configs/iterm2/beleyenv.json
profileGuid="8C2B1F4E-6A3D-4E7B-9F1A-BE1E7E0C0DE5"

dynamicProfilesDir="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
mkdir -p "$dynamicProfilesDir"
ln -sf "$(pwd)/configs/iterm2/beleyenv.json" "$dynamicProfilesDir/beleyenv.json"

if pgrep -xq iTerm2; then
    ./print.sh "[WARN] iTerm2 is running. Quit and re-open it (not from inside iTerm2) if these settings don't stick."
fi

# Use the Beleyenv profile for new windows/tabs/panes.
defaults write com.googlecode.iterm2 "Default Bookmark Guid" -string "$profileGuid"

# Tab bar: bottom, hidden with a single tab (kitty: tab_bar_edge bottom, tab_bar_min_tabs 2)
defaults write com.googlecode.iterm2 TabViewType -int 1
defaults write com.googlecode.iterm2 HideTab -bool true

# Panes: no title bars and no dimming of inactive panes.
# The focused pane is the one with the solid cursor; inactive panes show a hollow one.
defaults write com.googlecode.iterm2 ShowPaneTitles -bool false
defaults write com.googlecode.iterm2 DimInactiveSplitPanes -bool false
defaults write com.googlecode.iterm2 DimBackgroundWindows -bool false

# Mouse (kitty: copy_on_select no, focus_follows_mouse no)
defaults write com.googlecode.iterm2 CopySelection -bool false
defaults write com.googlecode.iterm2 FocusFollowsMouse -bool false

# Never confirm closing/quitting (kitty: confirm_os_window_close 0)
defaults write com.googlecode.iterm2 PromptOnQuit -bool false
defaults write com.googlecode.iterm2 OnlyWhenMoreTabs -bool false

# kitty: macos_quit_when_last_window_closed no
defaults write com.googlecode.iterm2 QuitWhenAllWindowsClosed -bool false

./print.sh "iTerm2 config installed!"
