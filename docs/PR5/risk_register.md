**R1: Forgot password**
- Risk (CTC): Given that the page has no password reset, there is a concern that students who forget their password will be locked out.
- Category: Business
- P: 0.7
- Impact: 3
- Cost (days): 3
- Exposure: 2.1
- Response: Mitigate
- Trigger: A student reports being locked out, or the reset feature isn't working by its due date
- Owner: Diego Cardenas Pineda
- Status: Open

**R2: Login depends on registration**
- Risk (CTC): Given that login depends on account registration, there is a concern that login can't be fully tested on time.
- Category: Project
- P: 0.5
- Impact: 3
- Cost (days): 2
- Exposure: 1.0
- Response: Mitigate
- Trigger: Registration still isn't working (a new account can't be created)
- Owner: Dylan Fermo
- Status: Became an issue

**R3: Duplicate accounts**
- Risk (CTC): Given that duplicate accounts can be registered, there is a concern that students won't be able to log in to the right account.
- Category: Technical
- P: 1.0
- Impact: 2
- Cost (days): 1
- Exposure: 1.0
- Response: Mitigate
- Trigger: First login problem traced to duplicate accounts
- Owner: Jacob Black
- Status: Watching

**R4: Unverified ID**
- Risk (CTC): Given that a student's ID can't be verified, there is a concern that someone could register with another student's ID.
- Category: Business
- P: 1.0
- Impact: 2
- Cost (days): 1
- Exposure: 1.0
- Response: Mitigate
- Trigger: A student reports their ID is already taken
- Owner: Darrin Yun
- Status: Closed

---
**CUTOFF**

---

**R5: Shared computers**
- Risk (CTC): Given that students may use shared computers, there is a concern that the next person can access their account.
- Category: Business
- P: 0.4
- Impact: 3
- Cost (days): 2
- Exposure: 0.8
- Response: Mitigate
- Trigger: Session stays active after the browser closes
- Owner: Diego Cardenas Pineda
- Status: Open

**R6: Wrong-password feedback**
- Risk (CTC): Given that a wrong password gives no clear feedback, there is a concern that students won't know why they can't log in.
- Category: Technical
- P: 0.6
- Impact: 3
- Cost (days): 1
- Exposure: 0.6
- Response: Mitigate
- Trigger: A failed login shows no message in testing
- Owner: Dylan Fermo
- Status: Became an issue

**R7: Brute force**
- Risk (CTC): Given that repeated login attempts aren't detected, there is a concern that someone could brute force an account.
- Category: Technical
- P: 0.5
- Impact: 2
- Cost (days): 1
- Exposure: 0.5
- Response: Mitigate
- Trigger: Many failed attempts on one account
- Owner: Jacob Black
- Status: Open

**R8: Insecure ID storage**
- Risk (CTC): Given that students log in with their ID, there is a concern that a future update may store IDs insecurely.
- Category: Technical
- P: 0.1
- Impact: 1
- Cost (days): 1
- Exposure: 0.1
- Response: Accept
- Trigger: A change touches how IDs are stored
- Owner: Jacob Black
- Status: Open


AI disclosure: Claude helped with the formatting. 
