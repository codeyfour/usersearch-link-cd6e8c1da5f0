# OSINT Module - Solutions Guide

## Task 0: Locations

### Solution Approach

```bash
# 1. Company website analysis
# Check Contact, About, Careers pages

# 2. LinkedIn employees by location
# Search company > People > Filter by location

# 3. Job postings analysis
# Look for "Location:" in job descriptions

# 4. SEC filings (10-K Properties section)
# Download from https://www.sec.gov/cgi-bin/browse-edgar

# 5. Google Maps/Street View research
```

### Expected Findings
- Headquarters address
- Regional offices
- Data center locations (from network pages)
- Business registration addresses

---

## Task 1: Staff

### Solution Approach

```bash
# 1. LinkedIn search
site:linkedin.com "Company Name" "Security Engineer"
site:linkedin.com "Company Name" "IT Administrator"

# 2. Company website team pages
# Check /about, /team, /leadership

# 3. Conference speakers
"Company Name" speaker conference security

# 4. GitHub contributors
# Check company org repos for contributor emails

# 5. Generate usernames from names
# Format: first.last, flast, firstl
```

### Email Format Discovery
```bash
# Collect sample emails, identify pattern:
# john.smith@company.com
# jane.doe@company.com
# Pattern: first.last@domain
```

---

## Task 2: Contact Information

### Solution Approach

```bash
# theHarvester
theHarvester -d target.com -b google,linkedin,bing -l 500

# Hunter.io
# Visit https://hunter.io, enter domain

# Google dorking
site:target.com "@target.com"
"@target.com" site:linkedin.com

# WHOIS
whois target.com | grep -i email

# Website scraping
# Check /contact, /support, /about
```

### Expected Output
- 15+ email addresses
- Email format pattern
- Support channels
- Phone numbers (if available)

---

## Task 3: Business Records

### Solution Approach

```bash
# OpenCorporates
https://opencorporates.com/companies?q=Company+Name

# SEC EDGAR (public companies)
https://www.sec.gov/cgi-bin/browse-edgar

# Key 10-K sections:
# - Business description
# - Risk factors
# - Properties
# - Subsidiaries

# Patent search
https://patents.google.com/?q=Company+Name
```

### Key Information
- Incorporation state/date
- Officers/Directors
- Subsidiaries list
- Financial overview
- Legal proceedings

---

## Task 4: Services

### Solution Approach

```
# Product pages analysis
# Check /products, /solutions, /features

# API documentation
# Look for /docs, /api, /developers

# GitHub repositories
# Check for SDKs, libraries, examples

# Integration marketplaces
# Partner pages, app stores
```

### Technology Hints
- API endpoints reveal backend tech
- SDKs reveal supported languages
- Documentation reveals architecture

---

## Task 5: Social Networks

### Solution Approach

```bash
# LinkedIn company page
https://linkedin.com/company/companyname

# Twitter/X
from:@companyname
"@companyname" security

# GitHub organization
https://github.com/companyname

# YouTube channel
# Search for company presentations

# Sherlock username search
sherlock username
```

### Information Extraction
- Employee disclosures
- Technology mentions
- Project codenames
- Security tools in use

---

## Task 6: Public Domain Records

### Solution Approach

```bash
# WHOIS lookup
whois target.com

# Key fields:
# - Registrar
# - Creation/expiration dates
# - Nameservers
# - Registrant (if visible)

# Historical WHOIS
https://securitytrails.com/domain/target.com/history

# Reverse WHOIS
https://viewdns.info/reversewhois/
```

---

## Task 7: Domain Structure

### Solution Approach

```bash
# Certificate Transparency
curl -s "https://crt.sh/?q=%.target.com&output=json" | jq -r '.[].name_value' | sort -u

# Subfinder
subfinder -d target.com

# DNS records
dig target.com ANY
dig MX target.com
dig TXT target.com

# Interesting subdomain check
for sub in api admin staging dev vpn mail; do
  dig +short A $sub.target.com
done
```

---

## Task 8: Cloud Storage

### Solution Approach

```bash
# Generate bucket names
BUCKETS="company company-backup company-dev company-prod company-assets"

# Check S3
for b in $BUCKETS; do
  aws s3 ls s3://$b --no-sign-request 2>&1 | grep -v "NoSuchBucket"
done

# Check Azure
for b in $BUCKETS; do
  curl -s -o /dev/null -w "%{http_code}" "https://${b}.blob.core.windows.net/"
done

# GrayhatWarfare search
https://buckets.grayhatwarfare.com/
```

---

## Task 9: Email Addresses

### Solution Approach

```bash
# theHarvester
theHarvester -d target.com -b all -l 500

# Hunter.io for format discovery
https://hunter.io/

# Phonebook.cz
https://phonebook.cz/

# Google dorking
"@target.com"
"@target.com" site:linkedin.com
filetype:pdf "@target.com"

# Email verification
holehe email@target.com
```

---

## Task 10: Third Parties

### Solution Approach

```bash
# Technology detection
whatweb target.com
https://builtwith.com/target.com

# DNS analysis for providers
dig MX target.com  # Email provider
dig TXT target.com | grep spf  # Authorized senders

# Website analysis
# Check /partners, /integrations
# Check footer logos
# Analyze privacy policy
```

---

## Task 11: Technologies

### Solution Approach

```bash
# WhatWeb
whatweb target.com -v

# HTTP headers
curl -I https://target.com

# Wappalyzer (browser extension)
# BuiltWith (web)

# Shodan
hostname:target.com

# Source code analysis
# View page source, check for:
# - Script tags
# - Meta generator
# - Comments
```

---

## Task 12: Internal Leaks

### Solution Approach

```bash
# GitHub dorking
"target.com" password
"target.com" api_key
"@target.com" password
org:targetorg filename:.env

# GitLeaks
gitleaks detect -r https://github.com/org/repo

# Paste sites
site:pastebin.com "target.com"
site:pastebin.com "@target.com"

# Breach check
https://haveibeenpwned.com/DomainSearch
h8mail -t user@target.com

# Document metadata
exiftool document.pdf
```

---

## General OSINT Workflow

```
1. Define scope and objectives
2. Passive reconnaissance (no target interaction)
3. Semi-passive (search engines, public databases)
4. Document findings systematically
5. Analyze and correlate data
6. Report with recommendations
```

## Key Tools Summary

| Tool | Command Example |
|------|----------------|
| theHarvester | `theHarvester -d domain.com -b all` |
| subfinder | `subfinder -d domain.com` |
| whatweb | `whatweb domain.com -v` |
| whois | `whois domain.com` |
| dig | `dig domain.com ANY` |
| sherlock | `sherlock username` |
| holehe | `holehe email@domain.com` |
| h8mail | `h8mail -t email@domain.com` |
| gitleaks | `gitleaks detect -r repo_url` |
