#!/bin/bash
set -euo pipefail

dotfiles=(
	'.zshrc'
	'.tmux.conf'
	'.vimrc'
	'.emacs.d/init.el'
)

# Files that live under ~/.config/<path> instead of directly in $HOME.
config_dotfiles=(
	'kitty/kitty.conf'
	'kitty/colors.conf'
	'kitty/font-size.py'
	'btop/btop.conf'
	'arch-update/arch-update.conf'
	'btop/themes/kitty.theme'
)

# KDE Plasma settings (look/theme, panels, shortcuts). Source lives under
# kde/<name>, but each targets $HOME/.config/<name> directly (not nested).
kde_dotfiles=(
	'kdeglobals'
	'kwinrc'
	'plasmarc'
	'plasmaparc'
	'plasmanotifyrc'
	'kglobalshortcutsrc'
	'dolphinrc'
	'kscreenlockerrc'
	'ksmserverrc'
	'plasma-localerc'
)

# Extend config_dotfiles for yay, which lives in its own subdir like kitty.
config_dotfiles+=('yay/config.json')

# Files that live under ~/.local/share/<path>.
local_share_dotfiles=(
	'user-places.xbel'
)

# GTK/Qt look-and-feel and misc app settings that don't have a natural
# subdir of their own. Source lives under misc/<name>, targets
# $HOME/.config/<name> directly.
misc_dotfiles=(
	'gtkrc'
	'gtkrc-2.0'
	'QtProject.conf'
	'mimeapps.list'
	'klaunchrc'
)

# Whole directories under ~/.config/<name>, symlinked as a unit rather than
# file-by-file (e.g. GTK theme CSS + its asset SVGs).
config_dir_dotfiles=(
	'gtk-3.0'
	'gtk-4.0'
	'xsettingsd'
	'panel-colorizer'
)

# Plasmoids not available as a distro/AUR package (installed via KDE's "Get
# New Widgets"). Source lives under plasmoids/<id>, symlinked as a unit to
# $HOME/.local/share/plasma/plasmoids/<id>. Their settings travel separately
# inside plasma-org.kde.plasma.desktop-appletsrc (see kde_dotfiles above).
plasmoid_dotfiles=(
	'io.github.kevinbudz.quickclock'
	'org.kde.plasma.advanced-weather-widget'
)

# Individual KDE settings, for config files that also hold per-machine
# settings (e.g. kcminputrc has device-specific touchpad/mouse config), so
# the whole file shouldn't be symlinked. Written with kwriteconfig6.
# Format: "file:group:key:value".
kde_settings=(
	'kcminputrc:Keyboard:RepeatRate:60'
	# Keep clipboard contents after the source app quits, so Spectacle
	# screenshots can still be pasted after it closes on copy.
	'klipperrc:General:NoEmptyClipboard:true'
)

# Firefox profile files. Source lives under firefox/<name>, symlinked into the
# default profile dir (chrome/ as a whole directory).
firefox_dotfiles=(
	'user.js'
	'chrome'
)

# Personal scripts. Source lives under bin/<name>, symlinked to
# $HOME/.local/bin/<name>.
local_bin_dotfiles=(
	'tray-hide-new'
	'wow-sync'
	'wake'
	'kick'
	'kde-topbars'
	'tts'
	'claude-speak'
)

# systemd user units. Source lives under systemd/<name>, symlinked to
# $HOME/.config/systemd/user/<name> and enabled.
systemd_user_units=(
	'tray-hide-new.service'
)

# AUR packages, installed via yay (bootstrapped below if missing).
aur_packages=(
	'plasma6-applets-panel-colorizer'
	'bluebubbles-bin'
	'piper-tts-git'
)

