# hardened-k8s-reference

This is a reference Kubernetes platform with security defaults builtin.

## Plan

| Layer | Implementation |
|---|---|
| Bootstrap hosts | OpenTofu, incus |

## Prerequisites

`incus`:

```bash
incus admin init
sudo usermod -aG incus-admin "$USER"

newgrp incus-admin

incus info

# disable incus firewall, use the host firewall
incus network set incusbr0 ipv6.firewall=false
incus network set incusbr0 ipv4.firewall=false
# allow traffic to and from the bridge
sudo ufw allow in on incusbr0
sudo ufw route allow in on incusbr0
sudo ufw route allow out on incusbr0
# allow traffic to and from any additional networks
sudo ufw allow in on kubeadm
sudo ufw route allow in on kubeadm
sudo ufw route allow out on kubeadm
```

## OpenTofu

OpenTofu: <https://opentofu.org/docs/intro/install/deb/>

Snapshot:

```bash
incus snapshot create controlplane-1 snapshot-20261212-001
incus snapshot create worker-1 snapshot-20261212-001
incus snapshot create worker-2 snapshot-20261212-001
incus info <vm name>
```
