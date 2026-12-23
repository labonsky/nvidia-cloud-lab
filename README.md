# nvidia-cloud-lab

- Headless NVIDIA driver and CUDA Toolkit 13.5 for two RTX 5090s on Debian 13.
- [bootstrap-cloud-lab](https://github.com/labonsky/bootstrap-cloud-lab) runs [nvidia-cloud-lab-setup.sh](nvidia-cloud-lab-setup.sh) after fan setup and before the kernel upgrade.
- Enables Debian contrib and verifies the NVIDIA keyring package.
- APT installs `nvidia-driver-cuda`, `nvidia-kernel-open-dkms` and `cuda-toolkit-13-5`.

## Standalone install

- Requires curl, CA certificates, DKMS, build tools and running kernel headers.
- Stop GPU work first. A rerun can upgrade the driver.
- Run from this checkout as your sudo user.

```fish
bash nvidia-cloud-lab-setup.sh
```

## Verify

- Reboot manually after the full install succeeds.
- Expect two RTX 5090s and CUDA 13.5.

```fish
nvidia-smi -L
/usr/local/cuda-13.5/bin/nvcc --version
```

- Bootstrap adds `/usr/local/cuda/bin` to new Fish sessions.

## Recovery

- If Secure Boot blocks the module, enroll the DKMS key.
- Check `/var/log/apt/history.log` for added packages and previous versions.
- **New packages** — preview with `sudo apt-get -s remove` followed by their names. Review before dropping `-s`.
- **Driver upgrade** — plan a downgrade using the recorded versions.
- Remove `cuda-keyring` and `/etc/apt/sources.list.d/labonsky-contrib.list` only if added here and unused.
- Run `sudo apt update` after source changes.
