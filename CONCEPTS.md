# OSINT Concepts & Methodology

## 1. What is OSINT?

**Open Source Intelligence (OSINT)** is the collection and analysis of information gathered from publicly available sources. In penetration testing and red teaming, OSINT provides crucial intelligence about targets without direct interaction with their systems.

### OSINT Sources

```
┌─────────────────────────────────────────────────────────────────┐
│                      OSINT Sources                               │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │
│  │   Public     │  │   Social     │  │  Technical   │           │
│  │   Records    │  │   Media      │  │   Data       │           │
│  ├──────────────┤  ├──────────────┤  ├──────────────┤           │
│  │ - WHOIS      │  │ - LinkedIn   │  │ - DNS        │           │
│  │ - Court docs │  │ - Twitter    │  │ - SSL Certs  │           │
│  │ - SEC filings│  │ - Facebook   │  │ - Shodan     │           │
│  │ - Patents    │  │ - GitHub     │  │ - BGP        │           │
│  │ - News       │  │ - Forums     │  │ - Netblocks  │           │
│  └──────────────┘  └──────────────┘  └──────────────┘           │
│                                                                  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │
│  │   Leaked     │  │   Archives   │  │   Dark Web   │           │
│  │   Data       │  │              │  │              │           │
│  ├──────────────┤  ├──────────────┤  ├──────────────┤           │
│  │ - Breaches   │  │ - Wayback    │  │ - Paste sites│           │
│  │ - Paste sites│  │ - Cached     │  │ - Forums     │           │
│  │ - Code repos │  │ - Screenshots│  │ - Markets    │           │
│  └──────────────┘  └──────────────┘  └──────────────┘           │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 2. OSINT Methodology

### The OSINT Cycle

```
    ┌─────────────┐
    │  Planning   │
    │  & Direction│
    └──────┬──────┘
           │
           ▼
    ┌─────────────┐
    │ Collection  │◄──────────────┐
    └──────┬──────┘               │
           │                      │
           ▼                      │
    ┌─────────────┐               │
    │ Processing  │               │
    └──────┬──────┘               │
           │                      │
           ▼                      │
    ┌─────────────┐               │
    │  Analysis   │───────────────┘
    └──────┬──────┘     (iterate)
           │
           ▼
    ┌─────────────┐
    │Dissemination│
    └─────────────┘
