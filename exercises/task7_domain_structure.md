# Task 7: Domain Structure Analysis

## Introduction

Understanding the domain structure reveals the target's attack surface. Subdomains often host development environments, APIs, admin panels, and forgotten services that may be vulnerable.

## Objective

Map the complete domain structure including all subdomains, DNS records, and infrastructure components.

## Task

Enumerate and document all subdomains for the target domain and identify potentially interesting or vulnerable endpoints.

---

## Techniques

### 1. Passive Subdomain Enumeration

```bash
# Certificate Transparency Logs
curl -s "https://crt.sh/?q=%.example.com&output=json" | jq -r '.[].name_value' | sort -u

# SecurityTrails API
curl "https://api.securitytrails.com/v1/domain/example.com/subdomains" \
  -H "APIKEY: your_key"
```

### 2. Subdomain Tools

```bash
# Subfinder (passive)
subfinder -d example.com -o subdomains.txt

# Amass (passive + active)
amass enum -passive -d example.com -o amass.txt

# Assetfinder
assetfinder example.com

# Findomain
findomain -t example.com
```

### 3. DNS Record Analysis

```bash
# All record types
dig example.com ANY

# Specific records
dig A example.com           # IPv4
dig AAAA example.com        # IPv6
dig MX example.com          # Mail servers
dig NS example.com          # Nameservers
dig TXT example.com         # TXT (SPF, DKIM, verification)
dig CNAME subdomain.example.com  # Aliases
dig SOA example.com         # Start of Authority
```

### 4. Zone Transfer (if allowed)

```bash
# Attempt zone transfer
dig axfr @ns1.example.com example.com

# Alternative
host -t axfr example.com ns1.example.com
```

### 5. DNS Brute Force

```bash
# dnsrecon brute force
dnsrecon -d example.com -D /usr/share/wordlists/subdomains.txt -t brt

# gobuster DNS
gobuster dns -d example.com -w /usr/share/wordlists/subdomains.txt
```

### 6. Search Engine Discovery

```
# Google dorks
site:*.example.com -www
site:example.com -www

# Bing
site:example.com

# Shodan
hostname:example.com
```

---

## Hands-On Exercise

### Scenario

Map the domain structure of **Shopify.com**.

### Tasks

1. **Certificate Transparency:**
   ```bash
   curl -s "https://crt.sh/?q=%.shopify.com&output=json" | \
     jq -r '.[].name_value' | sort -u | head -50
   ```

2. **Subfinder Enumeration:**
   ```bash
   subfinder -d shopify.com -silent | head -50
   ```

3. **DNS Record Analysis:**
   ```bash
   # Main domain records
   dig shopify.com ANY
   
   # Mail configuration
   dig MX shopify.com
   
   # TXT records (SPF, verification)
   dig TXT shopify.com
   ```

4. **Interesting Subdomains:**
   ```bash
   # Look for:
   # - api.shopify.com
   # - admin.shopify.com
   # - staging.shopify.com
   # - dev.shopify.com
   # - vpn.shopify.com
   
   for sub in api admin staging dev vpn mail; do
     echo -n "$sub.shopify.com: "
     dig +short A $sub.shopify.com
   done
   ```

5. **Categorize Findings:**
   ```
   Group subdomains by type:
   - Production
   - Development
   - API endpoints
   - Admin panels
   - CDN/Assets
   - Mail services
   ```

---

## Expected Output

### Subdomain Inventory

| Subdomain | IP Address | Type | Notes |
|-----------|------------|------|-------|
| www.example.com | 1.2.3.4 | Production | Main website |
| api.example.com | 1.2.3.5 | API | REST API |
| admin.example.com | 1.2.3.6 | Admin | Admin panel |
| staging.example.com | 1.2.3.7 | Dev | Staging env |
| vpn.example.com | 1.2.3.8 | VPN | VPN gateway |
| mail.example.com | 1.2.3.9 | Mail | Mail server |

### DNS Records Summary

```
A Records:
  example.com -> 1.2.3.4
  www.example.com -> 1.2.3.4

MX Records:
  10 mail.example.com
  20 mail2.example.com

NS Records:
  ns1.provider.com
  ns2.provider.com

TXT Records:
  "v=spf1 include:_spf.google.com ~all"
  "google-site-verification=xxxxx"
```

### High-Value Targets

```
Priority targets from enumeration:

1. admin.example.com
   - Admin panel access
   - Potential weak auth

2. api.example.com
   - API endpoints
   - Possible vulnerabilities

3. staging.example.com
   - Development environment
   - Often less secured

4. vpn.example.com
   - VPN gateway
   - Credential attacks

5. jenkins.example.com
   - CI/CD system
   - High-value target
```

---

## Automation Script

```bash
#!/bin/bash
# subdomain_enum.sh

DOMAIN=$1
OUTPUT_DIR="./recon_$DOMAIN"

mkdir -p $OUTPUT_DIR

echo "=== Subdomain Enumeration ==="
echo "Target: $DOMAIN"
echo ""

# Certificate Transparency
echo "[*] Checking crt.sh..."
curl -s "https://crt.sh/?q=%.$DOMAIN&output=json" 2>/dev/null | \
  jq -r '.[].name_value' 2>/dev/null | sort -u > $OUTPUT_DIR/crtsh.txt
echo "    Found: $(wc -l < $OUTPUT_DIR/crtsh.txt) domains"

# Subfinder
echo "[*] Running subfinder..."
subfinder -d $DOMAIN -silent > $OUTPUT_DIR/subfinder.txt 2>/dev/null
echo "    Found: $(wc -l < $OUTPUT_DIR/subfinder.txt) domains"

# Merge and deduplicate
cat $OUTPUT_DIR/*.txt | sort -u > $OUTPUT_DIR/all_subdomains.txt
echo ""
echo "[+] Total unique subdomains: $(wc -l < $OUTPUT_DIR/all_subdomains.txt)"

# Resolve IPs
echo ""
echo "[*] Resolving IPs..."
while read sub; do
  ip=$(dig +short A $sub | head -1)
  [ -n "$ip" ] && echo "$sub,$ip"
done < $OUTPUT_DIR/all_subdomains.txt > $OUTPUT_DIR/resolved.csv

echo "[+] Results saved to $OUTPUT_DIR/"
```

---

## Deliverables

1. Complete subdomain list
2. DNS record summary
3. IP address mapping
4. Subdomain categorization
5. High-value targets identified
6. Technology hints from subdomains

---

## Tools

| Tool | Purpose |
|------|---------|
| subfinder | Passive subdomain enumeration |
| amass | Comprehensive enumeration |
| crt.sh | Certificate Transparency |
| dig | DNS queries |
| dnsrecon | DNS enumeration |
| gobuster | DNS brute force |
