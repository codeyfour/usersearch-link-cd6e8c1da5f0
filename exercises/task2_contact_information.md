# Task 2: Contact Information Gathering

## Introduction

Contact information provides multiple attack vectors for social engineering. Phone numbers enable vishing attacks, email addresses enable phishing, and physical addresses may be used for physical security testing or mail-based attacks.

## Objective

Collect comprehensive contact information for the target organization including email addresses, phone numbers, physical addresses, and support channels.

## Task

Build a contact database with at least 15 unique email addresses and identify all communication channels for the target organization.

---

## Techniques

### 1. Email Harvesting with theHarvester

```bash
# Install (pre-installed on Kali)
sudo apt install theharvester

# Basic search
theHarvester -d example.com -b all

# Specific sources
theHarvester -d example.com -b google,linkedin,bing

# Output to file
theHarvester -d example.com -b all -f results.html
```

### 2. Hunter.io Email Search

```
1. Visit: https://hunter.io/
2. Enter target domain
3. View found emails and format

API usage:
curl "https://api.hunter.io/v2/domain-search?domain=example.com&api_key=YOUR_KEY"
```

### 3. Phonebook.cz

```
1. Visit: https://phonebook.cz/
2. Select "Email addresses"
3. Enter domain
4. Export results
```

### 4. Google Dorking for Emails

```
# Basic email search
site:example.com "@example.com"

# Specific formats
site:example.com "email" OR "contact"
site:example.com filetype:pdf "@example.com"
site:linkedin.com "@example.com"

# Support/contact pages
site:example.com "support" "email"
site:example.com inurl:contact
```

### 5. WHOIS for Contact Info

```bash
whois example.com

# Look for:
# - Registrant email
# - Admin email
# - Tech email
# - Abuse email
```

### 6. Website Scraping

```
Check these pages:
- /contact
- /about
- /support
- /team
- Footer (all pages)
- Privacy policy
- Terms of service
```

---

## Hands-On Exercise

### Scenario

Gather contact information for **Elastic.co** (Elasticsearch company).

### Tasks

1. **theHarvester Scan:**
   ```bash
   theHarvester -d elastic.co -b google,bing,linkedin -l 500
   ```

2. **Hunter.io Search:**
   ```
   Visit: https://hunter.io/
   Search: elastic.co
   Note: Email format discovered
   ```

3. **Google Dorking:**
   ```
   site:elastic.co "@elastic.co"
   site:elastic.co "contact"
   filetype:pdf site:elastic.co "@elastic.co"
   ```

4. **WHOIS Lookup:**
   ```bash
   whois elastic.co
   # Note any email addresses
   ```

5. **Website Contact Pages:**
   ```
   Check:
   - https://www.elastic.co/contact
   - https://www.elastic.co/about/
   - https://www.elastic.co/support
   ```

---

## Expected Output

### Email Database

| Email | Name | Role/Source | Verified |
|-------|------|-------------|----------|
| support@elastic.co | - | Support page | Yes |
| security@elastic.co | - | Security page | Yes |
| john.doe@elastic.co | John Doe | LinkedIn | No |
| press@elastic.co | - | Website | Yes |
| ... | ... | ... | ... |

### Contact Channels

| Channel | Details | Purpose |
|---------|---------|---------|
| Support Email | support@company.com | Customer support |
| Phone | +1-XXX-XXX-XXXX | Sales line |
| Address | 123 Main St, City | Headquarters |
| Twitter | @company | Social support |
| Live Chat | website | Customer support |

### Email Format Analysis

```
Discovered format: first.last@elastic.co

Evidence:
- john.smith@elastic.co (LinkedIn)
- jane.doe@elastic.co (GitHub commit)
- mike.jones@elastic.co (Blog author)

Confidence: High
```

---

## Phone Number Discovery

### Sources

```
- Company website
- WHOIS records
- Business directories
- Job postings
- Press releases
- SEC filings
- Google Maps listings
```

### Verification

```bash
# Format phone numbers for vishing prep
# Check carrier with phoneinfoga (if available)
phoneinfoga scan -n "+1234567890"
```

---

## Automation Script

```bash
#!/bin/bash
# contact_gather.sh

DOMAIN=$1

echo "=== Contact Information Gathering ==="
echo "Target: $DOMAIN"
echo ""

echo "[*] Running theHarvester..."
theHarvester -d $DOMAIN -b google,linkedin,bing -l 200 > /tmp/harvest_$DOMAIN.txt
grep "@$DOMAIN" /tmp/harvest_$DOMAIN.txt | sort -u

echo ""
echo "[*] Checking WHOIS..."
whois $DOMAIN | grep -i "email\|phone\|address"

echo ""
echo "[*] Google dorking suggestions:"
echo "   site:$DOMAIN \"@$DOMAIN\""
echo "   site:$DOMAIN \"contact\" \"email\""
```

---

## Deliverables

1. List of 15+ email addresses
2. Phone numbers (if found)
3. Physical addresses
4. Support channels documented
5. Identified email format
6. Potential phishing targets prioritized

---

## Tools

| Tool | Purpose |
|------|---------|
| theHarvester | Email harvesting |
| Hunter.io | Email finder |
| Phonebook.cz | Email search |
| whois | Domain contact info |
| holehe | Email verification |
| phoneinfoga | Phone number research |
