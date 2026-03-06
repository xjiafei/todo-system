#!/bin/bash
# quality-check.sh — 质量检查
# 根据当前阶段执行相应的质量检查

echo "=== AIFD Quality Check ==="

# 后端检查
if [ -d backend ] && [ -f backend/pom.xml ]; then
  echo "--- Backend Checks ---"
  cd backend
  echo "Compile check..."
  mvn compile -q 2>&1 && echo "✅ Compile OK" || echo "❌ Compile FAILED"
  echo "Test check..."
  mvn test -q 2>&1 && echo "✅ Tests OK" || echo "❌ Tests FAILED"
  cd ..
fi

# 前端检查
if [ -d frontend ] && [ -f frontend/package.json ]; then
  echo "--- Frontend Checks ---"
  cd frontend
  echo "Build check..."
  npm run build 2>&1 && echo "✅ Build OK" || echo "❌ Build FAILED"
  echo "Test check..."
  npm test -- --watchAll=false 2>&1 && echo "✅ Tests OK" || echo "❌ Tests FAILED"
  cd ..
fi
