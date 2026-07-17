# Use a pinned base image with a sha256 digest
FROM 
python:3.10@sha256:7f781df555f5223c21a5b48cc11019df7fb84f67c33f2b604bcacb0629c42cce

# Install dependencies required by the verifier
RUN pip install pytest pytest-ctrf

WORKDIR /workspace
COPY access.log .
