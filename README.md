# nvidia-cloud-lab

- Headless NVIDIA driver and CUDA Toolkit 13.5 for two RTX 5090s on Debian 13.
- [bootstrap-cloud-lab](https://github.com/labonsky/bootstrap-cloud-lab) runs [nvidia-cloud-lab-setup.sh](nvidia-cloud-lab-setup.sh) after fan setup and before the kernel upgrade.
- Enables Debian contrib and verifies the NVIDIA keyring package.
- APT installs `nvidia-driver-cuda`, `nvidia-kernel-open-dkms` and `cuda-toolkit-13-5`.

- At boot, `lab-gpu-limits.service` enables persistence and requests **400 W per GPU** and **180–2400 MHz** graphics clocks on GPUs 0 and 1.
- The installer enables the service for the next boot. It does not apply the limits immediately.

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
systemctl is-enabled lab-gpu-limits.service
systemctl is-active lab-gpu-limits.service
sudo journalctl -b -u lab-gpu-limits.service --no-pager
nvidia-smi --query-gpu=index,name,persistence_mode,power.limit,power.default_limit,clocks.current.graphics --format=csv
/usr/local/cuda-13.5/bin/nvcc --version
```

- Expect enabled, active and two 400 W limits. Check the journal for both clock requests. Current MHz is a sample, not the configured range.
- If the service fails, one card may already have changed. Check both cards before starting GPU work.
- Bootstrap adds `/usr/local/cuda/bin` to new Fish sessions.

## Undo GPU limits

- Stop GPU work, disable the service and reboot when idle. Reboot clears the clock locks and restores each card’s own power default. Stopping the oneshot alone leaves the settings applied.
- Rerunning the installer enables the service again.

```fish
sudo systemctl disable lab-gpu-limits.service
```

## Recovery

- If Secure Boot blocks the module, enroll the DKMS key.
- Check `/var/log/apt/history.log` for added packages and previous versions.
- **New packages** — preview with `sudo apt-get -s remove` followed by their names. Review before dropping `-s`.
- **Driver upgrade** — plan a downgrade using the recorded versions.
- Remove `cuda-keyring` and `/etc/apt/sources.list.d/labonsky-contrib.list` only if added here and unused.
- Run `sudo apt update` after source changes.