```

### Phase 1: Planning & Direction

Define objectives:
- What information do we need?
- What is the scope?
- What are the constraints (legal, ethical)?
- What tools will we use?

### Phase 2: Collection

Gather raw data from sources:
- Passive collection (no target interaction)
- Semi-passive (limited interaction)
- Active (direct queries - careful!)

### Phase 3: Processing

Organize and format data:
- Remove duplicates
- Validate information
- Categorize findings
- Create structured datasets

### Phase 4: Analysis

Extract intelligence:
- Identify patterns
- Correlate data points
- Assess reliability
- Draw conclusions

### Phase 5: Dissemination

Report findings:
- Create actionable intelligence
- Document sources
- Provide recommendations

---

## 3. Business Investigation

### 3.1 Organization Structure

**Goal:** Understand company hierarchy, departments, and decision-makers.

**Sources:**
- Company website (About Us, Leadership)
- LinkedIn company page
- SEC filings (10-K, proxy statements)
- Press releases
- Crunchbase, Bloomberg

**Key Information:**
- Executives and board members
- Department structure
- Number of employees
- Subsidiaries and acquisitions

### 3.2 Locations

**Goal:** Identify physical presence.

**Sources:**
- Company website (Contact, Locations)
- Google Maps / Street View
- Job postings (office locations)
- Business registrations
- LinkedIn employee locations

**Key Information:**
- Headquarters address
- Branch offices
- Data centers
- Remote facilities

### 3.3 Staff / Personnel

**Goal:** Identify employees, especially IT/Security staff.

**Sources:**
- LinkedIn
- Company website team pages
- Conference speaker lists
- GitHub contributors
- Academic papers

**Key Information:**
- Names and job titles
- Email format (first.last@company.com)
- Technical skills
- Previous employers

### 3.4 Contact Information

**Goal:** Gather communication channels.

**Sources:**
- Company website
- WHOIS records
- Support pages
- Job postings
- Social media

**Key Information:**
- Email addresses
- Phone numbers
- Physical addresses
- Support channels

### 3.5 Business Records

**Goal:** Understand financial and legal status.

**Sources:**
- SEC EDGAR (public companies)
- State business registrations
- Court records (PACER)
- Patent databases
- Trademark filings

**Key Information:**
- Corporate filings
- Financial reports
- Legal disputes
- Intellectual property

### 3.6 Services & Products

**Goal:** Understand what the company does.

**Sources:**
- Company website
- Product documentation
- API documentation
- Customer reviews
- Industry reports

**Key Information:**
- Product offerings
- Technology stack hints
- Partner integrations
- Customer base

### 3.7 Social Networks

**Goal:** Map social media presence.

**Platforms:**
- LinkedIn (company + employees)
- Twitter/X
- Facebook
- Instagram
- YouTube
- GitHub

**Key Information:**
- Official accounts
- Employee accounts
- Posted content (may leak info)
- Connections and followers

---

## 4. Domain Information

### 4.1 Public Domain Records

**WHOIS Information:**
```bash
whois example.com
```

**Data Points:**
- Registrar
- Registration/expiration dates
- Nameservers
- Registrant contact (if not private)

### 4.2 DNS Records

**Record Types:**
```bash
# All records
dig example.com ANY

# Specific records
dig example.com A      # IPv4
dig example.com AAAA   # IPv6
dig example.com MX     # Mail servers
dig example.com NS     # Nameservers
dig example.com TXT    # Text records (SPF, DKIM)
dig example.com CNAME  # Aliases
```

### 4.3 Subdomain Enumeration

**Methods:**
1. Certificate Transparency logs
2. DNS brute forcing
3. Search engine dorking
4. Passive DNS databases

**Tools:**
```bash
# Subfinder
subfinder -d example.com

# Amass
amass enum -passive -d example.com

# crt.sh (Certificate Transparency)
curl -s "https://crt.sh/?q=%.example.com&output=json" | jq
```

### 4.4 Infrastructure Mapping

**Identify:**
- IP ranges (ASN lookup)
- Hosting providers
- CDN usage
- Load balancers
- WAF presence

**Tools:**
```bash
# ASN lookup
whois -h whois.radb.net -- '-i origin AS12345'

# BGP info
curl https://api.bgpview.io/asn/12345/prefixes
```

---

## 5. Cloud Storage Discovery

### 5.1 AWS S3 Buckets

**Naming Patterns:**
```
company-name
company-backup
company-dev
company-prod
company-assets
```

**Tools:**
```bash
# Check if bucket exists
aws s3 ls s3://company-name --no-sign-request

# GrayhatWarfare
https://buckets.grayhatwarfare.com/
```

### 5.2 Azure Blob Storage

**URL Pattern:**
```
https://companyname.blob.core.windows.net/
```

### 5.3 Google Cloud Storage

**URL Pattern:**
```
https://storage.googleapis.com/company-name/
```

---

## 6. Email Address Discovery

### 6.1 Email Format Discovery

**Common Formats:**
```
john.smith@company.com
jsmith@company.com
johns@company.com
john_smith@company.com
john@company.com
```

**Tools:**
```bash
# theHarvester
theHarvester -d example.com -b all

# Hunter.io (web)
https://hunter.io/

# Phonebook.cz
https://phonebook.cz/
```

### 6.2 Email Verification

```bash
# Check if email exists (careful - may alert target)
holehe email@example.com
```

---

## 7. Technology Fingerprinting

### 7.1 Web Technologies

**Tools:**
```bash
# Wappalyzer (browser extension)
# BuiltWith
https://builtwith.com/

