# New Computer Speed-Run

This project automates the setup of a development environment on a fresh machine using Ansible. It is designed to streamline the process of configuring a new computer for development purposes.

## Prerequisites

1. **Ansible**: Ensure that Ansible is installed on your machine. You can install it using package managers like `apt`, `brew`, or `pip`.

2. **Access to Target Machines**: Make sure you have SSH access to the target machines you want to configure.

## Project Structure

The project is organized as follows:

```
new-computer-speed-run
├── ansible.cfg          # Ansible configuration file
├── inventory            # Inventory of target machines
│   ├── hosts.ini       # Hosts file
│   └── group_vars      # Group variables
│       └── all.yml     # Variables applicable to all hosts
├── playbooks            # Ansible playbooks
│   ├── main.yml        # Main playbook
│   ├── setup-mac.yml   # Playbook for macOS setup
│   └── setup-linux.yml  # Playbook for Linux setup
├── roles                # Roles for organizing tasks
│   ├── common           # Common tasks and configurations
│   │   ├── tasks
│   │   │   └── main.yml
│   │   ├── handlers
│   │   │   └── main.yml
│   │   └── vars
│   │       └── main.yml
│   ├── dotfiles         # Dotfiles configuration
│   │   ├── tasks
│   │   │   └── main.yml
│   │   └── files
│   │       ├── .bashrc
│   │       └── .gitconfig
│   ├── software         # Software installation tasks
│   │   ├── tasks
│   │   │   └── main.yml
│   │   └── vars
│   │       └── main.yml
│   └── vscode           # Visual Studio Code configuration
│       ├── tasks
│       │   └── main.yml
│       └── files
│           └── settings.json
├── scripts              # Scripts for additional setup
│   └── bootstrap.sh
└── README.md            # Project documentation
```

## Usage

1. **Configure Inventory**: Edit the `inventory/hosts.ini` file to specify your target machines.

2. **Run Playbooks**: Use the following command to run the main playbook:

   ```
   ansible-playbook -i inventory/hosts.ini playbooks/main.yml
   ```

   You can also run the OS-specific playbooks:

   ```
   ansible-playbook -i inventory/hosts.ini playbooks/setup-mac.yml
   ```

   or

   ```
   ansible-playbook -i inventory/hosts.ini playbooks/setup-linux.yml
   ```

3. **Bootstrap Script**: Optionally, you can run the bootstrap script to execute the playbooks:

   ```
   ./scripts/bootstrap.sh
   ```

## Contribution

Feel free to contribute to this project by adding new roles, tasks, or improving the documentation.