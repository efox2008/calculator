# Coursework evidence

Use these headings to organise your own results and explanations. Replace
bracketed prompts and remove unused prompts. Supplied headings are permitted
reuse; the evidence and explanation must be your own. Refer to short saved
logs rather than pasting entire CI logs.

Staff will not open your private GitHub repository. Save PR pages and CI
runs as PDFs or screenshots, with short log excerpts, in `evidence/` and
give their paths below alongside the URLs.

Complete and commit this file with your other documentation before the final
release checks. Record the final release hash, CI run and fresh-checkout outcome
in the separately submitted `SUBMISSION.txt`, outside the repository, and
submit the final CI run as a separate PDF or screenshot.

## 1. Starting point and Git review

- Starting commit: b4eedd2d50f07538dcd8bd884241001a2e18a212
- Reused lab files, tests and examples: [identify and acknowledge]

/home/foxel1/h-drive/calculator/test_calculator.py
/home/foxel1/h-drive/calculator/calculator.py
/home/foxel1/h-drive/calculator/gitignore

- Feature branch and PR: [name, URL and saved PR file in evidence/]
Branch name : calculator-corsework
URL : https://github.com/efox2008/calculator/commit/eb4ce0e445cf39a25df7270d76d750486fd0b185
PR save as pullrequest.png
- Self-review: [what you checked in the diff and the outcome]
Read the full diff and checked that the error handling matched the brief before merging
Also checked the correct files where commited.

## 2. Test failure, diagnosis and fix

Plan this before fixing the chosen missing requirement or defect. An initially
missing feature is acceptable; retain the test in the final suite.

- Requirement and retained test: [R number, test file/function]
- Expected result and actual failure: [your explanation]
- Before/fix commits: [hashes]
- Failing/passing local runs: [commands, outcomes and saved log paths]
cat evidence/local-before.txt
Test completed 100% and all tests passed exspet test_batch)calculator.py
passingtests.png - shows passing tests
- Failing/passing CI runs: [URLs, matching commit hashes and saved files in evidence/]
eb133e54afe86441b3a7faabc40c095906afe8d8
- CI diagnosis: [event, runner, job, failed step and useful log message]
- Cause and implementation fix: [explain what changed and why]
Wrote code in process_calculation to handle errors.

## 3. Repeatable checks and local hook

- Common check script: [path and invocation used locally and in CI]
scripts/check.sh runs from the repository root with ./scripts/check.sh.
It exits with 0 when all tests pass. The same command is used locally and in CI
- Prerequisites and hook installation: [commands or README reference]
mkdir -p hooks
nano hooks/pre-commit
chmod +x hooks/pre-commit
Add bash and reference to scripts/check.sh to hook
git ls-files -s hooks/pre-commit
./hooks/pre-commit (run the hook)
git commit
- Blocked commit attempt: [short transcript, base commit and working-tree state]
look at failinghook.png
- Permitted commit after the fix: [short transcript and resulting hash]
it commit
=================================== test session starts ===================================
platform linux -- Python 3.12.3, pytest-9.1.1, pluggy-1.6.0
rootdir: /home/foxel1/h-drive/calculator
collected 9 items                                                                         

test_batch_calculator.py ...                                                        [ 33%]
test_calculator.py ......                                                           [100%]

==================================== 9 passed in 0.14s ====================================
On branch calculator-corsework
Your branch is ahead of 'origin/calculator-corsework' by 1 commit.
  (use "git push" to publish your local commits)

hash - 56697c2

- Hook limitations and independent CI checks: [your explanation]
Hooks do not automatically use a clean environment for testing as well as it being
possible to bypass them locally. CI checks use a clean environment and can not
be bypassed.
The hook may use the same failure case as section 2 or another case. A blocked
commit attempt has no new commit hash; identify its base commit and changes.

## 4. Native and container batch runs

- Native normal/mixed runs: [commands and saved output/diagnostic paths]
Look at mixed-tests-results screenshot
- Container build/run commands and image tag: [README reference or commands]

docker build -t calculator-batch:1 .
docker run --rm -v "$(pwd)":/app calculator-batch:1 data/normal.csv results.csv
docker run --rm -v "$(pwd)":/app calculator-batch:1 data/mixed.csv mixed-results.csv

- Input/output transfer: [how files enter and leave the container]
smoke/ mounted read only at /smoke and smoke-out mounted at /out
- Mixed-run interpretation: [summary, one error and later successful records]
Half of the test were successful and half failed. Test 1 passed as it used correct numbers
and operator. Test 2 failed due to division by 0
- Python version and Docker environment: [what you used]
Python 3.12.3
Podman version 4.9.3
## 5. Container checks in CI during development

- Checked-out source commit and CI run: [hash, URL and saved file in evidence/]
hash - 9b2277f2a43c6c4e10eb016c0bbc9c4a2b926f26
url -https://github.com/efox2008/calculator/actions/runs/50290607196/job/155119532834
file - smoketestpass.png
- Test gate, image build and smoke-test outcomes: [steps and results]
building the image - docker build -t calculator-batch:1.0 . 
smoke test outcome - ./scripts/smoke.sh
Emulate Docker CLI using podman. Create /etc/containers/nodocker to quiet msg.
Processed 4 records: 4 succeeded, 0 failed.

- Smoke fixture and expected-output check: [paths and what is asserted]
All tests results to match the expected output.
- Failure handling: [why failed tests stop the build and wrong output fails CI]
A failed test results in the workflow file stopping preventing the build from happening

## 6. Reproduction notes

- Checkout tested during development: [commit]
- Documented setup and commands tried: [README reference]
Look at README.md and look for installation and you will find how to install it
- Outcome and any limitations: [your results]
It was succesful due to the calculator being able to do the functions reqired in the breif. However the 
calculator lacks the ability to do more complex calculations.

The final fresh checkout must test the declared release commit. Record its
outcome in `SUBMISSION.txt` after the documentation is committed, CI passes
and the final commit is tagged. Do not create another commit just to insert
that commit's own hash or CI-run URL into this file.