# WhatWeb
whatweb example.com

# Webanalyze
webanalyze -host example.com
```

**Identify:**
- CMS (WordPress, Drupal)
- Frameworks (React, Angular)
- Server software (Apache, Nginx)
- Programming languages
- Analytics tools

### 7.2 Network Infrastructure

**Shodan Queries:**
```
hostname:example.com
org:"Company Name"
ssl.cert.subject.cn:example.com
```

**Censys Queries:**
```
parsed.names: example.com
```

---

## 8. Leaked Information

### 8.1 Code Repositories

**GitHub Dorking:**
```
org:companyname password
org:companyname api_key
org:companyname secret
"example.com" password
filename:.env DB_PASSWORD
```

**Tools:**
```bash
# GitLeaks
gitleaks detect -r https://github.com/company/repo

# TruffleHog
trufflehog github --org=companyname
```

### 8.2 Paste Sites

**Sites to Check:**
- Pastebin
- GitHub Gists
- Ghostbin
- Hastebin

**Google Dork:**
```
site:pastebin.com "example.com"
site:pastebin.com "@example.com"
```

### 8.3 Breach Data

**Legal Resources:**
- Have I Been Pwned (https://haveibeenpwned.com/)
- DeHashed (https://dehashed.com/)
- IntelX (https://intelx.io/)

**Tool:**
```bash
h8mail -t target@example.com
```

---

## 9. Archives & Historical Data

### Wayback Machine

```bash
# Check historical snapshots
https://web.archive.org/web/*/example.com

# API access
curl "https://archive.org/wayback/available?url=example.com"
```

**Use Cases:**
- Old website versions
- Removed pages
- Historical employee info
- Old technologies

### Google Cache

```
cache:example.com
```

---

## 10. OSINT Tools Summary

### Command Line

| Tool | Install | Purpose |
|------|---------|---------|
| `theHarvester` | `apt install theharvester` | Email/subdomain harvesting |
| `recon-ng` | `apt install recon-ng` | OSINT framework |
| `subfinder` | `go install subfinder` | Subdomain enumeration |
| `amass` | `apt install amass` | Attack surface mapping |
| `sherlock` | `pip install sherlock` | Username search |
| `holehe` | `pip install holehe` | Email account check |
| `h8mail` | `pip install h8mail` | Breach checking |

### Web Resources

| Resource | URL | Purpose |
|----------|-----|---------|
| OSINT Framework | osintframework.com | Tool directory |
| Hunter.io | hunter.io | Email finder |
| Shodan | shodan.io | Device search |
| Censys | censys.io | Certificate search |
| SecurityTrails | securitytrails.com | DNS history |
| BuiltWith | builtwith.com | Technology lookup |
| Wayback Machine | archive.org | Historical pages |

---

## 11. Operational Security (OPSEC)

### Protect Your Identity

1. **Use VPN/Tor** for sensitive searches
2. **Burner accounts** for social media research
3. **Separate browser profiles** for OSINT work
4. **Don't log into personal accounts** during research
5. **Clear cookies/cache** regularly

### Avoid Detection

1. **Rate limit** your queries
2. **Use multiple sources** instead of hammering one
3. **Passive before active** techniques
4. **Respect robots.txt** (mostly)
5. **Document everything** for legal protection

---

## 12. Legal Considerations

### What's Legal

- Viewing public websites
- Searching public records
- Using search engines
- Checking breach databases (view only)
- Analyzing public social media

### Gray Area

- Automated scraping (check ToS)
- Creating fake accounts
- Contacting employees
- Using leaked data

### Illegal

- Accessing private systems
- Bypassing authentication
- Using stolen credentials
- Harassment or stalking
- Violating GDPR/privacy laws

**Always:** Get written authorization before OSINT on a specific target.
