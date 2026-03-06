#!/bin/bash
# stage-complete.sh — 报告当前阶段完成状态
# 读取 workspace/pipeline.json，输出当前阶段信息

echo "=== AIFD Stage Status ==="
if [ -f workspace/pipeline.json ]; then
  cat workspace/pipeline.json | python3 -c "
import json, sys
data = json.load(sys.stdin)
print(f\"Project: {data['project']}\")
print(f\"Current Stage: {data['current_stage']}\")
print(f\"Stage Status: {json.dumps(data['stage_status'], indent=2)}\")
print(f\"Stages: {' → '.join(data['stages'])}\")
"
else
  echo "No pipeline.json found!"
fi