# System-wide files that aren't owned by any package, so they get installed
# with `install` rather than symlinked (symlinking into /usr from $HOME is
# fragile — breaks if home isn't mounted yet, and /usr should only contain
# files the package manager or root explicitly placed there).
# Format: "source relative to this repo:destination path".
system_files=(
	'assets/archlinux-logo-white.svg:/usr/share/pixmaps/archlinux-logo-white.svg'
	# White BlueBubbles tray icon; the hook reapplies it on package updates
	'assets/bluebubbles-tray.png:/usr/share/pixmaps/bluebubbles-tray.png'
	'assets/bluebubbles-tray.hook:/etc/pacman.d/hooks/bluebubbles-tray.hook'
	# White 1Password tray icons, patched into its app.asar; hook reapplies
	'assets/1password-tray-grey.py:/usr/local/lib/1password-tray-grey.py'
	'assets/1password-tray-grey.hook:/etc/pacman.d/hooks/1password-tray-grey.hook'
)

# Base CLI tools - always want these on any machine
pacman_packages=(
	'git'
	'zsh'
	'tmux'
	'vim'
	'wget'
	'curl'
	'htop'
	'btop'
	'nmap'
	'unrar'
	'zip'
	'unzip'
	'tree'
	'jq'
	'fzf'
	'ripgrep'
	'fd'
	'bat'
	'eza'
	'zoxide'
	'rsync'
	'openssh'
	'whois'
	'tcpdump'
	'ngrep'
	'subversion'
	'nvm'
	'ttf-jetbrains-mono-nerd'
	'ttf-cascadia-mono-nerd'
	# Needed by bin/tray-hide-new
	'python-dbus'
	'python-gobject'
	# Claude voice (bin/claude-speak)
	'espeak-ng'
	# Needed by bin/kick
	'streamlink'
	'mpv'
	# Needed by the 1Password tray icon hook
	'python-pillow'
)

# GUI apps available in the official repos
pacman_gui_packages=(
	'kitty'
	'discord'
	'vlc'
	'steam'
	'docker'
	'docker-compose'
	'flatpak'
	'papirus-icon-theme'
	'proton-vpn-gtk-app'
)

# GUI apps installed system-wide from Flathub
flatpak_packages=(
	'com.orcaslicer.OrcaSlicer'
)

dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# Symlink dotfiles, backing up anything real that's already there
for dotfile in "${dotfiles[@]}"; do
	target="$HOME/$dotfile"
	mkdir -p "$(dirname "$target")"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/$dotfile" "$target"
done

for config_dotfile in "${config_dotfiles[@]}"; do
	target="$HOME/.config/$config_dotfile"
	mkdir -p "$(dirname "$target")"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/$config_dotfile" "$target"
done

for kde_dotfile in "${kde_dotfiles[@]}"; do
	target="$HOME/.config/$kde_dotfile"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/kde/$kde_dotfile" "$target"
done

for local_share_dotfile in "${local_share_dotfiles[@]}"; do
	target="$HOME/.local/share/$local_share_dotfile"
	mkdir -p "$(dirname "$target")"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/local-share/$local_share_dotfile" "$target"
done

for misc_dotfile in "${misc_dotfiles[@]}"; do
	target="$HOME/.config/$misc_dotfile"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/misc/$misc_dotfile" "$target"
done

for config_dir_dotfile in "${config_dir_dotfiles[@]}"; do
	target="$HOME/.config/$config_dir_dotfile"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/$config_dir_dotfile" "$target"
done

for plasmoid_dotfile in "${plasmoid_dotfiles[@]}"; do
	target="$HOME/.local/share/plasma/plasmoids/$plasmoid_dotfile"
	mkdir -p "$(dirname "$target")"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/plasmoids/$plasmoid_dotfile" "$target"
done

for kde_setting in "${kde_settings[@]}"; do
	IFS=: read -r file group key value <<<"$kde_setting"
	kwriteconfig6 --file "$file" --group "$group" --key "$key" "$value"
done

