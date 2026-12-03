Darrin Yun, Diego Cardenas, Jacob Black, Dylan Fermo

The feature will allow students to log in to their accounts. As a student, I want to be able to login, so that I can access my account.

Acceptance Criteria:
1) Submitting a registered student ID and password on the login page sends the user to the studdy buddy board.
2) Submitting an invalid student ID or password keeps the user on the login page, and shows an error message.
3) Submitting the form without filling in a required field doesn't login the user, and shows a message telling them to fill in those fields.

In scope: login page (ID and password fields, button), checking credentials, going to the Study Buddy Board, error messages for wrong or empty input.
Out of scope: password reset, "stay logged in", account lockout after failed attempts, duplicate-account prevention in registration. Anything not listed here is a change request.

Top Risks:
1. **Forgot password (exposure 2.1).** Ranks highest because students are very likely to forget passwords (0.7) and the fix takes the most work (3 days).
2. **Login depends on registration (exposure 1.0).** If registration is late, we can't fully test login. It affects the whole build schedule.
3. **Duplicate accounts (exposure 1.0).** Probability is 1 because the app allows it today, and it can send students to the wrong account.

Change Control:
Every change request is written down as a GitHub Issue with all of its details. We judge its complexity by how many other parts of the program it would affect, and use that to price it in days. The team then votes on whether to implement it. If we accept, we update risk_register.md with any new or changed risks, and each member is assigned a part of the work and a risk they own. Before building we run a baseline test, and after the change we run regression tests.

Build Plan:

