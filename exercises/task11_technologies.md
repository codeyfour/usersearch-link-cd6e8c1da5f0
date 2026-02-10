# Task 11: Technologies in Use

## Introduction

Understanding the target's technology stack reveals potential vulnerabilities, default configurations, and attack vectors. Technology fingerprinting helps focus exploitation efforts on known weaknesses.

## Objective

Identify and document all technologies, frameworks, and tools used by the target organization.

## Task

Create a comprehensive technology profile including web technologies, infrastructure, security tools, and development stack.

---

## Techniques

### 1. Web Technology Detection

```bash
# WhatWeb
whatweb example.com -v

# httpx with tech detection
httpx -u example.com -tech-detect

# Webanalyze
webanalyze -host example.com
```

### 2. Browser Extensions

```
Wappalyzer:
- Install in Chrome/Firefox
- Visit target website
- View detected technologies

BuiltWith:
- Similar functionality
- More detailed reports
```

### 3. HTTP Headers Analysis

```bash
# Check response headers
curl -I https://example.com

# Look for:
# - Server: nginx/1.18.0
# - X-Powered-By: PHP/7.4
# - X-AspNet-Version: 4.0
# - X-Generator: Drupal
```

### 4. Source Code Analysis

```
View page source for:
- JavaScript libraries
- CSS frameworks
- Meta generator tags
- Comments revealing tech
- Version numbers
```

### 5. Shodan/Censys

```
Shodan:
hostname:example.com
org:"Company Name"

Censys:
parsed.names: example.com

Reveals:
- Server software
- Open ports
- SSL configuration
- Banner information
```

### 6. Error Pages

```bash
# Trigger errors to reveal technology
curl https://example.com/nonexistent_page_12345
curl https://example.com/test.php
curl https://example.com/test.asp
curl https://example.com/.git/config

# Error messages often reveal:
# - Web server type
# - Programming language
# - Framework version
```

---

## Hands-On Exercise

### Scenario

Fingerprint technologies used by **Atlassian.com**.

### Tasks

1. **WhatWeb Scan:**
   ```bash
   whatweb atlassian.com -v
   whatweb www.atlassian.com -v
   ```

2. **HTTP Headers:**
   ```bash
   curl -I https://www.atlassian.com
   curl -I https://www.atlassian.com -H "Accept: application/json"
   ```

3. **Wappalyzer Analysis:**
   ```
   Install Wappalyzer extension
   Visit: https://www.atlassian.com
   
   Document all detected technologies
   ```

4. **Shodan Search:**
   ```
   Visit: https://www.shodan.io/
   Search: hostname:atlassian.com
   
   Document:
   - Open ports
   - Server versions
   - SSL info
   ```

5. **BuiltWith Report:**
   ```
   Visit: https://builtwith.com/atlassian.com
   
   Review:
   - Analytics
   - Frameworks
   - CDN
   - Hosting
   ```

6. **Source Code Review:**
   ```
   View source of main page
   
   Look for:
   - Script tags (libraries)
   - Meta tags
   - Comments
   - Framework indicators
   ```

---

## Expected Output

### Technology Profile

| Category | Technology | Version | Notes |
|----------|------------|---------|-------|
| **Web Server** | Nginx | 1.x | CDN layer |
| **CDN** | Cloudflare | - | DDoS protection |
| **Frontend** | React | 18.x | SPA framework |
| **CSS** | Tailwind | 3.x | Utility-first |
| **Analytics** | Google Analytics | GA4 | Tracking |
| **Marketing** | Marketo | - | Lead capture |
| **CMS** | Custom | - | Headless |
| **Language** | Node.js | - | Backend hint |

### Infrastructure

```
Web Layer:
- Cloudflare CDN
- Nginx reverse proxy
- React frontend

Application Layer:
- Node.js / Java backends
- Microservices architecture

Data Layer:
- PostgreSQL (likely)
- Redis caching

Security:
- Cloudflare WAF
- Custom security headers
```

### Version Information

| Component | Version | CVE Count | Risk |
|-----------|---------|-----------|------|
| Nginx | 1.21.x | 3 | Low |
| React | 18.2 | 0 | Low |
| Node.js | 18.x | 5 | Medium |
| jQuery | 3.6.0 | 0 | Low |

---

## Vulnerability Research

```bash
# Once technologies identified, search for CVEs
searchsploit nginx 1.21
searchsploit react

# CVE databases
https://cve.mitre.org/
https://nvd.nist.gov/

# Exploit databases
https://www.exploit-db.com/
```

---

## Automation Script

```bash
#!/bin/bash
# tech_fingerprint.sh

DOMAIN=$1

echo "=== Technology Fingerprinting ==="
echo "Target: $DOMAIN"
echo ""

# HTTP Headers
echo "[*] HTTP Headers:"
curl -sI https://$DOMAIN | grep -iE "server|x-powered|x-aspnet|x-generator"

echo ""
echo "[*] WhatWeb Scan:"
whatweb $DOMAIN 2>/dev/null

echo ""
echo "[*] Quick Port Scan:"
nmap -sV -T4 --top-ports 20 $DOMAIN 2>/dev/null | grep open

echo ""
echo "[*] Online Resources:"
echo "    Shodan: https://www.shodan.io/search?query=hostname:$DOMAIN"
echo "    BuiltWith: https://builtwith.com/$DOMAIN"
echo "    Censys: https://search.censys.io/hosts?q=$DOMAIN"
```

---

## Technology Categories

### Frontend
- Frameworks: React, Angular, Vue, Svelte
- CSS: Bootstrap, Tailwind, Bulma
- JavaScript: jQuery, Lodash
- Bundlers: Webpack, Vite

### Backend
- Languages: PHP, Python, Ruby, Java, Node.js, Go
- Frameworks: Django, Rails, Spring, Express
- CMS: WordPress, Drupal, Joomla

### Infrastructure
- Web servers: Nginx, Apache, IIS
- CDN: Cloudflare, Akamai, Fastly
- Cloud: AWS, Azure, GCP
- Containers: Docker, Kubernetes

### Security
- WAF: Cloudflare, AWS WAF, ModSecurity
- Auth: OAuth, SAML, JWT
- SSL: Let's Encrypt, DigiCert

---

## Deliverables

1. Complete technology stack inventory
2. Version numbers where identifiable
3. Infrastructure diagram
4. Known vulnerabilities per technology
5. Recommended attack vectors
6. Security controls identified

---

## Tools

| Tool | Purpose |
|------|---------|
| WhatWeb | Web fingerprinting |
| Wappalyzer | Browser-based detection |
| BuiltWith | Comprehensive profiling |
| Shodan | Internet-wide scanning |
| Censys | Certificate/host search |
| Nmap | Service version detection |