# Firefox profile customizations. The profile dir name is random per machine,
# so find the one this install actually uses (Default= under [Install...] in
# profiles.ini). Firefox must have been launched once to create it.
firefox_root="$HOME/.config/mozilla/firefox"
[ -f "$firefox_root/profiles.ini" ] || firefox_root="$HOME/.mozilla/firefox"
firefox_profile=$(awk -F= '/^\[Install/{i=1;next} /^\[/{i=0} i&&$1=="Default"{print $2;exit}' "$firefox_root/profiles.ini" 2>/dev/null || true)
if [ -n "$firefox_profile" ] && [ -d "$firefox_root/$firefox_profile" ]; then
	for firefox_dotfile in "${firefox_dotfiles[@]}"; do
		target="$firefox_root/$firefox_profile/$firefox_dotfile"
		if [ -L "$target" ]; then
			rm "$target"
		elif [ -e "$target" ]; then
			mv "$target" "$target.bak"
			echo "Backed up existing $target to $target.bak"
		fi
		ln -s "$dir/firefox/$firefox_dotfile" "$target"
	done
else
	echo "No Firefox profile found; launch Firefox once and re-run to link its customizations."
fi

for local_bin_dotfile in "${local_bin_dotfiles[@]}"; do
	target="$HOME/.local/bin/$local_bin_dotfile"
	mkdir -p "$(dirname "$target")"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/bin/$local_bin_dotfile" "$target"
done

for systemd_user_unit in "${systemd_user_units[@]}"; do
	target="$HOME/.config/systemd/user/$systemd_user_unit"
	mkdir -p "$(dirname "$target")"
	if [ -L "$target" ]; then
		rm "$target"
	elif [ -e "$target" ]; then
		mv "$target" "$target.bak"
		echo "Backed up existing $target to $target.bak"
	fi
	ln -s "$dir/systemd/$systemd_user_unit" "$target"
done

# Install base + GUI packages from official repos
sudo pacman -Syu --needed --noconfirm "${pacman_packages[@]}" "${pacman_gui_packages[@]}"

# Install Flatpak apps
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
sudo flatpak install -y --noninteractive flathub "${flatpak_packages[@]}"

# Let the current user run docker without sudo
sudo usermod -aG docker "$USER"

# Bootstrap yay if it isn't already installed, then install AUR packages
if ! command -v yay &>/dev/null; then
	sudo pacman -S --needed --noconfirm base-devel
	git clone https://aur.archlinux.org/yay-bin.git /tmp/yay-bin
	(cd /tmp/yay-bin && makepkg -si --noconfirm)
	rm -rf /tmp/yay-bin
fi
yay -S --needed --noconfirm "${aur_packages[@]}"

for system_file in "${system_files[@]}"; do
	src="${system_file%%:*}"
	dest="${system_file#*:}"
	sudo install -Dm644 "$dir/$src" "$dest"
done
[[ -f /opt/1Password/resources/app.asar ]] && sudo python3 /usr/local/lib/1password-tray-grey.py
[[ -d /usr/lib/bluebubbles ]] && sudo install -m644 /usr/share/pixmaps/bluebubbles-tray.png /usr/lib/bluebubbles/data/flutter_assets/assets/icon/icon.png

# Enable user units now that their dependencies are installed
systemctl --user daemon-reload
systemctl --user enable --now "${systemd_user_units[@]}"

# Claude voice: Piper model and hooks
piper="$HOME/.local/share/piper/en_US-amy-medium.onnx"
if [ ! -f "$piper" ]; then
	mkdir -p "$(dirname "$piper")"
	u=https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_US/amy/medium/en_US-amy-medium.onnx
	curl -fL -o "$piper" "$u" && curl -fL -o "$piper.json" "$u.json"
fi
s="$HOME/.claude/settings.json"
mkdir -p "$(dirname "$s")"
[ -f "$s" ] || echo '{}' >"$s"
jq '.hooks |= ((. // {}) | reduce ("Stop", "PreToolUse") as $e (.;
	.[$e] = (((.[$e] // []) | map(select(any(.hooks[]; .command | test("claude-speak|speak-reply")) | not)))
		+ [{hooks: [{type: "command", command: "~/.local/bin/claude-speak 2>/dev/null || true", timeout: 10}]}])))' \
	"$s" >"$s.tmp" && mv "$s.tmp" "$s"

"$dir/claude/install.sh"  # links claude/config, adds hooks
