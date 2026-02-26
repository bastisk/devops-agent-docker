# !/bin/bash
cd agent-$AGENT_VERSION
./config.sh --unattended --agent "$AGENT_NAME" --url "$AGENT_ENDPOINT" --auth pat --token "$AGENT_PAT" --pool "$AGENT_POOL" --work "$AGENT_WORKFOLDER" --replace --acceptTeeEula
./run.sh