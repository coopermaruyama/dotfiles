if [ -d "/opt/homebrew" ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -d "~/.linuxbrew" ]; then
  eval "$(~/.linuxbrew/bin/brew shellenv)"
elif [ -d "/home/linuxbrew" ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# Install apps / packages
if [ -f "$HOME/.Brewfile" ]; then
  if ! brew bundle check --file="$HOME/.Brewfile" --no-upgrade &>/dev/null; then
    echo "$fg_bold[yellow]Some of your preset Homebrew apps are not installed.\nRun 'brew bundle --file=.Brewfile' to install.$reset_color"
    # brew bundle install --file="$HOME/.Brewfile"
  fi
fi