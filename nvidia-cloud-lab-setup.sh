#!/usr/bin/env bash
# Debian 13 amd64. Bootstrap installs DKMS and matching headers before this step.
set -euo pipefail

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT

cuda_repo=https://developer.download.nvidia.com/compute/cuda/repos/debian13/x86_64
echo 'deb [signed-by=/usr/share/keyrings/debian-archive-keyring.gpg] https://deb.debian.org/debian trixie contrib' |
    sudo tee /etc/apt/sources.list.d/labonsky-contrib.list >/dev/null
curl -fsSL --proto '=https' --proto-redir '=https' --retry 3 --connect-timeout 15 \
    "$cuda_repo/cuda-keyring_1.1-1_all.deb" -o "$work/cuda-keyring.deb"
printf '%s  %s\n' d0d4ef986a44400f9db33c600ef33a985175e7cc63d805a10e1839c7a1e78f5f "$work/cuda-keyring.deb" |
    sha256sum --check -
# Keep a newer keyring if APT has already upgraded it.
sudo dpkg --refuse-downgrade --install "$work/cuda-keyring.deb"
sudo apt-get -o APT::Update::Error-Mode=any update
sudo apt-get install -y --no-remove nvidia-driver-cuda nvidia-kernel-open-dkms cuda-toolkit-13-5
/usr/local/cuda-13.5/bin/nvcc --version
