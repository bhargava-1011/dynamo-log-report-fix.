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
