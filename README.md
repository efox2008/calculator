# Calculator corsework project

Project discription:
The calculator should keep all exisiting funcanality of the orginal vertion by maintaining the ability to do simple
arthmatic operations as well being able to process a small file of calculations.
I acknowlege some of the materials used in the project have been reused. Claude was used to explain CI, hooks and docker. 

The project includes:
batch prosesing and clulcations of CSV files
Error handling for invalid calculations and inputs
Automated testing using pytest
Pre-commit hook to check code before commiting
Docker containerisation
Smoke testing to verify container output

Software reqirements:
Python 3.12
pytest
Docker or podman
Git
GitHub

Instalation:
git clone https://github.com/efox2008/calculator
cd calculator 
python -m pip install -r
requirments-dev.txt

python calculator.py is used to run the calculator
./scripts/check.sh is used to run the test scripts

Batch procesing:
python batch_runner.py data/normal.csv
normal-results.csv

docker build -t calculator-batch:ci - builds the docker image
./scripts/smoke.sh - runs the smoke tests

hook setup:
git config core.hooksPath hooks
chmod +x hooks/pre-commit
