Diego Cardenas Pineda - Team 7
1. My Part

I added a "Forgot password?" link to the login page. Tapping it opens a dialog that tells the student to email the support address with their username, and a team member verifies their identity and sends a password reset. This is the mitigation for risk R1 (forgot password), built as a support-email process because the app has no email reset yet.

Issue: #214 https://github.com/Deismus/Group6Project/issues/214

2. My Code
#206

3. My Tests

Tests are in https://github.com/Deismus/Group6Project/blob/main/test/forgot_password_test.dart

The PR5 acceptance criteria cover login only, so I added one for my part, as Darrin did. Criterion 4: A student who forgot their password can find how to reset it from the login page.

The login page shows a "Forgot password?" link. Checks criterion 4.
Tapping the link opens the reset instructions. Checks criterion 4.

Before 

<img width="899" height="421" alt="diego_cardenaspineda_test_before" src="https://github.com/user-attachments/assets/36ff7d02-baec-4f61-8056-48c85270aa02" />

After 

<img width="583" height="76" alt="diego_cardenaspineda_test_after" src="https://github.com/user-attachments/assets/4e7c6bb9-84c4-4ca5-b7fb-98b92c9827e3" />

4. Full Suite
 <img width="1010" height="512" alt="diego_cardenaspineda_full_suite" src="https://github.com/user-attachments/assets/204c073b-6fd6-4088-8d8a-5b0b7dc4fdf8" />
  

5. My Risk

R1 (Forgot password): I used the PR5 Management plan instead: the login page now has a "Forgot password?" link that tells students to email the support address, and a team member verifies their identity and sends a manual reset. Status: Watching.

6. AI Disclosure

Claude helped debugging and code format, as well as grammar correction. 
