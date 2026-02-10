# OSINT Lab Setup Guide

## Overview

This module requires minimal setup as OSINT primarily uses public data sources. The main requirement is a Linux system (Kali recommended) with OSINT tools installed.

---

## Option 1: Kali Linux (Recommended)

Kali Linux comes pre-installed with most OSINT tools.

### Download

1. Visit: **https://www.kali.org/get-kali/**
2. Choose **Virtual Machines** for VirtualBox/VMware
3. Download the **64-bit (AMD64)** version
4. Extract and import into your hypervisor

### Pre-installed Tools

- theHarvester
- Maltego
- Recon-ng
- whois
- dig/nslookup
- nmap
- exiftool

### Additional Tools to Install

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install additional OSINT tools
sudo apt install -y \
    subfinder \
    amass \
    whatweb \
    eyewitness \
    photon

# Install Python tools
pip3 install \
    holehe \
    sherlock-project \
    h8mail \
    socialscan
```

---

## Option 2: Any Linux Distribution

If not using Kali, install tools manually.

### Ubuntu/Debian Setup

```bash
#!/bin/bash
# install_osint_tools.sh

# Update system
sudo apt update && sudo apt upgrade -y

# Basic tools
sudo apt install -y \
    whois \
    dnsutils \
    nmap \
    curl \
    wget \
    jq \
    git \
    python3 \
    python3-pip \
    golang-go \
    exiftool

# theHarvester
sudo apt install -y theharvester

# WhatWeb
sudo apt install -y whatweb

# Go tools path
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin
echo 'export GOPATH=$HOME/go' >> ~/.bashrc
echo 'export PATH=$PATH:$GOPATH/bin' >> ~/.bashrc

# Subfinder
go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest

# Amass
go install -v github.com/owasp-amass/amass/v4/...@master

# httpx
go install -v github.com/projectdiscovery/httpx/cmd/httpx@latest

# Assetfinder
go install -v github.com/tomnomnom/assetfinder@latest

# Python tools
pip3 install --user \
    holehe \
    sherlock-project \
    h8mail \
    socialscan \
    dnspython

# Sherlock
git clone https://github.com/sherlock-project/sherlock.git ~/tools/sherlock
pip3 install -r ~/tools/sherlock/requirements.txt

echo "[+] OSINT tools installed!"
```

---

## Option 3: Windows with WSL2

### Install WSL2

```powershell
# PowerShell as Administrator
wsl --install -d kali-linux
```

### After Installation

```bash
# Update Kali WSL
sudo apt update && sudo apt upgrade -y

# Install OSINT tools as shown above
```

---

## Browser Extensions

Install these in Chrome/Firefox:

| Extension | Purpose |
|-----------|---------|
| **Wappalyzer** | Technology detection |
| **BuiltWith** | Website profiling |
| **Hunter** | Email finding |
| **Shodan** | Device search |
| **Wayback Machine** | Historical pages |

---

## API Keys (Optional but Recommended)

Some tools work better with API keys:

### Create Accounts

| Service | URL | Free Tier |
|---------|-----|-----------|
| Shodan | https://account.shodan.io/register | Limited queries |
| Hunter.io | https://hunter.io/users/sign_up | 25 searches/month |
| SecurityTrails | https://securitytrails.com/app/signup | 50 queries/month |
| VirusTotal | https://www.virustotal.com/gui/join-us | Limited API |
| Censys | https://censys.io/register | 250 queries/month |

### Configure API Keys

```bash
# Create config directory
mkdir -p ~/.config/osint

# theHarvester API keys
cat > ~/.config/osint/api_keys.txt << 'EOF'
SHODAN_API_KEY=your_key_here
HUNTER_API_KEY=your_key_here
SECURITYTRAILS_API_KEY=your_key_here
EOF

# Source in bashrc
echo 'source ~/.config/osint/api_keys.txt' >> ~/.bashrc
```

### Tool-Specific Configuration

**Subfinder:**
```bash
mkdir -p ~/.config/subfinder
cat > ~/.config/subfinder/provider-config.yaml << 'EOF'
securitytrails: [your_api_key]
shodan: [your_api_key]
virustotal: [your_api_key]
EOF
```

**Amass:**
```bash
mkdir -p ~/.config/amass
cat > ~/.config/amass/config.ini << 'EOF'
[data_sources]
[data_sources.Shodan]
apikey = your_key_here

[data_sources.SecurityTrails]
apikey = your_key_here
EOF
```

---

## Verification

Run this script to verify installation:

```bash
#!/bin/bash
# verify_osint_tools.sh

echo "=== OSINT Tools Verification ==="
echo ""

tools=(
    "whois"
    "dig"
    "nmap"
    "curl"
    "jq"
    "theHarvester"
    "subfinder"
    "amass"
    "whatweb"
    "sherlock"
    "holehe"
    "exiftool"
)

for tool in "${tools[@]}"; do
    if command -v "$tool" &> /dev/null; then
        echo "[✓] $tool installed"
    else
        echo "[✗] $tool NOT found"
    fi
done

echo ""
echo "=== Python Packages ==="
pip3 list 2>/dev/null | grep -iE "holehe|sherlock|h8mail|socialscan" || echo "Check Python packages"

echo ""
echo "=== Go Tools ==="
ls ~/go/bin/ 2>/dev/null || echo "No Go tools found"
```

---

## Practice Targets

Use these for safe practice:

### Your Own Infrastructure
- Personal domains
- Test environments
- Authorized assets

### CTF Platforms
- HackTheBox OSINT challenges
- TryHackMe OSINT rooms (for learning)
- PicoCTF

### Public Companies (Passive Only)
- Practice passive OSINT on public companies
- Do NOT interact with their systems
- Do NOT test credentials

### Intentionally Vulnerable
- DVWA (local install)
- Metasploitable (local VM)
- VulnHub machines

---

## Legal Reminder

⚠️ **Before any OSINT activity:**

1. ✅ Only target authorized systems
2. ✅ Stay passive (no active scanning without permission)
3. ✅ Document all findings
4. ✅ Respect privacy laws (GDPR, etc.)
5. ❌ Never access systems without authorization
6. ❌ Never use found credentials
7. ❌ Never harass or stalk individuals

---

## Troubleshooting

### Common Issues

**theHarvester rate limited:**
```bash
# Use different sources
theHarvester -d domain.com -b bing,duckduckgo
```

**Subfinder not finding subdomains:**
```bash
# Add API keys for better results
# Check ~/.config/subfinder/provider-config.yaml
```

**Go tools not in PATH:**
```bash
export PATH=$PATH:$(go env GOPATH)/bin
echo 'export PATH=$PATH:$(go env GOPATH)/bin' >> ~/.bashrc
```

**Permission denied on scripts:**
```bash
chmod +x script.sh
```

---

## Quick Start Checklist

- [ ] Kali Linux or Ubuntu VM ready
- [ ] Basic tools installed (whois, dig, curl)
- [ ] theHarvester working
- [ ] Subfinder/Amass installed
- [ ] Browser extensions installed
- [ ] API keys configured (optional)
- [ ] Verification script passes
- [ ] Legal authorization obtained for targets
