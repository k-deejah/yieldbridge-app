#!/bin/bash
# Pre-commit security checks for local development
# Install as Git hook: ln -s ../../.github/scripts/pre-commit-security.sh .git/hooks/pre-commit

set -e

echo "🔒 Running pre-commit security checks..."

# Check if Python is available
if ! command -v python3 &> /dev/null; then
    echo "⚠️  Python3 not found, skipping malware scan"
else
    echo "📝 Scanning for malware patterns..."
    if python3 .github/scripts/malware_scan.py; then
        echo "✅ Malware scan passed"
    else
        echo "❌ Malware scan failed - review findings before committing"
        exit 1
    fi
fi

# Check for secrets in staged files
if command -v gitleaks &> /dev/null; then
    echo "🔍 Checking for secrets..."
    if gitleaks protect --staged --verbose; then
        echo "✅ No secrets detected"
    else
        echo "❌ Secrets detected - remove them before committing"
        exit 1
    fi
else
    echo "⚠️  Gitleaks not installed, skipping secret detection"
    echo "   Install: https://github.com/gitleaks/gitleaks#installing"
fi

echo "✅ All security checks passed!"
