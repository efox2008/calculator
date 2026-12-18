SCCM4910 Week 10 - code files

Task1/
  deployment.yml            Deployment workflow for Task 1.
  watch_deployment.py       Local Linux deployment watcher.

Task2/
  monitor_events.sh         Optional container event helper.
  monitor_container.sh      Optional container inspection helper.

Task3/
  deployment.yml            Optional Linux/Windows matrix workflow.
  watch_deployment_windows.py Local Windows deployment watcher.

The two deployment.yml files are the versions printed in the supplied lab sheet.
Task 3 replaces the Task 1 deployment.yml; do not put both in the same directory.
Each Task folder also contains its own README.txt.

Both Watcher scripts come from the existing Week 10 task-files package. They were
reconstructed for the exercise; they are not verified copies of another original
Watcher. They use Python's standard library and require Python 3.10 or later.
Keep Watchers, logs, downloaded files and launchers out of the Git repository's
commits, as the lab sheet explains.

In this version of the lab, Task 2 uses Podman commands and the optional shell
helpers above; it does not include Python monitoring scripts.

The lab expects calculator.py, tests, Dockerfile, ci.yml and release.yml to be
present from Week 9. Their source code is not printed in this lab sheet and
therefore they are not included in this pack.
