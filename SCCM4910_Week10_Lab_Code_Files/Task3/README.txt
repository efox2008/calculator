TASK 3 - OPTIONAL LINUX AND WINDOWS DEPLOYMENT
Replace only .github/workflows/deployment.yml with the Task3 version.
Both matrix jobs must succeed before the Linux/amd64 image is published once.
Use Task1 Watcher on Linux. On a tutor-approved x86-64 Windows PC, install Python,
Git and Podman and ensure podman info succeeds. If no machine exists, initialise
and start one (podman machine init; podman machine start). Do not initialise twice.
Clone/open your own Calculator repository on Windows. Copy watch_deployment_windows.py
into its root. In PowerShell, in that folder:
  python watch_deployment_windows.py --destination "$HOME\Desktop" --interval 30
If Desktop is redirected, use its actual path instead. In a second PowerShell:
  & "$HOME\Desktop\run_calculator.cmd"
Do not stage or push either Watcher. No monitoring is required in Task 3.
The Windows script shares the same Python code as Task1; it selects a .cmd launcher
on Windows. It requires a working Linux/amd64 Podman Machine; no native Windows EXE.
Windows runner build and physical Windows deployment are different checks.
