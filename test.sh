#!/bin/bash
# tests/test.sh
pytest tests/test_outputs.py --ctrf /logs/verifier/ctrf.json

if [ $? -eq 0 ]; then
    echo -n "1.0" > /logs/verifier/reward.txt
else
    echo -n "0.0" > /logs/verifier/reward.txt
fi
