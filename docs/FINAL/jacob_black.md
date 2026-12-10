docs/FINAL/
    - jacob_black.md  
    I built a feature that disables the log in functionality if the user makes 4 or more failed login attempts. This is to combat the risk of bad actors being able to brute force their way into another user's account. 

Merged PRs: 
- https://github.com/Deismus/Group6Project/pull/212
- https://github.com/Deismus/Group6Project/pull/213
- https://github.com/Deismus/Group6Project/pull/210

    
- Test ID: JB-06 | Acceptability Criterion #2
   - Jacob Black
      - Check if program disables ability to log in after 4 failed login attempts
      - Steps:
         - Run program
          - Input invalid username and/or password into their respective fields
          - Press Log In button
          - Repeat previous steps 3 or more times
     - Expected Result: After 4 failed attempts, Log In button is disabled and an error   message explaining that there have been too many failed attempts is displayed
      - Actual Result: Log In button is not disabled after 4 failed attempts and user can input invalid credentials seemingly indefinitely 
        
screenshots/

Before change:       
<img width="1281" height="863" alt="jacob_black_test_before" src="https://github.com/user-attachments/assets/08cdb0e6-2907-490f-b2df-f661d1795b2c" />
After Change:
<img width="1282" height="874" alt="jacob_black_after_test" src="https://github.com/user-attachments/assets/9584d6c9-794a-4e75-97df-d6d606a92a5b" />
Full Suite:
<img width="1268" height="883" alt="jacob_black_full_suite" src="https://github.com/user-attachments/assets/d817c656-a977-4f51-95d0-19351335e3bf" />

Risk: The risk I managed was #7. Its final status is closed as now there is a feature that makes its trigger impossible. The trigger was not fired, as this risk was managed preemptively

AI Usage: No AI was used
