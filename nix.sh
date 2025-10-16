sudo apt update
sudo apt install -y curl git
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
source ~/.bashrc
source ~/.zshrc