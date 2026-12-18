#!/bin/bash
# Starts the GPU agent and restarts it if it stops.
# Settings live OUTSIDE the repository in ~/.gpusched_agent (never pushed to GitHub):
#   SERVER=http://<server-ip>:5000
#   TOKEN=<token from the portal>
# Run:  bash start_agent.sh
if [ ! -f ~/.gpusched_agent ]; then
  echo "Missing ~/.gpusched_agent. Create it with SERVER=... and TOKEN=... (see README)"; exit 1
fi
source ~/.gpusched_agent
cd "$(dirname "$0")"
while true; do
  python3 -m e3_runtime.agent --server "$SERVER" --token "$TOKEN" --docker
  echo "[start_agent] agent stopped, restarting in 3 s (Ctrl+C to quit)"; sleep 3
done
