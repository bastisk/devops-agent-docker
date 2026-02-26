#!/bin/bash
declare AGENT_VERSION="4.270.0"
chmod +x ./scripts/start.sh
docker build --build-arg AGENT_VERSION=$AGENT_VERSION -t bastisk/vsts-agent:$AGENT_VERSION .