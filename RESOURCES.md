# OSINT Resources & References

## Online Frameworks

| Resource | URL | Description |
|----------|-----|-------------|
| OSINT Framework | https://osintframework.com/ | Comprehensive tool directory |
| IntelTechniques | https://inteltechniques.com/tools/ | OSINT tools by Michael Bazzell |
| Awesome OSINT | https://github.com/jivoi/awesome-osint | Curated OSINT resources |
| OSINT.SH | https://osint.sh/ | Multi-purpose OSINT tools |

---

## Search Engines

### General

| Tool | URL | Purpose |
|------|-----|---------|
| Google | https://google.com | Advanced dorking |
| Bing | https://bing.com | Alternative results |
| DuckDuckGo | https://duckduckgo.com | Privacy-focused |
| Yandex | https://yandex.com | Russian search engine |

### Specialized

| Tool | URL | Purpose |
|------|-----|---------|
| Shodan | https://shodan.io | IoT/device search |
| Censys | https://censys.io | Certificate search |
| ZoomEye | https://zoomeye.org | Chinese device search |
| Onyphe | https://onyphe.io | Threat intelligence |
| BinaryEdge | https://binaryedge.io | Attack surface |
| GreyNoise | https://greynoise.io | Internet noise |

---

## Domain & DNS

| Tool | URL | Purpose |
|------|-----|---------|
| SecurityTrails | https://securitytrails.com | DNS history |
| ViewDNS.info | https://viewdns.info | DNS tools |
| DNSDumpster | https://dnsdumpster.com | DNS recon |
| crt.sh | https://crt.sh | Certificate transparency |
| Sublist3r | https://github.com/aboul3la/Sublist3r | Subdomain enumeration |
| RapidDNS | https://rapiddns.io | DNS database |

---

## Email & People

| Tool | URL | Purpose |
|------|-----|---------|
| Hunter.io | https://hunter.io | Email finder |
| Phonebook.cz | https://phonebook.cz | Email/domain search |
| EmailHippo | https://tools.emailhippo.com | Email verification |
| Voilanorbert | https://www.voilanorbert.com | Email finder |
| Clearbit | https://clearbit.com | Email enrichment |
| That's Them | https://thatsthem.com | People search |
| Pipl | https://pipl.com | People search |
| UserSearch | https://usersearch.com/ | Professional username, email and phone research across public and premium data in one platform. Some username searches need no account; full access requires an approved professional account (18+), and premium data is paid. |

---

## Social Media

| Tool | URL | Purpose |
|------|-----|---------|
| LinkedIn | https://linkedin.com | Professional network |
| Twitter Advanced | https://twitter.com/search-advanced | Tweet search |
| Social Searcher | https://social-searcher.com | Social media search |
| Namechk | https://namechk.com | Username availability |
| KnowEm | https://knowem.com | Username search |
| Social Blade | https://socialblade.com | Social stats |

---

## Code & Leaks

| Tool | URL | Purpose |
|------|-----|---------|
| GitHub | https://github.com | Code repositories |
| GitLab | https://gitlab.com | Code repositories |
| Pastebin | https://pastebin.com | Paste site |
| Ghostbin | https://ghostbin.co | Paste site |
| PSBDMP | https://psbdmp.ws | Pastebin dumps |
| Have I Been Pwned | https://haveibeenpwned.com | Breach checking |
| DeHashed | https://dehashed.com | Breach search |
| IntelX | https://intelx.io | Intelligence search |

---

## Business Records

| Tool | URL | Purpose |
|------|-----|---------|
| SEC EDGAR | https://sec.gov/edgar | US company filings |
| OpenCorporates | https://opencorporates.com | Corporate data |
| Crunchbase | https://crunchbase.com | Startup data |
| Glassdoor | https://glassdoor.com | Company reviews |
| Owler | https://owler.com | Company insights |

---

## Technology Detection

