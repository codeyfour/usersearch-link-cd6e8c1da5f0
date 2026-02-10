# Task 6: Public Domain Records

## Introduction

Domain registration records (WHOIS) reveal ownership information, registration history, and contact details. Even with privacy protection, historical records and related domains can expose valuable intelligence.

## Objective

Extract comprehensive domain information including registration details, nameservers, history, and related domains.

## Task

Perform complete WHOIS analysis and domain reconnaissance for the target organization.

---

## Techniques

### 1. WHOIS Lookup

```bash
# Basic WHOIS
whois example.com

# Key information:
# - Registrar
# - Creation/expiration dates
# - Nameservers
# - Registrant info (if not private)
# - Admin/Tech contacts
```

### 2. Historical WHOIS

```
Sources:
- WhoisHistory.com
- DomainTools
- SecurityTrails
- WhoisXML API

Reveals:
- Previous owners
- Contact changes
- Nameserver changes
- Before privacy protection was added
```

### 3. Reverse WHOIS

```
Find domains registered by same entity:

Tools:
- ViewDNS.info reverse WHOIS
- DomainTools reverse WHOIS
- WhoisXML API

Search by:
- Email address
- Registrant name
- Organization name
```

### 4. Nameserver Analysis

```bash
# Get nameservers
dig NS example.com

# Find other domains on same nameservers
# ViewDNS.info > Reverse NS Lookup
```

### 5. Domain Age & History

```bash
# Check Wayback Machine
curl "https://archive.org/wayback/available?url=example.com"

# Domain registration timeline
# Older domains = more established
# Recent changes = potential red flag
```

---

## Hands-On Exercise

### Scenario

Investigate domain records for **Zoom.us**.

### Tasks

1. **WHOIS Lookup:**
   ```bash
   whois zoom.us
   
   Document:
   - Registrar
   - Creation date
   - Nameservers
   - Contact info (if visible)
   ```

2. **Historical WHOIS:**
   ```
   Visit: https://securitytrails.com/domain/zoom.us/history
   
   Note:
   - Historical registrant changes
   - Nameserver changes
   - IP history
   ```

3. **Related Domains:**
   ```
   Search for other Zoom domains:
   - zoom.com
   - zoomgov.com
   - zoom.io
   
   Compare registrant info
   ```

4. **Reverse WHOIS:**
   ```
   Visit: https://viewdns.info/reversewhois/
   Search: "Zoom Video Communications"
   
   List all related domains
   ```

5. **Nameserver Analysis:**
   ```bash
   dig NS zoom.us
   
   Check: Who else uses these nameservers?
   ```

---

## Expected Output

### WHOIS Summary

| Field | Value |
|-------|-------|
| Domain | zoom.us |
| Registrar | [Registrar Name] |
| Created | YYYY-MM-DD |
| Expires | YYYY-MM-DD |
| Updated | YYYY-MM-DD |
| Nameservers | ns1.example.com, ns2.example.com |
| Registrant | [If visible] |
| Admin Contact | [If visible] |

### Related Domains

| Domain | Created | Registrar | Related? |
|--------|---------|-----------|----------|
| zoom.com | YYYY | Registrar | Yes |
| zoom.io | YYYY | Registrar | Yes |
| zoomgov.com | YYYY | Registrar | Yes |
| ... | ... | ... | ... |

### Historical Changes

| Date | Change Type | Old Value | New Value |
|------|-------------|-----------|-----------|
| 2020-01-15 | Nameserver | old-ns.com | new-ns.com |
| 2019-06-20 | Registrant | Old Owner | Privacy Service |
| ... | ... | ... | ... |

---

## WHOIS Privacy Bypass

```
When WHOIS is private, try:

1. Historical WHOIS
   - Records before privacy was enabled

2. Related domains
   - Smaller domains may lack privacy

3. SSL Certificate history
   - Certificates may contain real info

4. SEC filings
   - Public companies list domains

5. DNS TXT records
   - May contain verification strings
```

---

## Automation Script

```bash
#!/bin/bash
# domain_recon.sh

DOMAIN=$1

echo "=== Domain Records OSINT ==="
echo "Target: $DOMAIN"
echo ""

echo "[*] WHOIS Lookup:"
whois $DOMAIN | grep -E "Registrar|Creation|Expir|Name Server|Registrant"

echo ""
echo "[*] Nameservers:"
dig NS $DOMAIN +short

echo ""
echo "[*] DNS Records:"
echo "A Record:"
dig A $DOMAIN +short
echo "MX Record:"
dig MX $DOMAIN +short
echo "TXT Record:"
dig TXT $DOMAIN +short

echo ""
echo "[*] Online Resources:"
echo "    SecurityTrails: https://securitytrails.com/domain/$DOMAIN"
echo "    ViewDNS: https://viewdns.info/whois/?domain=$DOMAIN"
echo "    Wayback: https://web.archive.org/web/*/$DOMAIN"
```

---

## Deliverables

1. Complete WHOIS record
2. Domain history timeline
3. Related domains list
4. Nameserver analysis
5. Contact information extracted
6. Registration patterns identified

---

## Tools

| Tool | Purpose |
|------|---------|
| whois | Command-line WHOIS |
| dig | DNS queries |
| SecurityTrails | Historical DNS/WHOIS |
| ViewDNS.info | Multiple DNS tools |
| DomainTools | Domain research |
| WhoisXML API | API access |
