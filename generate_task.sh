#!/bin/bash

# Create necessary directories
mkdir -p environment tests

# 1. Create task.toml
cat << 'EOF' > task.toml
artifacts = ["report.json"]

[task]
name = "dynamo/log-report"
description = "Parse an access.log file into a structured JSON report."

[verifier]
timeout_sec = 60

[metadata]
category = "software_engineering"
subcategory = "data_processing"
task_objective = "Parse a log file."
artifact_type = "file"
expert_time_estimate_hours = 0.5
model_tested = "claude-3-sonnet"
agent_tested = "base"
difficulty_explanation = "Basic string parsing."
solution_explanation = "Use string splitting to parse the log lines and 
aggregate the data."
verification_explanation = "Check parsed JSON values against the expected 
output."

[environment]
allow_internet = false
mcp_servers = []
EOF

# 2. Create environment/Dockerfile
cat << 'EOF' > environment/Dockerfile
# Use a pinned base image with a sha256 digest
FROM 
python:3.10@sha256:7f781df555f5223c21a5b48cc11019df7fb84f67c33f2b604bcacb0629c42cce

# Install dependencies required by the verifier
RUN pip install pytest pytest-ctrf

WORKDIR /workspace
COPY access.log .
EOF

# 3. Create instruction.md
cat << 'EOF' > instruction.md
Parse the `access.log` file in the current directory and output a JSON 
file named `report.json`.

Success Criteria:
1. The `report.json` file must contain a `total_requests` key with an 
integer value representing the total number of log entries.
2. The `report.json` file must contain a `unique_ips` key with an integer 
value representing the count of unique IP addresses found in the log.
EOF

# 4. Create tests/test.sh
cat << 'EOF' > tests/test.sh
#!/bin/bash
# tests/test.sh
pytest tests/test_outputs.py --ctrf /logs/verifier/ctrf.json

if [ $? -eq 0 ]; then
    echo -n "1.0" > /logs/verifier/reward.txt
else
    echo -n "0.0" > /logs/verifier/reward.txt
fi
EOF

# Make the test script executable
chmod +x tests/test.sh

# 5. Create tests/test_outputs.py
cat << 'EOF' > tests/test_outputs.py
import json
import pytest

def test_total_requests():
    """Criterion 1: The report must contain a 'total_requests' integer 
field."""
    with open("report.json") as f:
        data = json.load(f)
    assert "total_requests" in data
    assert type(data["total_requests"]) == int
    assert data["total_requests"] > 0

def test_unique_ips():
    """Criterion 2: The report must contain a 'unique_ips' integer 
field."""
    with open("report.json") as f:
        data = json.load(f)
    assert "unique_ips" in data
    assert type(data["unique_ips"]) == int
    assert data["unique_ips"] > 0
EOF

echo "Success! All files and folders have been generated."
#!/bin/bash

# Create necessary directories
mkdir -p environment tests

# 1. Create task.toml
cat << 'EOF' > task.toml
artifacts = ["report.json"]

[task]
name = "dynamo/log-report"
description = "Parse an access.log file into a structured JSON report."

[verifier]
timeout_sec = 60

[metadata]
category = "software_engineering"
subcategory = "data_processing"
task_objective = "Parse a log file."
artifact_type = "file"
expert_time_estimate_hours = 0.5
model_tested = "claude-3-sonnet"
agent_tested = "base"
difficulty_explanation = "Basic string parsing."
solution_explanation = "Use string splitting to parse the log lines and 
aggregate the data."
verification_explanation = "Check parsed JSON values against the expected 
output."

[environment]
allow_internet = false
mcp_servers = []
EOF

# 2. Create environment/Dockerfile
cat << 'EOF' > environment/Dockerfile
# Use a pinned base image with a sha256 digest
FROM 
python:3.10@sha256:7f781df555f5223c21a5b48cc11019df7fb84f67c33f2b604bcacb0629c42cce

# Install dependencies required by the verifier
RUN pip install pytest pytest-ctrf

WORKDIR /workspace
COPY access.log .
EOF

# 3. Create instruction.md
cat << 'EOF' > instruction.md
Parse the `access.log` file in the current directory and output a JSON 
file named `report.json`.

