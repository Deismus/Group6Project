Group 7 - Darrin Yun
1. My Part: 2 to 3 sentences on what you built, with the Issue link
   I removed RedID as the identifier for a student throughout the code. I also added a way to contact admins by creating a contact widget to the login page. #196
3. My Code: links to your merged PRs:
   https://github.com/Deismus/Group6Project/pull/198
   https://github.com/Deismus/Group6Project/pull/197
   https://github.com/Deismus/Group6Project/pull/195
5. My Tests: links to your tests, each with the acceptance criterion it checks, and your before and after screenshots embedded.
   
The tests I had to run were UI and information related.
Acceptance Criterion 4: Users will have a means of contacting admin in the case of account theft or complication.

Test ID: DY-50 - Check if RedID has been replaced with Username where it is appropriate. (I added an acceptance criterion, because creating accounts with RedID was both unnecessary and a security risk).
Steps: Run the program, check that everywhere that asks for RedID is replaced with Username.
Expected Result: Registration and login use username instead of RedID.
Actual Result: Success
Status: Pass
Severity: N/A

Test ID: DY-51 - Check for a contact information panel with an email. 
Steps: Run the program, check that the front page provides contact information.
Expected Result: Login page has contact info.
Actual: Success
Status: Pass
Severity: N/A

Before DY-50: <img width="959" height="599" alt="darrin_yun_test_before1" src="https://github.com/user-attachments/assets/a376711e-8ccc-468c-bc94-dba695eb6c8b" />
Before DY-51: <img width="959" height="599" alt="darrin_yun_test_before2" src="https://github.com/user-attachments/assets/9e7b52ab-6436-4ca8-8454-c3554bd26133" />
After DY-50: <img width="947" height="599" alt="darrin_yun_test_after2" src="https://github.com/user-attachments/assets/2b71fa7f-de06-47b1-afa6-d49e46d9d2c3" />
After DY-51: <img width="953" height="599" alt="darrin_yun_test_after1" src="https://github.com/user-attachments/assets/b7be349d-cf8c-4088-8310-4c2755fee040" />

6. Full Suite: embed your full_suite.png. List any test still failing with a one-line reason.
   <img width="959" height="599" alt="darrin_yun_full_suite" src="https://github.com/user-attachments/assets/784446b5-e8a0-4cc2-8991-3b4faacbee9f" />

8. My Risk: the risk ID, whether the trigger fired, what you did, and its final status
   Risk #196. Risk #4 under PR5/risk_register.md. The risk will only trigger when a user alerts us that their RedId is in use. It is now impossible for that to be the case. It is now closed.
9. AI disclosure note, if a tool helped you build, test, or debug
  No AI.
