# Security Scanning Scripts

This directory contains automated security scanning tools for the YieldBridge repository.

## Files

### `malware_scan.py`
Python script that scans the codebase for malware patterns including:
- Code obfuscation (base64, hex, Unicode)
- Hidden code (whitespace tricks, zero-width chars)
- Injection patterns (global manipulation, VM abuse)
- Suspicious network activity
- File system tampering
- Credential harvesting patterns
- Crypto mining indicators
- Package.json suspicious scripts
- Cargo.toml dependency validation

**Usage:**
```bash
python3 .github/scripts/malware_scan.py
```

**Output:**
- Console summary
- `malware-scan-report.txt` with detailed findings

**Exit codes:**
- `0`: No suspicious patterns found
- `1`: Suspicious patterns detected (fails CI)

### `pre-commit-security.sh`
Bash script for local pre-commit security checks.

**Setup:**
```bash
chmod +x .github/scripts/pre-commit-security.sh
ln -s ../../.github/scripts/pre-commit-security.sh .git/hooks/pre-commit
```

**Checks:**
1. Malware pattern scan on staged files
2. Secret detection with Gitleaks (if installed)

## CI/CD Integration

These scripts are integrated into GitHub Actions workflows:

- **`.github/workflows/security-scan.yml`**: Dedicated security workflow
  - Malware screening
  - Dependency auditing (Rust + Node.js)
  - Secret detection
  - Cargo deny checks

- **`.github/workflows/ci.yml`**: Main CI with security gate
  - Security check runs first
  - Build/test only proceed if security passes

## Configuration Files

### `deny.toml`
Cargo Deny configuration for Rust dependency security:
- Vulnerability scanning via RustSec
- License compliance checking
- Dependency source validation

### `.gitleaks.toml`
Gitleaks configuration for secret detection:
- Stellar secret keys
- Mnemonics and seed phrases
- Generic private keys
- AWS credentials
- JWT tokens
- Environment file secrets

## Extending the Scanner

To add new malware patterns, edit `malware_scan.py`:

```python
SCAN_PATTERNS = {
    'your_pattern_name': r'regex_pattern_here',
    # ...
}
```

To add package-specific checks:

```python
PACKAGE_JSON_PATTERNS = {
    'misspelled_packages': [
        r'your_typosquat_pattern',
    ],
    # ...
}
```

## Testing

Test the scanner locally before committing:

```bash
# Run malware scan
python3 .github/scripts/malware_scan.py

# Check for secrets
gitleaks detect --source . --verbose

# Rust audit
cargo audit
cargo deny check

# Node audit
pnpm audit
```

## Troubleshooting

### False Positives

If the scanner flags legitimate code:

1. Review the finding - is it actually safe?
2. Add comments explaining why it's safe
3. If necessary, adjust the regex pattern to be more specific
4. Document the exception in this README

### Scanner Errors

If the scanner fails to run:

- Check Python 3.11+ is installed
- Ensure all scripts have execute permissions
- Verify file paths are correct
- Check GitHub Actions logs for detailed errors

## Security Policy

See [SECURITY.md](../../SECURITY.md) for:
- Full security policy
- Vulnerability reporting
- Best practices
- Compliance information

---

For questions or improvements, open an issue or PR.
