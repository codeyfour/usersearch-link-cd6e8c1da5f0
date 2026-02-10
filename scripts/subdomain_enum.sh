#!/bin/bash
#
# Subdomain Enumeration Script
# Combines multiple sources for comprehensive subdomain discovery
#
# Usage: ./subdomain_enum.sh <domain>
#

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

if [ -z "$1" ]; then
    echo "Usage: $0 <domain>"
    exit 1
fi

DOMAIN=$1
OUTPUT_DIR="./subdomains_$DOMAIN"

mkdir -p "$OUTPUT_DIR"

echo "╔════════════════════════════════════════╗"
echo "║     Subdomain Enumeration              ║"
echo "║     Target: $DOMAIN"
echo "╚════════════════════════════════════════╝"
echo ""

# ============================================
# Certificate Transparency (crt.sh)
# ============================================
echo -e "${YELLOW}[*] Querying crt.sh...${NC}"
curl -s "https://crt.sh/?q=%25.$DOMAIN&output=json" 2>/dev/null | \
    grep -oP '"name_value":"\K[^"]+' 2>/dev/null | \
    sed 's/\*\.//g' | \
    sort -u > "$OUTPUT_DIR/crtsh.txt" || true

COUNT=$(wc -l < "$OUTPUT_DIR/crtsh.txt" 2>/dev/null || echo "0")
echo -e "${GREEN}[+]${NC} crt.sh: $COUNT subdomains"

# ============================================
# Subfinder
# ============================================
if command -v subfinder &> /dev/null; then
    echo -e "${YELLOW}[*] Running subfinder...${NC}"
    subfinder -d "$DOMAIN" -silent 2>/dev/null > "$OUTPUT_DIR/subfinder.txt" || true
    COUNT=$(wc -l < "$OUTPUT_DIR/subfinder.txt" 2>/dev/null || echo "0")
    echo -e "${GREEN}[+]${NC} subfinder: $COUNT subdomains"
else
    echo -e "${RED}[-]${NC} subfinder not installed"
fi

# ============================================
# Amass (passive only)
# ============================================
if command -v amass &> /dev/null; then
    echo -e "${YELLOW}[*] Running amass (passive)...${NC}"
    timeout 120 amass enum -passive -d "$DOMAIN" -o "$OUTPUT_DIR/amass.txt" 2>/dev/null || true
    COUNT=$(wc -l < "$OUTPUT_DIR/amass.txt" 2>/dev/null || echo "0")
    echo -e "${GREEN}[+]${NC} amass: $COUNT subdomains"
else
    echo -e "${RED}[-]${NC} amass not installed"
fi

# ============================================
# Assetfinder
# ============================================
if command -v assetfinder &> /dev/null; then
    echo -e "${YELLOW}[*] Running assetfinder...${NC}"
    assetfinder --subs-only "$DOMAIN" 2>/dev/null > "$OUTPUT_DIR/assetfinder.txt" || true
    COUNT=$(wc -l < "$OUTPUT_DIR/assetfinder.txt" 2>/dev/null || echo "0")
    echo -e "${GREEN}[+]${NC} assetfinder: $COUNT subdomains"
else
    echo -e "${RED}[-]${NC} assetfinder not installed"
fi

# ============================================
# Merge and Deduplicate
# ============================================
echo ""
echo -e "${YELLOW}[*] Merging results...${NC}"

cat "$OUTPUT_DIR"/*.txt 2>/dev/null | \
    grep -E "^[a-zA-Z0-9]" | \
    grep "$DOMAIN" | \
    sort -u > "$OUTPUT_DIR/all_subdomains.txt"

TOTAL=$(wc -l < "$OUTPUT_DIR/all_subdomains.txt" 2>/dev/null || echo "0")
echo -e "${GREEN}[+]${NC} Total unique subdomains: $TOTAL"

# ============================================
# Resolve Live Subdomains
# ============================================
echo ""
echo -e "${YELLOW}[*] Resolving live subdomains...${NC}"

> "$OUTPUT_DIR/live_subdomains.txt"

while read -r subdomain; do
    IP=$(dig +short A "$subdomain" 2>/dev/null | head -1)
    if [ -n "$IP" ]; then
        echo "$subdomain,$IP" >> "$OUTPUT_DIR/live_subdomains.txt"
    fi
done < "$OUTPUT_DIR/all_subdomains.txt"

LIVE=$(wc -l < "$OUTPUT_DIR/live_subdomains.txt" 2>/dev/null || echo "0")
echo -e "${GREEN}[+]${NC} Live subdomains: $LIVE"

# ============================================
# Categorize Subdomains
# ============================================
echo ""
echo -e "${YELLOW}[*] Categorizing interesting subdomains...${NC}"

echo "=== Potentially Interesting ===" > "$OUTPUT_DIR/interesting.txt"
grep -iE "dev|stage|stg|test|uat|admin|panel|api|vpn|mail|ftp|ssh|git|jenkins|jira|confluence|kibana|grafana|elastic|mongo|mysql|postgres|redis|docker|k8s|kubernetes|aws|azure|gcp|internal|intranet|corp|backup|old|legacy|beta|alpha|demo|sandbox" "$OUTPUT_DIR/all_subdomains.txt" >> "$OUTPUT_DIR/interesting.txt" 2>/dev/null || true

INTERESTING=$(grep -c "." "$OUTPUT_DIR/interesting.txt" 2>/dev/null || echo "0")
echo -e "${GREEN}[+]${NC} Interesting subdomains: $INTERESTING"

# ============================================
# Summary
# ============================================
echo ""
echo "╔════════════════════════════════════════╗"
echo "║              Summary                   ║"
echo "╚════════════════════════════════════════╝"
echo ""
echo "Total subdomains found: $TOTAL"
echo "Live subdomains: $LIVE"
echo "Interesting subdomains: $INTERESTING"
echo ""
echo "Files created in $OUTPUT_DIR/:"
ls -la "$OUTPUT_DIR/"
echo ""
echo "--- Interesting Subdomains ---"
head -20 "$OUTPUT_DIR/interesting.txt"
echo ""
echo -e "${GREEN}[+]${NC} Done!"
