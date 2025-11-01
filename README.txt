ProcessCreationEngine (pce.sh)

Overview
ProcessCreationEngine is a Bash-based utility designed for system administrators who need to create persistent or background processes for administrative or management purposes.

By allowing administrators to:
- Assign a custom process name (e.g., nginx, sshd)
- Log a PID for log auditing.
- Execute a custom Bash script under this PID.

This tool is particularly useful for:
- Running persistent tasks that are easily identifiable in ps, top, or htop.
- Running system processes during service transitions
- Logging operations under a PID for debugging or monitoring.

Features
- Add a process name using exec -a.
- Log a custom PID to syslog for monitoring.
- Launch a specified Bash script with a custom PID.
- Full ps and top visibility as the process.

Usage
1. Make the script executable: chmod +x pce.sh

2. Run the script: sudo ./pce.sh

3. You will be prompted to enter:
   - The name of the process (e.g., vim).
   - A PID (this is only for log entries.
   - The path to the Bash script you want to execute as the process.

Example:

./pce.sh
Enter process name (e.g., nginx): vim
Enter PID (not functional, for logs only): 123
Path to the Bash script to execute as this process: ./myservice.sh

Legal Disclaimer
----------------
This tool is provided for lawful administrative, educational, and research purposes only.  
The author(s) and distributor(s) are not responsible for any misuse of this software.  
Do not use this tool to impersonate critical system processes or mislead other users.  
Using this software to hide malicious intent may violate local, national, or international laws.  
Use responsibly. Use legally.

