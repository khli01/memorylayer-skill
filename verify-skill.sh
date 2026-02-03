#!/bin/bash
# Skill Verification Script
# Checks that all required files are present and valid

set -e

echo "🔍 MemoryLayer Skill Verification"
echo "=================================="
echo ""

ERRORS=0

# Check required files
echo "📁 Checking file structure..."

REQUIRED_FILES=(
  "SKILL.md"
  "index.js"
  "package.json"
  "README.md"
  "examples/basic-usage.js"
  "examples/agent-integration.js"
  "examples/token-savings-demo.js"
  "python/memorylayer_skill.py"
  "python/requirements.txt"
)

for file in "${REQUIRED_FILES[@]}"; do
  if [ -f "$file" ]; then
    echo "  ✅ $file"
  else
    echo "  ❌ MISSING: $file"
    ERRORS=$((ERRORS + 1))
  fi
done

echo ""

# Check SKILL.md metadata
echo "📝 Checking SKILL.md metadata..."
if grep -q "^---$" SKILL.md && grep -q "^name: memorylayer$" SKILL.md; then
  echo "  ✅ Metadata header present"
else
  echo "  ❌ Metadata header missing or invalid"
  ERRORS=$((ERRORS + 1))
fi

echo ""

# Check package.json
echo "📦 Checking package.json..."
if [ -f "package.json" ]; then
  if command -v node >/dev/null 2>&1; then
    if node -e "const pkg = require('./package.json'); process.exit(pkg.name === 'memorylayer' ? 0 : 1)" 2>/dev/null; then
      echo "  ✅ package.json valid"
    else
      echo "  ❌ package.json invalid or incorrect name"
      ERRORS=$((ERRORS + 1))
    fi
  else
    echo "  ⚠️  Node.js not found, skipping validation"
  fi
fi

echo ""

# Check dependencies
echo "📚 Checking dependencies..."
if [ -d "node_modules" ]; then
  echo "  ✅ node_modules present"
else
  echo "  ⚠️  node_modules not found (run: npm install)"
fi

echo ""

# Check executability
echo "🏃 Checking executability..."
for file in examples/*.js python/memorylayer_skill.py; do
  if [ -x "$file" ]; then
    echo "  ✅ $file is executable"
  else
    echo "  ⚠️  $file not executable (run: chmod +x $file)"
  fi
done

echo ""
echo "=================================="

if [ $ERRORS -eq 0 ]; then
  echo "✅ All checks passed!"
  echo ""
  echo "📦 Ready to publish!"
  echo ""
  echo "Next steps:"
  echo "  1. Test locally: node examples/basic-usage.js"
  echo "  2. Publish: clawdhub publish"
  echo ""
  exit 0
else
  echo "❌ $ERRORS error(s) found. Please fix before publishing."
  exit 1
fi