Success Criteria:
1. The `report.json` file must contain a `total_requests` key with an 
integer value representing the total number of log entries.
2. The `report.json` file must contain a `unique_ips` key with an integer 
value representing the count of unique IP addresses found in the log.
EOF

# 4. Create tests/test.sh
cat << 'EOF' > tests/test.sh
#!/bin/bash
# tests/test.sh
pytest tests/test_outputs.py --ctrf /logs/verifier/ctrf.json

if [ $? -eq 0 ]; then
    echo -n "1.0" > /logs/verifier/reward.txt
else
    echo -n "0.0" > /logs/verifier/reward.txt
fi
EOF

# Make the test script executable
chmod +x tests/test.sh

# 5. Create tests/test_outputs.py
cat << 'EOF' > tests/test_outputs.py
import json
import pytest

def test_total_requests():
    """Criterion 1: The report must contain a 'total_requests' integer 
field."""
    with open("report.json") as f:
        data = json.load(f)
    assert "total_requests" in data
    assert type(data["total_requests"]) == int
    assert data["total_requests"] > 0

def test_unique_ips():
    """Criterion 2: The report must contain a 'unique_ips' integer 
field."""
    with open("report.json") as f:
        data = json.load(f)
    assert "unique_ips" in data
    assert type(data["unique_ips"]) == int
    assert data["unique_ips"] > 0
EOF

echo "Success! All files and folders have been generated."
#!/bin/bash

# Create necessary directories
mkdir -p environment tests

# 1. Create task.toml
cat << 'EOF' > task.toml
artifacts = ["report.json"]

[task]
name = "dynamo/log-report"
description = "Parse an access.log file into a structured JSON report."

[verifier]
timeout_sec = 60

[metadata]
category = "software_engineering"
subcategory = "data_processing"
task_objective = "Parse a log file."
artifact_type = "file"
expert_time_estimate_hours = 0.5
model_tested = "claude-3-sonnet"
agent_tested = "base"
difficulty_explanation = "Basic string parsing."
solution_explanation = "Use string splitting to parse the log lines and 
aggregate the data."
verification_explanation = "Check parsed JSON values against the expected 
output."

[environment]
allow_internet = false
mcp_servers = []
EOF

# 2. Create environment/Dockerfile
cat << 'EOF' > environment/Dockerfile
# Use a pinned base image with a sha256 digest
FROM 
python:3.10@sha256:7f781df555f5223c21a5b48cc11019df7fb84f67c33f2b604bcacb0629c42cce

# Install dependencies required by the verifier
RUN pip install pytest pytest-ctrf

WORKDIR /workspace
COPY access.log .
EOF

# 3. Create instruction.md
cat << 'EOF' > instruction.md
Parse the `access.log` file in the current directory and output a JSON 
file named `report.json`.

Success Criteria:
1. The `report.json` file must contain a `total_requests` key with an 
integer value representing the total number of log entries.
2. The `report.json` file must contain a `unique_ips` key with an integer 
value representing the count of unique IP addresses found in the log.
EOF

# 4. Create tests/test.sh
cat << 'EOF' > tests/test.sh
#!/bin/bash
# tests/test.sh
pytest tests/test_outputs.py --ctrf /logs/verifier/ctrf.json

if [ $? -eq 0 ]; then
    echo -n "1.0" > /logs/verifier/reward.txt
else
    echo -n "0.0" > /logs/verifier/reward.txt
fi
EOF

# Make the test script executable
chmod +x tests/test.sh

# 5. Create tests/test_outputs.py
cat << 'EOF' > tests/test_outputs.py
import json
import pytest

def test_total_requests():
    """Criterion 1: The report must contain a 'total_requests' integer 
field."""
    with open("report.json") as f:
        data = json.load(f)
    assert "total_requests" in data
    assert type(data["total_requests"]) == int
    assert data["total_requests"] > 0

def test_unique_ips():
    """Criterion 2: The report must contain a 'unique_ips' integer 
field."""
    with open("report.json") as f:
        data = json.load(f)
    assert "unique_ips" in data
    assert type(data["unique_ips"]) == int
    assert data["unique_ips"] > 0
EOF

echo "Success! All files and folders have been generated."

