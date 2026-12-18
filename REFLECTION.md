A design choice I made is that one checkscript shared by the hook and CI. This is to 
provide consistecy locally compared to the pre-commit hook and GitHub actions so the same
tests run everywhere.

My smoke test allows for a small batch of tests to run and allows the code to be tested to
check the basic funcanlity of the calculator when changes are made due toit being
competed during CI. It is also possible to run the tests locally as well.

Test_batch_calculator.py tested the error messages appeared correctly when there was
incorrect user inputs. Without the error messages this would cause the program to crash.
These tests can be run locally and in CI as well.

Mixed and normal csv files where also used to test the functionality of the calculator.
The mixed file tested the responce to both correct and incrorect inputs by the user.
Howerver due to it being a small file this prevented the tests from being able to 
conclude absolute results from it. The normal results file just tested the responce
to valid inputs from the user so therefore focused on testing the arithmatic of the
calculator. 

I had many faliers due to typos which I found during CI, for exsample I had acidently
put an X on the end of pytest in reqirements-dev.txt causing the workflow to fail at 
installing the test tools. When I exspanded that section it said there was no matching 
distribution found for pytestX. This error was found due to it appreaing during the commit
with the message Build container image and make smoke checks for CI. As it also refrenced
the file reqirments-dev.txt I decided to open that file in nano and that is where I found
the typo. I then fixed the typo and added it to the next commit. This succesfully solve
that error.

There was a diffence between my computer and CI due to using podmad locally whereas
docker used in the container. There was also a diffence in python versions as python 3.12 
was used locally whereas python 3.13 was used in CI.

My next improvent to the calculator would be
to add more scientific function and constants like square root and PI. This will allow 
the calculator to be able to complete a more varied amount of tasks allowing it to be
useful to a wider range of users. 
