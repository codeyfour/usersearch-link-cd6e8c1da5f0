# Task 12: Internal Leaks & Breach Data

## Introduction

Employees inadvertently leak sensitive information through code repositories, paste sites, and public documents. Additionally, data from security breaches may contain valid credentials. This intelligence is often the key to initial access.

## Objective

Discover leaked credentials, sensitive files, and breach data associated with the target organization.

## Task

Search for exposed secrets, code repositories with sensitive data, and breach information for the target domain.

---

## Techniques

### 1. GitHub Dorking

```
Search operators:

# API keys and secrets
org:companyname password
org:companyname api_key
org:companyname secret
org:companyname token

# Configuration files
org:companyname filename:.env
org:companyname filename:config.json
org:companyname filename:credentials

# Specific patterns
"example.com" password
"example.com" api_key
"@example.com" password

# Database credentials
org:companyname "DB_PASSWORD"
org:companyname "MYSQL_PASSWORD"
org:companyname "mongo://"
```

### 2. GitLeaks / TruffleHog

```bash
# GitLeaks - scan repository
gitleaks detect -r https://github.com/company/repo

# TruffleHog - scan organization
trufflehog github --org=companyname

# Scan local clone
git clone https://github.com/company/repo
trufflehog filesystem repo/
```

### 3. Paste Site Search

```
Sites to check:
- Pastebin.com
- GitHub Gists
- Ghostbin
- Hastebin
- PrivateBin

Google dorks:
site:pastebin.com "example.com"
site:pastebin.com "@example.com"
site:gist.github.com "example.com"
```

### 4. Breach Data Search

```
Legal resources:
- Have I Been Pwned (https://haveibeenpwned.com/)
- DeHashed (https://dehashed.com/)
- IntelX (https://intelx.io/)
- Snusbase (https://snusbase.com/)

Tools:
h8mail -t target@example.com
```

### 5. Document Metadata

```bash
# Download public documents
wget -r -l1 -A.pdf,.doc,.docx,.xls,.xlsx https://example.com/

# Extract metadata with exiftool
exiftool document.pdf

# Look for:
# - Author names
# - Software versions
# - Internal paths
# - Usernames
```

### 6. Wayback Machine Leaks

```
Historical data:
- Old config files
- Removed pages
- Development artifacts
- Debug information

URL: https://web.archive.org/web/*/example.com/*
```

---

## Hands-On Exercise

### Scenario

Search for leaked data related to a fictional company or your authorized test target.

### Tasks

1. **GitHub Dorking:**
   ```
   Search on github.com:
   
   "example.com" password
   "example.com" api_key  
   "@example.com" password
   org:example filename:.env
   org:example filename:config
   ```

2. **Paste Site Search:**
   ```
   Google: site:pastebin.com "example.com"
   Google: site:pastebin.com "@example.com"
   
   Visit: https://psbdmp.ws/ (Pastebin dump search)
   Search: example.com
   ```

3. **Breach Check:**
   ```
   Visit: https://haveibeenpwned.com/
   
   Check domain: example.com
   Check emails: admin@example.com
   
   Document breaches found
   ```

4. **h8mail Search:**
   ```bash
   pip install h8mail
   
   h8mail -t john@example.com
   h8mail -t jane@example.com
   ```

5. **Document Metadata:**
   ```bash
   # Find public PDFs
   Google: site:example.com filetype:pdf
   
   # Download and analyze
   wget https://example.com/document.pdf
   exiftool document.pdf
   ```

6. **GitLeaks Scan:**
   ```bash
   # If company has public repos
   gitleaks detect -r https://github.com/company/repo --report-path leaks.json
   ```

---

## Expected Output

### GitHub Leaks Found

| Repository | File | Secret Type | Risk |
|------------|------|-------------|------|
| company/webapp | .env.example | API Key | High |
| company/scripts | config.py | DB Password | Critical |
| employee/dotfiles | .bashrc | SSH Key path | Medium |
| company/mobile | build.gradle | API Token | High |

