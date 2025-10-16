sudo mv /etc/bash.bashrc.backup-before-nix /etc/bash.bashrc.backup-before-nix.old
sudo cp /etc/bash.bashrc /etc/bash.bashrc.backup-before-nix
sudo mv /etc/zsh/zshrc.backup-before-nix /etc/zsh/zshrc.backup-before-nix.old
sudo cp /etc/zsh/zshrc /etc/zsh/zshrc.backup-before-nix
sudo rm /etc/zshrc.backup-before-nix
sudo rm /etc/bashrc.backup-before-nix
sudo rm /etc/bash.bashrc.backup-before-nix
sudo rm /etc/profile.d/nix.sh.backup-before-nix
sudo rm /etc/zsh/zshrc.backup-before-nix
sudo rm /etc/systemd/system/nix-daemon.socket
sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon
sudo grep -q '^experimental-features *= *.*flakes' /etc/nix/nix.conf || echo 'experimental-features = nix-command flakes' | sudo tee -a /etc/nix/nix.conf
