# Linux Fundamentals

## Task 0: It's me

### Objective
Create and execute a Bash script locally and remotely using SSH and SCP.

### Script: 0-its_me.sh

The script prints the effective username of the current user.

```bash
#!/bin/bash
whoami
```

### Commands used
- `chmod +x 0-its_me.sh` – Makes the script executable.
- `./0-its_me.sh` – Executes the script locally.
- `scp` – Transfers files between local and remote machines.
- `ssh` – Connects to the remote machine.
- `cat 0-flag.txt` – Displays the flag file.

### Result
The script was tested locally and remotely. The remote execution confirmed that the effective username was `student`.
