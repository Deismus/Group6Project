# Dylan Fermo - Team 7

## 1. My Part
I built the login validation and error messages for the Study Buddy Finder login page, and fixed the username check on the Register page that blocked some accounts from being created. Login now shows a message for empty fields and for a wrong username or password, and a correct login goes to the Study Buddy Board. My PR also covered the credential check and the redirect to the board.
Issue: https://github.com/Deismus/Group6Project/issues/188 (also 
https://github.com/Deismus/Group6Project/issues/187 and
https://github.com/Deismus/Group6Project/issues/189)

## 2. My Code
- https://github.com/Deismus/Group6Project/pull/205

## 3. My Tests
Tests are in https://github.com/Deismus/Group6Project/blob/main/test/login_validation_test.dart
- Empty username shows an error. Checks acceptance criterion 3 (empty fields do not log in and show a message).
- Empty password shows an error. Checks acceptance criterion 3.
- A blank username is rejected on Register. Checks R2 (registration must work so login can be tested).
- A username with 4 digits is accepted on Register. Checks R2.

Before (3 failing, 1 passing, with the functions stubbed):
![Before](screenshots/dylan_fermo_test_before.png)

After (4 passing):
![After](screenshots/dylan_fermo_test_after.png)

## 4. Full Suite
![Full suite](screenshots/dylan_fermo_full_suite.png)
Still failing: `supabase_test.dart`. It was already failing before this sprint so it is not caused by this feature.

## 5. My Risk
**R2 (Login depends on registration):** The trigger fired. After the username change, registration rejected valid usernames and could not save a profile, because the check counted only digits and the database column still had its old name. I replaced the check with a length check (3-30 characters) and the column was renamed to username. Status: Became an issue.

**R6 (Wrong-password feedback):** The trigger fired. On main the Log in button did nothing and showed no message. I added messages for empty fields and for a wrong username or password. I also added a server-side check (check_login) because the login lookup was blocked by database read protection. Status: Became an issue.

## 6. AI disclosure note
Claude helped me with testing and debugging. I reviewed and fixed tests to pass the team's criterion.
