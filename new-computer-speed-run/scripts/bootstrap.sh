#!/bin/bash

# This script is intended to bootstrap the development environment setup using Ansible.

# Check if Ansible is installed
if ! command -v ansible &> /dev/null
then
    echo "Ansible could not be found. Please install Ansible before running this script."
    exit 1
fi

# Run the main playbook
ansible-playbook playbooks/main.yml -i inventory/hosts.ini

# Optionally, you can run OS-specific playbooks
# Uncomment the following lines to run them
# ansible-playbook playbooks/setup-mac.yml -i inventory/hosts.ini
# ansible-playbook playbooks/setup-linux.yml -i inventory/hosts.ini

echo "Bootstrap process completed."