| Tool | URL | Purpose |
|------|-----|---------|
| BuiltWith | https://builtwith.com | Technology profiling |
| Wappalyzer | https://wappalyzer.com | Tech detection |
| W3Techs | https://w3techs.com | Web technologies |
| Netcraft | https://netcraft.com | Site report |
| WhatCMS | https://whatcms.org | CMS detection |

---

## Archives & Cache

| Tool | URL | Purpose |
|------|-----|---------|
| Wayback Machine | https://archive.org | Historical pages |
| Google Cache | cache:example.com | Cached pages |
| CachedView | https://cachedview.com | Cache finder |
| Archive.today | https://archive.today | Page archiving |

---

## Image & Metadata

| Tool | URL | Purpose |
|------|-----|---------|
| TinEye | https://tineye.com | Reverse image search |
| Google Images | https://images.google.com | Image search |
| Yandex Images | https://yandex.com/images | Reverse image |
| FotoForensics | https://fotoforensics.com | Image analysis |
| Jeffrey's Exif | http://exif.regex.info | Exif viewer |

---

## Geolocation

| Tool | URL | Purpose |
|------|-----|---------|
| Google Maps | https://maps.google.com | Location research |
| Google Earth | https://earth.google.com | Satellite imagery |
| Mapillary | https://mapillary.com | Street-level imagery |
| SunCalc | https://suncalc.org | Sun position |
| GeoGuessr | https://geoguessr.com | Geolocation practice |

---

## Command Line Tools

### Installation

```bash
# Kali Linux
sudo apt install -y \
    theharvester \
    maltego \
    recon-ng \
    spiderfoot \
    amass

# Python tools
pip3 install \
    holehe \
    sherlock-project \
    h8mail \
    maigret \
    socialscan \
    photon-scanner

# Go tools
go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install github.com/projectdiscovery/httpx/cmd/httpx@latest
go install github.com/tomnomnom/assetfinder@latest
go install github.com/sensepost/gowitness@latest
```

---

## Books

| Title | Author | Focus |
|-------|--------|-------|
| Open Source Intelligence Techniques | Michael Bazzell | Comprehensive OSINT |
| The Art of Intrusion | Kevin Mitnick | Social engineering |
| Hiding from the Internet | Michael Bazzell | Privacy/OPSEC |
| Social Engineering: The Art of Human Hacking | Christopher Hadnagy | SE techniques |

---

## Training & Courses

| Course | Provider | Level |
|--------|----------|-------|
| OSINT Fundamentals | TCM Security | Beginner |
| Advanced OSINT | SANS SEC487 | Advanced |
| OSINT for Pentesters | HackTheBox | Intermediate |
| IntelTechniques Training | inteltechniques.com | All levels |

---

## Podcasts & Videos

| Name | Platform | Topic |
|------|----------|-------|
| OSINT Curious | YouTube/Podcast | Weekly OSINT |
| The Privacy, Security, & OSINT Show | Podcast | Privacy/OSINT |
| David Bombal | YouTube | Cybersecurity |
| NetworkChuck | YouTube | IT/Security |

---

## Cheat Sheets

### Google Dorking

```
site:example.com                    # Limit to domain
inurl:admin                         # URL contains
intitle:"index of"                  # Title contains
filetype:pdf                        # File type
"password" OR "passwd"              # Keywords
-www                                # Exclude www
cache:example.com                   # Cached version
related:example.com                 # Similar sites
```

### Common Patterns

```
# Email discovery
"@example.com" site:linkedin.com
"@example.com" filetype:pdf

# Exposed files
site:example.com filetype:xlsx
site:example.com filetype:sql
site:example.com filetype:bak

# Admin panels
site:example.com inurl:admin
site:example.com inurl:login
site:example.com intitle:"dashboard"

# Exposed credentials
site:pastebin.com "example.com"
site:github.com "example.com" password
```

---

## Legal Resources

| Resource | URL | Description |
|----------|-----|-------------|
| Computer Fraud and Abuse Act | DOJ | US computer crime law |
| GDPR | gdpr.eu | EU privacy regulation |
| CFAA FAQ | EFF | Legal guidance |
| Bug Bounty Programs | HackerOne | Legal hacking |
