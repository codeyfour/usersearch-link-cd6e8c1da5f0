# 0x11 - Open Source Intelligence (OSINT)

## Overview

This module covers the OSINT phase of a security assessment. Strong OSINT skills are essential for penetration testers and red teamers. They can often lead to information crucial to the success of the engagement, such as a foothold into the target network.

**Difficulty:** Hard

**Prerequisites:**
- Working knowledge of Linux command line
- Understanding of information security fundamentals

---

## Learning Objectives

By the end of this module, you will be able to:

- Understand Open Source Intelligence gathering methodology
- Gather information about a target company
- Gather information about target personnel
- Leverage business and social networks
- Use leak/breach data effectively
- Identify technologies and infrastructure in use

---

## Module Structure

| Section | Topics | Exercises |
|---------|--------|-----------|
| **OSINT Methodology** | Framework, Tools, Ethics | - |
| **Business Investigation** | Company recon | 6 exercises |
| **Domain Information** | DNS, Infrastructure | 5 exercises |
| **Technologies & Leaks** | Tech stack, Breaches | 2 exercises |

---

## Exercises Summary

### Business Investigation

| # | Exercise | Focus |
|---|----------|-------|
| 0 | Locations | Physical locations, offices, facilities |
| 1 | Staff | Employees, roles, org chart |
| 2 | Contact Information | Emails, phones, addresses |
| 3 | Business Records | Financial, legal, corporate filings |
| 4 | Services | Products, offerings, partners |
| 5 | Social Networks | LinkedIn, Twitter, Facebook presence |

### Domain Information

| # | Exercise | Focus |
|---|----------|-------|
| 6 | Public Domain Records | WHOIS, registrar info |
| 7 | Domain Structure | Subdomains, DNS records |
| 8 | Cloud Storage | S3 buckets, Azure blobs, exposed storage |
| 9 | Email Addresses | Email harvesting, format discovery |
| 10 | Third Parties | Vendors, partners, integrations |

### Technologies & Leaks

| # | Exercise | Focus |
|---|----------|-------|
| 11 | Technologies in Use | Tech stack fingerprinting |
| 12 | Internal Leaks | Paste sites, code repos, documents |

### Hands-On Labs

| Lab | Tools | Focus |
|-----|-------|-------|
| Using OSINT Tools | SpiderFoot, Recon-ng | Automated OSINT scanning, module frameworks |

---

## Tools Reference

### Passive Reconnaissance

| Tool | Purpose |
|------|---------|
| `theHarvester` | Email, subdomain, name harvesting |
| `recon-ng` | OSINT framework |
| `Maltego` | Visual link analysis |
| `Shodan` | Internet-connected device search |
| `Censys` | Certificate and host search |
| `SpiderFoot` | Automated OSINT |

### Domain & DNS

| Tool | Purpose |
|------|---------|
| `whois` | Domain registration info |
| `dig` / `nslookup` | DNS queries |
| `subfinder` | Subdomain enumeration |
| `amass` | Attack surface mapping |
| `dnsrecon` | DNS enumeration |

### Social & People

| Tool | Purpose |
|------|---------|
| `linkedin2username` | Generate usernames from LinkedIn |
| `sherlock` | Social media username search |
| `holehe` | Email account checker |
| `GHunt` | Google account investigation |

### Leak & Breach

| Tool | Purpose |
|------|---------|
| `h8mail` | Email breach checking |
| `pwndb` | Leaked credentials search |
| `dehashed` | Breach database search |

---

## Lab Environment

No special lab required. Most exercises use:
- Kali Linux (with pre-installed tools)
- Web browser
- Internet access

**Target for Practice:** Use authorized targets only (your own domains or CTF platforms)

---

## Legal & Ethical Considerations

⚠️ **Important:**
- Only perform OSINT on authorized targets
- Respect privacy and data protection laws
- Document all findings professionally
- Never access systems without permission
- OSINT is passive - do not interact with target systems

---

## Resources

- [OSINT Framework](https://osintframework.com/)
- [IntelTechniques](https://inteltechniques.com/)
- [Shodan](https://www.shodan.io/)
- [SecurityTrails](https://securitytrails.com/)
- [Have I Been Pwned](https://haveibeenpwned.com/)
