Parse the `access.log` file in the current directory and output a JSON 
file named `report.json`.

Success Criteria:
1. The `report.json` file must contain a `total_requests` key with an 
integer value representing the total number of log entries.
2. The `report.json` file must contain a `unique_ips` key with an integer 
value representing the count of unique IP addresses found in the log.
