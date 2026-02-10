# Task 9: Email Address Discovery

## Introduction

Email addresses are primary targets for phishing campaigns and credential attacks. Discovering email format patterns and building a comprehensive email list is crucial for social engineering preparation.

## Objective

Harvest email addresses associated with the target domain and discover the email naming convention.

## Task

Build a list of at least 20 valid email addresses and identify the email format pattern used by the organization.

---

## Techniques

### 1. theHarvester

```bash
# Comprehensive harvest
theHarvester -d example.com -b all -l 500

# Specific sources
theHarvester -d example.com -b google,linkedin,bing,hunter

# Save output
theHarvester -d example.com -b all -f results
```

### 2. Hunter.io

```
Web Interface:
1. Visit https://hunter.io/
2. Enter domain
3. View emails and format

API:
curl "https://api.hunter.io/v2/domain-search?domain=example.com&api_key=KEY"
```

### 3. Phonebook.cz

```
1. Visit https://phonebook.cz/
2. Select "Email addresses"
3. Enter @example.com
4. Export results
```

### 4. Google Dorking

```
# Email discovery
"@example.com"
site:linkedin.com "@example.com"
site:github.com "@example.com"
filetype:pdf "@example.com"
filetype:xlsx "@example.com"

# Contact pages
site:example.com "contact" "email"
site:example.com "team" "@"
site:example.com inurl:about "@example.com"
```

### 5. LinkedIn Email Extraction

```bash
# linkedin2username (generates username patterns)
git clone https://github.com/initstring/linkedin2username
python3 linkedin2username.py -c "Company Name"

# Generate emails from names
# first.last@company.com
# flast@company.com
```

### 6. GitHub Email Discovery

```bash
# Search commits
site:github.com "example.com" 

# Clone repo and extract emails
git log --format='%ae' | sort -u

# GitHub API
curl -s "https://api.github.com/users/username/events/public" | \
  grep "email"
```

---

## Hands-On Exercise

### Scenario

Harvest email addresses for **Okta.com**.

### Tasks

1. **theHarvester Scan:**
   ```bash
   theHarvester -d okta.com -b google,linkedin,bing -l 500
   
   # Extract emails
   grep "@okta.com" results.xml | sort -u
   ```

2. **Hunter.io Search:**
   ```
   Visit: https://hunter.io/
   Search: okta.com
   
   Document:
   - Email format pattern
   - Number of emails found
   - Sample emails
   ```

3. **Google Dorking:**
   ```
   "@okta.com" site:linkedin.com
   "@okta.com" site:github.com
   "@okta.com" filetype:pdf
   site:okta.com "contact" "email"
   ```

4. **Pattern Analysis:**
   ```
   Collect sample emails:
   - john.smith@okta.com
   - jane.doe@okta.com
   
   Identify format:
   - first.last@okta.com ✓
   - flast@okta.com ?
   - first_last@okta.com ?
   ```

5. **Generate Email List:**
   ```bash
   # From LinkedIn names, generate emails
   # Names: John Smith, Jane Doe, Mike Johnson
   
   echo "john.smith@okta.com" >> emails.txt
   echo "jane.doe@okta.com" >> emails.txt
   echo "mike.johnson@okta.com" >> emails.txt
   ```

---

## Expected Output

### Email List

| Email | Source | Verified | Role |
|-------|--------|----------|------|
| john.smith@okta.com | LinkedIn | No | Engineer |
| support@okta.com | Website | Yes | Support |
| security@okta.com | Website | Yes | Security |
| press@okta.com | Website | Yes | Media |
| careers@okta.com | Website | Yes | HR |
| ... | ... | ... | ... |

### Email Format Analysis

```
Format Discovery:

Samples found:
- john.smith@okta.com
- jane.doe@okta.com  
- mike.johnson@okta.com

Pattern: first.last@okta.com
Confidence: High (3+ examples)

Alternative patterns possible:
- flast@okta.com (not confirmed)
- firstl@okta.com (not confirmed)
```

### Email Generation Script

```bash
#!/bin/bash
# generate_emails.sh

DOMAIN="okta.com"
NAMES_FILE="names.txt"  # One name per line: "First Last"

# Format: first.last@domain
while read name; do
  first=$(echo $name | awk '{print tolower($1)}')
  last=$(echo $name | awk '{print tolower($2)}')
  echo "${first}.${last}@${DOMAIN}"
done < $NAMES_FILE
```

---

## Email Verification

### Check if Email Exists

```bash
# holehe - check if email is registered on services
pip install holehe
holehe john.smith@example.com

# Output shows which services the email is registered on
```

### SMTP Verification (Careful - may alert target)

```python
#!/usr/bin/env python3
# verify_email.py

import smtplib
import dns.resolver

def verify_email(email):
    domain = email.split('@')[1]
    
    # Get MX records
    records = dns.resolver.resolve(domain, 'MX')
    mx_host = str(records[0].exchange)
    
    # Connect and verify
    server = smtplib.SMTP(mx_host)
    server.set_debuglevel(0)
    server.helo()
    server.mail('test@test.com')
    code, msg = server.rcpt(email)
    server.quit()
    
    return code == 250

# Usage
# result = verify_email("john@example.com")
```

---

## Automation Script

```bash
#!/bin/bash
# email_harvest.sh

DOMAIN=$1

echo "=== Email Harvesting ==="
echo "Target: $DOMAIN"
echo ""

# theHarvester
echo "[*] Running theHarvester..."
theHarvester -d $DOMAIN -b google,linkedin,bing -l 200 2>/dev/null | \
  grep "@$DOMAIN" | sort -u > emails_$DOMAIN.txt

echo "[+] Found $(wc -l < emails_$DOMAIN.txt) emails"
echo ""

# Show samples
echo "[*] Sample emails:"
head -10 emails_$DOMAIN.txt

echo ""
echo "[*] Common email prefixes found:"
cat emails_$DOMAIN.txt | cut -d@ -f1 | sort | uniq -c | sort -rn | head -5
```

---

## Deliverables

1. List of 20+ email addresses
2. Email format pattern identified
3. Role-based emails (support, security, etc.)
4. Employee emails categorized
5. Email generation script based on pattern
6. Verification results (if applicable)

---

## Tools

| Tool | Purpose |
|------|---------|
| theHarvester | Email harvesting |
| Hunter.io | Email finder |
| Phonebook.cz | Email search |
| linkedin2username | Username generation |
| holehe | Email verification |
| EmailHippo | Email validation |
