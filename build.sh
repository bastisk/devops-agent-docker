#!/bin/bash
declare AGENT_VERSION="4.271.0"
chmod +x ./scripts/start.sh
docker build --build-arg AGENT_VERSION=$AGENT_VERSION -t vsts-agent-local:$AGENT_VERSION .
