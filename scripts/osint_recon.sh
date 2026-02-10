#!/bin/bash
#
# OSINT Reconnaissance Script
# Automated reconnaissance for a target domain
#
# Usage: ./osint_recon.sh <domain>
#

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check arguments
if [ -z "$1" ]; then
    echo "Usage: $0 <domain>"
    echo "Example: $0 example.com"
    exit 1
fi

DOMAIN=$1
OUTPUT_DIR="./osint_$DOMAIN"
DATE=$(date +%Y%m%d_%H%M%S)

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║           OSINT Reconnaissance Script                      ║${NC}"
echo -e "${BLUE}║           Target: $DOMAIN${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Create output directory
mkdir -p "$OUTPUT_DIR"
echo -e "${GREEN}[+]${NC} Output directory: $OUTPUT_DIR"
echo ""

# ============================================
# WHOIS Lookup
# ============================================
echo -e "${YELLOW}[*] Running WHOIS lookup...${NC}"
whois $DOMAIN > "$OUTPUT_DIR/whois.txt" 2>/dev/null || true
echo -e "${GREEN}[+]${NC} WHOIS saved to whois.txt"

# Extract key info
echo ""
echo "--- WHOIS Summary ---"
grep -iE "Registrar:|Creation Date:|Expir|Name Server:" "$OUTPUT_DIR/whois.txt" 2>/dev/null | head -10
echo ""

# ============================================
# DNS Records
# ============================================
echo -e "${YELLOW}[*] Gathering DNS records...${NC}"

{
    echo "=== A Records ==="
    dig A $DOMAIN +short
    echo ""
    echo "=== MX Records ==="
    dig MX $DOMAIN +short
    echo ""
    echo "=== NS Records ==="
    dig NS $DOMAIN +short
    echo ""
    echo "=== TXT Records ==="
    dig TXT $DOMAIN +short
    echo ""
    echo "=== CNAME Records ==="
    dig CNAME www.$DOMAIN +short
} > "$OUTPUT_DIR/dns_records.txt" 2>/dev/null

echo -e "${GREEN}[+]${NC} DNS records saved to dns_records.txt"

# ============================================
# Subdomain Enumeration
# ============================================
echo ""
echo -e "${YELLOW}[*] Enumerating subdomains via crt.sh...${NC}"

curl -s "https://crt.sh/?q=%.$DOMAIN&output=json" 2>/dev/null | \
    grep -oP '"name_value":"\K[^"]+' 2>/dev/null | \
    sort -u > "$OUTPUT_DIR/subdomains_crtsh.txt" || true

SUBDOMAIN_COUNT=$(wc -l < "$OUTPUT_DIR/subdomains_crtsh.txt" 2>/dev/null || echo "0")
echo -e "${GREEN}[+]${NC} Found $SUBDOMAIN_COUNT subdomains from crt.sh"

# Check if subfinder is available
if command -v subfinder &> /dev/null; then
    echo -e "${YELLOW}[*] Running subfinder...${NC}"
    subfinder -d $DOMAIN -silent > "$OUTPUT_DIR/subdomains_subfinder.txt" 2>/dev/null || true
    echo -e "${GREEN}[+]${NC} Subfinder results saved"
fi

# Merge subdomain lists
cat "$OUTPUT_DIR"/subdomains_*.txt 2>/dev/null | sort -u > "$OUTPUT_DIR/all_subdomains.txt"
TOTAL_SUBS=$(wc -l < "$OUTPUT_DIR/all_subdomains.txt" 2>/dev/null || echo "0")
echo -e "${GREEN}[+]${NC} Total unique subdomains: $TOTAL_SUBS"

# ============================================
# HTTP Headers
# ============================================
echo ""
echo -e "${YELLOW}[*] Checking HTTP headers...${NC}"

curl -sI "https://$DOMAIN" > "$OUTPUT_DIR/http_headers.txt" 2>/dev/null || \
curl -sI "http://$DOMAIN" > "$OUTPUT_DIR/http_headers.txt" 2>/dev/null || true

echo -e "${GREEN}[+]${NC} HTTP headers saved"

# Extract server info
echo ""
echo "--- Server Info ---"
grep -iE "Server:|X-Powered|X-Generator" "$OUTPUT_DIR/http_headers.txt" 2>/dev/null || echo "No server info in headers"
echo ""

# ============================================
# Email Harvesting
# ============================================
if command -v theHarvester &> /dev/null; then
    echo -e "${YELLOW}[*] Running theHarvester...${NC}"
    theHarvester -d $DOMAIN -b google,bing -l 100 > "$OUTPUT_DIR/theharvester.txt" 2>/dev/null || true
    
    # Extract emails
    grep "@$DOMAIN" "$OUTPUT_DIR/theharvester.txt" 2>/dev/null | sort -u > "$OUTPUT_DIR/emails.txt" || true
    EMAIL_COUNT=$(wc -l < "$OUTPUT_DIR/emails.txt" 2>/dev/null || echo "0")
    echo -e "${GREEN}[+]${NC} Found $EMAIL_COUNT email addresses"
else
    echo -e "${RED}[-]${NC} theHarvester not installed, skipping email harvest"
fi

# ============================================
# Technology Detection
# ============================================
if command -v whatweb &> /dev/null; then
    echo ""
    echo -e "${YELLOW}[*] Running WhatWeb...${NC}"
    whatweb $DOMAIN --log-brief="$OUTPUT_DIR/whatweb.txt" 2>/dev/null || true
    echo -e "${GREEN}[+]${NC} WhatWeb results saved"
else
    echo -e "${RED}[-]${NC} WhatWeb not installed, skipping tech detection"
fi

# ============================================
# Generate Report
# ============================================
echo ""
echo -e "${YELLOW}[*] Generating summary report...${NC}"

{
    echo "======================================"
    echo "OSINT Reconnaissance Report"
    echo "Target: $DOMAIN"
    echo "Date: $(date)"
    echo "======================================"
    echo ""
    echo "== WHOIS Summary =="
    grep -iE "Registrar:|Creation|Expir|Name Server:" "$OUTPUT_DIR/whois.txt" 2>/dev/null | head -10
    echo ""
    echo "== DNS Summary =="
    echo "A Record: $(dig +short A $DOMAIN | head -1)"
    echo "MX Record: $(dig +short MX $DOMAIN | head -1)"
    echo "NS Record: $(dig +short NS $DOMAIN | head -1)"
    echo ""
    echo "== Subdomains Found =="
    echo "Total: $TOTAL_SUBS"
    head -10 "$OUTPUT_DIR/all_subdomains.txt" 2>/dev/null
    echo "..."
    echo ""
    echo "== Emails Found =="
    head -10 "$OUTPUT_DIR/emails.txt" 2>/dev/null || echo "None found"
    echo ""
    echo "== Technologies =="
    cat "$OUTPUT_DIR/whatweb.txt" 2>/dev/null || echo "WhatWeb not run"
    echo ""
    echo "======================================"
    echo "Full results in: $OUTPUT_DIR/"
    echo "======================================"
} > "$OUTPUT_DIR/REPORT.txt"

echo -e "${GREEN}[+]${NC} Report saved to $OUTPUT_DIR/REPORT.txt"

# ============================================
# Final Summary
# ============================================
echo ""
echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║                    Scan Complete                           ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "Files created:"
ls -la "$OUTPUT_DIR/"
echo ""
echo -e "${GREEN}[+]${NC} Done! Review results in $OUTPUT_DIR/"
