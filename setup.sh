#!/bin/bash
# Installs Ansible and git, and puts the example playbooks in the home folder of each VM's user.
set -euo pipefail

# The packages as Ubuntu had them at this moment, so that the recipe always gives the same.
snapshot=20261215T000000Z

export DEBIAN_FRONTEND=noninteractive
systemctl stop apt-daily.timer apt-daily-upgrade.timer apt-daily.service apt-daily-upgrade.service
apt-get update --snapshot "$snapshot"
apt-get install --snapshot "$snapshot" -y --no-install-recommends ansible-core git openssh-client

# A VM makes its user on its first start, with a copy of this folder.
install -d -m 755 /etc/skel/playbooks
install -m 644 playbooks/* /etc/skel/playbooks/

# Each one starts, and the playbooks can be read.
ansible-playbook --version
git --version
(cd /etc/skel/playbooks && ansible-playbook --syntax-check ping.yml web.yml)
rm -rf /root/.ansible

# Lists of packages are out of date soon, and a VM gets its own.
apt-get clean
rm -rf /var/lib/apt/lists/*
