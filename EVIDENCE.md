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
- Prerequisites and hook installation: [commands or README reference]
- Blocked commit attempt: [short transcript, base commit and working-tree state]
- Permitted commit after the fix: [short transcript and resulting hash]
- Hook limitations and independent CI checks: [your explanation]

The hook may use the same failure case as section 2 or another case. A blocked
commit attempt has no new commit hash; identify its base commit and changes.

## 4. Native and container batch runs

- Native normal/mixed runs: [commands and saved output/diagnostic paths]
Look at mixed-tests-results screenshot
- Container build/run commands and image tag: [README reference or commands]
- Input/output transfer: [how files enter and leave the container]
- Mixed-run interpretation: [summary, one error and later successful records]
Half of the test were successful and half failed. Test 1 passed as it used correct numbers
and operator. Test 2 failed due to division by 0
- Python version and Docker environment: [what you used]
Python 3.12.3
## 5. Container checks in CI during development

- Checked-out source commit and CI run: [hash, URL and saved file in evidence/]
- Test gate, image build and smoke-test outcomes: [steps and results]
- Smoke fixture and expected-output check: [paths and what is asserted]
- Failure handling: [why failed tests stop the build and wrong output fails CI]

## 6. Reproduction notes

- Checkout tested during development: [commit]
- Documented setup and commands tried: [README reference]
- Outcome and any limitations: [your results]

The final fresh checkout must test the declared release commit. Record its
outcome in `SUBMISSION.txt` after the documentation is committed, CI passes
and the final commit is tagged. Do not create another commit just to insert
that commit's own hash or CI-run URL into this file.
