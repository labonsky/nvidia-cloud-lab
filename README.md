# nvidia-cloud-lab

Headless NVIDIA driver and CUDA Toolkit 13.5 for the two RTX 5090s on the Debian 13 lab host.

## Install

[Bootstrap](https://github.com/labonsky/labonsky-bootstrap) runs [nvidia-cloud-lab-setup.sh](nvidia-cloud-lab-setup.sh) after fan setup installs DKMS and kernel headers, before the Backports kernel upgrade.

The script enables Debian contrib, verifies the NVIDIA keyring package and asks APT for `nvidia-driver-cuda`, `nvidia-kernel-open-dkms` and `cuda-toolkit-13-5`. A rerun can upgrade the driver. Stop GPU work first.

To rerun from this checkout as your regular sudo user, with curl, CA certificates, DKMS, build tools and headers for the running kernel installed, run

```fish
bash nvidia-cloud-lab-setup.sh
```

## Verify

Reboot manually after the full install succeeds. Check for both RTX 5090s and CUDA 13.5.

```fish
nvidia-smi -L
/usr/local/cuda-13.5/bin/nvcc --version
```

Bootstrap adds `/usr/local/cuda/bin` to Fish in new sessions. If Secure Boot blocks the module, enroll the DKMS key.

## Recovery

- Check `/var/log/apt/history.log` for newly installed packages. Preview their removal with `sudo apt-get -s remove` followed by those names. Review the plan before repeating without `-s`.
- For a driver upgrade, use the previous versions recorded in the APT history to plan a downgrade.
- Remove `cuda-keyring` and `/etc/apt/sources.list.d/labonsky-contrib.list` only if added by this setup and unused. Run `sudo apt update` after source changes.
