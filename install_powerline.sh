# Fail on any command.
set -eux pipefail

# 1. Install Powerline Status (Requires Python and pip)
# Use pacman to install the system-wide python-pip package.
echo "Installing python-pip via pacman..."
sudo pacman -S python-pip

# Install powerline-status for the current user's environment.
# Note: Installing to --user is generally acceptable for personal tools like this
# but for project dependencies, use a virtual environment.
echo "Installing powerline-status using pip into user home directory..."
pip install --user powerline-status --break-system-packages

# 2. Configure VIM
# Assuming 'configs/.vimrc' exists relative to where this script is run.
echo "Copying .vimrc..."
cp configs/.vimrc ~/.vimrc

# 3. Install Powerline Fonts
# Use pacman to install the recommended powerline fonts.
echo "Installing powerline fonts via pacman..."
sudo pacman -S powerline-fonts

# 4. Install Patched Fonts (User-specific)
# Assuming 'fonts/' directory exists relative to where this script is run.
echo "Installing patched fonts into ~/.local/share/fonts/..."
# Standard location for user fonts on Linux is ~/.local/share/fonts
mkdir -p ~/.local/share/fonts
cp -a fonts/. ~/.local/share/fonts/

# Update the font cache.
echo "Updating font cache..."
fc-cache -vf ~/.local/share/fonts/