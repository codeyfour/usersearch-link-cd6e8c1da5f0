# Task 10: Third-Party Relationships

## Introduction

Organizations rely on third-party vendors, partners, and service providers. These relationships can expose the target through supply chain vulnerabilities, shared infrastructure, or data exchange.

## Objective

Map the target organization's third-party ecosystem including vendors, partners, integrations, and service providers.

## Task

Identify and document at least 10 third-party relationships and assess potential attack vectors through these connections.

---

## Techniques

### 1. Website Analysis

```
Check company website for:
- Partners page
- Integrations page
- "Powered by" statements
- Footer logos
- Customer testimonials
- Case studies
```

### 2. Technology Stack Detection

```bash
# Wappalyzer (browser extension)
# BuiltWith
https://builtwith.com/example.com

# WhatWeb
whatweb example.com

# Look for:
- Analytics (Google Analytics, Mixpanel)
- Marketing (HubSpot, Marketo)
- Support (Zendesk, Intercom)
- Payment (Stripe, PayPal)
- CDN (Cloudflare, Akamai)
```

### 3. DNS/Email Providers

```bash
# MX Records reveal email provider
dig MX example.com

# SPF records show authorized senders
dig TXT example.com | grep spf

# Common indicators:
# include:_spf.google.com = Google Workspace
# include:spf.protection.outlook.com = Microsoft 365
```

### 4. SSL Certificate Analysis

```bash
# Check certificate chain
echo | openssl s_client -connect example.com:443 2>/dev/null | \
  openssl x509 -noout -text | grep -A2 "Issuer"

# Certificate issuers reveal CA vendor
```

### 5. Job Postings Analysis

```
Job requirements reveal tools in use:
- "Experience with Salesforce required"
- "AWS certification preferred"
- "Familiarity with Okta SSO"
- "Knowledge of Datadog monitoring"
```

### 6. Privacy Policy & ToS

```
Check privacy policy for:
- Data processors listed
- Analytics providers
- Marketing partners
- Cloud providers
```

### 7. Integration Documentation

```
If target has API/integrations:
- Check documentation
- Partner directories
- App marketplaces
- Integration guides
```

---

## Hands-On Exercise

### Scenario

Map third-party relationships for **Asana.com**.

### Tasks

1. **Website Partners Page:**
   ```
   Visit: https://asana.com/partners
   
   Document:
   - Technology partners
   - Solution partners
   - Integration partners
   ```

2. **BuiltWith Analysis:**
   ```
   Visit: https://builtwith.com/asana.com
   
   Document:
   - Analytics tools
   - Marketing platforms
   - Infrastructure
   ```

3. **DNS/Email Analysis:**
   ```bash
   # Check MX records
   dig MX asana.com
   
   # Check SPF
   dig TXT asana.com | grep spf
   
   # Determine email provider
   ```

4. **Integration Marketplace:**
   ```
   Visit: https://asana.com/apps
   
   Document:
   - Popular integrations
   - Authentication providers
   - Data connectors
   ```

5. **Job Postings:**
   ```
   Search: Asana jobs site:linkedin.com
   
   Extract:
   - Tools mentioned
   - Technologies required
   - Vendor relationships
   ```

---

## Expected Output

### Third-Party Inventory

| Vendor | Category | Purpose | Risk Level |
|--------|----------|---------|------------|
| Google Cloud | Cloud | Infrastructure | High |
| Salesforce | CRM | Customer data | High |
| Stripe | Payment | Billing | High |
| Okta | Identity | SSO | High |
| Cloudflare | CDN | Security | Medium |
| Datadog | Monitoring | Observability | Medium |
| HubSpot | Marketing | Lead gen | Medium |
| Zendesk | Support | Tickets | Low |
| Google Analytics | Analytics | Tracking | Low |
| Intercom | Chat | Support | Low |

### Supply Chain Map

```
                    ┌─────────────────┐
                    │     TARGET      │
                    │   Organization  │
                    └────────┬────────┘
           ┌─────────────────┼─────────────────┐
           │                 │                 │
    ┌──────┴──────┐   ┌──────┴──────┐   ┌──────┴──────┐
    │    Cloud    │   │   Identity  │   │   Payment   │
    │   AWS/GCP   │   │    Okta     │   │   Stripe    │
    └─────────────┘   └─────────────┘   └─────────────┘
           │                 │
    ┌──────┴──────┐   ┌──────┴──────┐
    │     CDN     │   │   Email     │
    │ Cloudflare  │   │  Google WS  │
    └─────────────┘   └─────────────┘
```

### Attack Vector Analysis

```
Third-Party Risk Assessment:

1. Cloud Provider (AWS/GCP)
   - Misconfigurations
   - Credential theft
   - API key exposure
   
2. Identity Provider (Okta)
   - Credential stuffing
   - MFA bypass
   - Session hijacking
   
3. Email Provider (Google Workspace)
   - Phishing attacks
   - Account takeover
   - OAuth abuse
   
4. CDN (Cloudflare)
   - Origin IP discovery
   - Cache poisoning
   - Bypass techniques
   
5. Third-Party Scripts
   - Supply chain attacks
   - Data exfiltration
   - Malware injection
```

---

## Automation Script

```bash
#!/bin/bash
# third_party_recon.sh

DOMAIN=$1

echo "=== Third-Party Reconnaissance ==="
echo "Target: $DOMAIN"
echo ""

# DNS Analysis
echo "[*] Email Provider (MX):"
dig MX $DOMAIN +short

echo ""
echo "[*] SPF Record:"
dig TXT $DOMAIN +short | grep spf

echo ""
echo "[*] DMARC Record:"
dig TXT _dmarc.$DOMAIN +short

echo ""
echo "[*] Check these URLs:"
echo "    BuiltWith: https://builtwith.com/$DOMAIN"
echo "    Wappalyzer: Install browser extension"
echo "    Partners: https://$DOMAIN/partners"
echo "    Integrations: https://$DOMAIN/integrations"
```

---

## Third-Party Categories

### Infrastructure
- Cloud providers (AWS, Azure, GCP)
- CDN (Cloudflare, Akamai, Fastly)
- DNS (Route53, Cloudflare, DNSimple)
- Hosting (Vercel, Netlify, Heroku)

### Identity & Access
- SSO (Okta, Auth0, OneLogin)
- MFA (Duo, RSA, YubiKey)
- Password managers (1Password, LastPass)

### Business Applications
- CRM (Salesforce, HubSpot)
- ERP (SAP, Oracle, NetSuite)
- HR (Workday, BambooHR)
- Collaboration (Slack, Microsoft Teams)

### Development
- Source control (GitHub, GitLab)
- CI/CD (Jenkins, CircleCI, GitHub Actions)
- Monitoring (Datadog, New Relic, PagerDuty)

---

## Deliverables

1. Third-party vendor inventory
2. Technology stack summary
3. Supply chain diagram
4. Risk assessment per vendor
5. Potential attack vectors
6. Recommended investigation targets

---

## Tools

| Tool | Purpose |
|------|---------|
| BuiltWith | Technology detection |
| Wappalyzer | Web technology profiler |
| dig | DNS analysis |
| whatweb | Website fingerprinting |
| Shodan | Infrastructure discovery |
| SecurityTrails | DNS/IP history |