### Sample Leak

```
Repository: company/internal-tools
File: config/database.yml
Commit: abc123

Content:
---
production:
  adapter: postgresql
  database: company_prod
  username: db_admin
  password: SuperSecret123!
  host: db.internal.company.com
```

### Breach Data Summary

| Breach | Date | Records | Data Types |
|--------|------|---------|------------|
| LinkedIn 2012 | 2012 | 5 found | Email, Password hash |
| Collection #1 | 2019 | 12 found | Email, Password |
| Company Breach | 2021 | 100+ | Email, Password, Name |

### Credential Analysis

```
From breach data:

Emails found: 45
Passwords (hashed): 38
Passwords (plaintext): 7

Password patterns:
- Company name variations
- Season+year (Summer2023)
- Keyboard patterns (qwerty123)

Potential valid credentials:
- john.smith@example.com : J0hn$mith2022
- admin@example.com : [Hash - needs cracking]
```

---

## Legal Warning

```
⚠️ CRITICAL LEGAL CONSIDERATIONS:

1. Viewing breach data may be legal
2. USING breach credentials is ILLEGAL without authorization
3. Accessing systems with found credentials = UNAUTHORIZED ACCESS
4. Always get written permission before testing credentials

For authorized pentests:
- Document all findings
- Report to client immediately
- Do not exploit without scope approval
```

---

## Automation Script

```bash
#!/bin/bash
# leak_search.sh

DOMAIN=$1

echo "=== Leak & Breach Search ==="
echo "Target: $DOMAIN"
echo ""

echo "[*] GitHub Dorking (manual search required):"
echo "    https://github.com/search?q=%22$DOMAIN%22+password&type=code"
echo "    https://github.com/search?q=%22$DOMAIN%22+api_key&type=code"
echo "    https://github.com/search?q=%22%40$DOMAIN%22+password&type=code"

echo ""
echo "[*] Paste Sites:"
echo "    Google: site:pastebin.com \"$DOMAIN\""
echo "    Google: site:pastebin.com \"@$DOMAIN\""

echo ""
echo "[*] Breach Check:"
echo "    https://haveibeenpwned.com/DomainSearch"
echo "    (Enter: $DOMAIN)"

echo ""
echo "[*] Public Documents:"
echo "    Google: site:$DOMAIN filetype:pdf"
echo "    Google: site:$DOMAIN filetype:xlsx"
echo "    Google: site:$DOMAIN filetype:docx"

echo ""
echo "[*] Wayback Machine:"
echo "    https://web.archive.org/web/*/$DOMAIN/*"
```

---

## Secret Patterns to Search

```
API Keys:
- api_key, apikey, api-key
- AKIA[0-9A-Z]{16} (AWS Access Key)
- AIza[0-9A-Za-z-_]{35} (Google API)
- ghp_[0-9A-Za-z]{36} (GitHub Token)

Database:
- DB_PASSWORD, DATABASE_PASSWORD
- MYSQL_PASSWORD, POSTGRES_PASSWORD
- mongodb://, mysql://, postgresql://

Cloud:
- AWS_SECRET_ACCESS_KEY
- AZURE_CLIENT_SECRET
- GOOGLE_APPLICATION_CREDENTIALS

Private Keys:
- -----BEGIN RSA PRIVATE KEY-----
- -----BEGIN OPENSSH PRIVATE KEY-----
- -----BEGIN PGP PRIVATE KEY-----
```

---

## Deliverables

1. List of GitHub/code repository leaks
2. Paste site findings
3. Breach data summary
4. Exposed credentials (hashed/redacted)
5. Sensitive documents found
6. Risk assessment
7. Recommendations for client

---

## Tools

| Tool | Purpose |
|------|---------|
| GitHub Search | Code repository dorking |
| GitLeaks | Secret scanner |
| TruffleHog | Secret detection |
| h8mail | Breach data search |
| HIBP | Breach checking |
| exiftool | Document metadata |
| wayback-machine-downloader | Archive retrieval |
