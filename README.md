# hardened-k8s-reference

This is a reference Kubernetes platform with security defaults builtin.

## Plan

| Layer | Implementation |
|---|---|
| Lab infrastructure | OpenTofu, Incus VMs (QEMU), Ubuntu 26.04 |
| OS hardening | Ansible (original roles) |

## Prerequisites

Incus:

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

OpenTofu:

Debian installation: <https://opentofu.org/docs/intro/install/deb/>

### Ansible

```bash
# if running on Debian:
sudo apt install python3-venv python3-pip

# in a virtual environment:
pip install -r requirements.txt
```

## Quick start
 
1. Create the lab environment:
 
    ```bash
    cd lab/incus && tofu init && tofu apply
    ```
 
2. Take a baseline snapshot of each VM:

    ```bash
    incus snapshot create controlplane-1 snapshot-20261212-001
    incus snapshot create worker-1 snapshot-20261212-001
    incus snapshot create worker-2 snapshot-20261212-001
    ```

3. Setup Ansible:
 
   ```bash
   cd ansible
   python3 -m venv .venv && source .venv/bin/activate
   pip install -r requirements.lock.txt
   ansible-galaxy collection install -r requirements.yml
   ```

4. Build everything (OS hardening):
 
   ```bash
   ansible-playbook playbooks/site.yml
   ```
