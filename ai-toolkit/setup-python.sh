#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -m venv .venvs/scrapling
.venvs/scrapling/bin/python -m pip install 'scrapling[ai]'
.venvs/scrapling/bin/python -c 'from scrapling.parser import Selector; assert Selector("<p>OK</p>").css("p::text").get() == "OK"; print("Scrapling parser OK")'
python3 -m venv .venvs/llm-demo
.venvs/llm-demo/bin/python -m pip install -r ../starter_ai_agents/ai_travel_agent/requirements.txt
.venvs/llm-demo/bin/python -m pip check
.venvs/llm-demo/bin/python -m compileall -q ../starter_ai_agents/ai_travel_agent/travel_agent.py
echo "Python environments prepared. No API requests made."
