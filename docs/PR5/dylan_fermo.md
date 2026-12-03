Risk 1: Given that the login page accepts any wrong password without clear feedback, there is a concern that students won't know why they can't log in.
Category - Technical
Probability - 0.6
Impact - 3
Cost - 1 Day
Exposure - 0.6

Risk 2: Given that a student forgets their password, there is a concern that they will be locked out because the page has no way to reset it.
Category - Business
Probability - 0.7
Impact - 3
Cost - 3 Days
Exposure - 2.1


Part 4:
RMMM for Risk 2: Login depends on registration (owner: Dylan Fermo)
- Response: Mitigate
- Mitigation: Check the Register page this week and agree with the team on which register features must be finished before login testing starts. Test login with accounts we create by hand so it isn't blocked.
- Monitoring: Trigger is registration still not working (a new account can't be created).
- Management: If it happens, test login with hand-made test accounts and finish registration first. Tell the team in chat the same day.
- Status: Open
