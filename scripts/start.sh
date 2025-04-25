# !/bin/bash

wget "https://vstsagentpackage.azureedge.net/agent/$AGENT_VERSION/vsts-agent-linux-x64-$AGENT_VERSION.tar.gz"
mkdir agent-$AGENT_VERSION
tar xzf vsts-agent-linux-x64-$AGENT_VERSION.tar.gz -C agent-$AGENT_VERSION
cd agent-$AGENT_VERSION
./config.sh --unattended --agent "$AGENT_NAME" --url "$AGENT_ENDPOINT" --auth pat --token "$AGENT_PAT" --pool "$AGENT_POOL" --work "$AGENT_WORKFOLDER" --replace --acceptTeeEula
./run.sh