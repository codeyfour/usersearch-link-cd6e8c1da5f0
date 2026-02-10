# Task 3: Business Records Investigation

## Introduction

Business records provide insights into a company's legal status, financial health, ownership structure, and regulatory compliance. This information helps understand the target's size, subsidiaries, and potential vulnerabilities in their business processes.

## Objective

Research and document the target organization's business records including corporate filings, financial information, legal cases, and regulatory compliance.

## Task

Gather business intelligence from public records to build a comprehensive profile of the target organization.

---

## Techniques

### 1. Corporate Filings

#### State Business Registrations

```
Sources:
- Secretary of State websites
- OpenCorporates (opencorporates.com)
- Bizapedia

Information found:
- Incorporation date
- Registered agent
- Officers/Directors
- Status (active/inactive)
- Address of record
```

#### OpenCorporates Search

```bash
# Web interface
https://opencorporates.com/companies?q=Company+Name

# API (if available)
curl "https://api.opencorporates.com/companies/search?q=company"
```

### 2. SEC Filings (Public Companies)

```
URL: https://www.sec.gov/cgi-bin/browse-edgar

Key Filings:
- 10-K: Annual report (comprehensive)
- 10-Q: Quarterly report
- 8-K: Current events
- DEF 14A: Proxy statement (executive info)
- S-1: IPO registration
```

#### Useful Sections in 10-K

```
- Business description
- Risk factors (security concerns!)
- Properties (locations)
- Legal proceedings
- Executive compensation
- Subsidiaries list
```

### 3. Court Records

#### Federal Courts (PACER)

```
URL: https://pacer.uscourts.gov/

Search for:
- Lawsuits
- Bankruptcy filings
- Patent disputes
- Employment cases
```

#### State Courts

```
Each state has its own system:
- Search: "[State] court records search"
- Look for civil/criminal cases
```

### 4. Patent & Trademark Search

```
USPTO Patent Search:
https://patft.uspto.gov/

USPTO Trademark Search:
https://www.uspto.gov/trademarks/search

Google Patents:
https://patents.google.com/
```

### 5. Financial Data

```
Sources:
- SEC EDGAR (10-K, 10-Q)
- Annual reports
- Crunchbase (funding)
- PitchBook
- Bloomberg

Information:
- Revenue
- Employees count
- Funding rounds
- Investors
- Acquisitions
```

### 6. Regulatory Filings

```
Industry-specific:
- FCC (telecom)
- FDA (pharma/medical)
- FAA (aviation)
- FERC (energy)
- State regulators
```

---

## Hands-On Exercise

### Scenario

Research business records for **Palo Alto Networks** (PANW).

### Tasks

1. **SEC EDGAR Search:**
   ```
   Visit: https://www.sec.gov/cgi-bin/browse-edgar?company=palo+alto+networks
   
   Download: Latest 10-K
   
   Extract:
   - Business description
   - Risk factors (security/cyber mentions)
   - Properties
   - Subsidiaries
   ```

2. **OpenCorporates Search:**
   ```
   Search: Palo Alto Networks
   
   Document:
   - Incorporation state
   - Registered agent
   - Officer names
   ```

3. **Patent Search:**
   ```
   Visit: https://patents.google.com/
   Search: assignee:"Palo Alto Networks"
   
   Note: Types of patents, technology focus
   ```

4. **Crunchbase/Funding:**
   ```
   Visit: https://www.crunchbase.com/organization/palo-alto-networks
   
   Document:
   - Funding history
   - Acquisitions
   - Key investors
   ```

5. **Court Records:**
   ```
   Search PACER or Google:
   "Palo Alto Networks" lawsuit OR litigation
   
   Document any significant cases
   ```

---

## Expected Output

### Corporate Profile

| Field | Information | Source |
|-------|-------------|--------|
| Legal Name | Palo Alto Networks, Inc. | SEC |
| Incorporation | Delaware | OpenCorporates |
| Founded | 2005 | Crunchbase |
| Stock Symbol | PANW | SEC |
| Employees | 12,000+ | 10-K |
| Revenue | $X billion | 10-K |
| CEO | [Name] | Proxy |

### Subsidiaries

| Name | Location | Purpose |
|------|----------|---------|
| Subsidiary A | Country | Acquired 20XX |
| Subsidiary B | Country | Operations |
| ... | ... | ... |

### Risk Factors (from 10-K)

```
Notable security-related risks:
1. "We may be subject to security breaches..."
2. "Our products may have vulnerabilities..."
3. "We rely on third-party providers..."

These indicate:
- Potential attack surface
- Known concerns
- Third-party dependencies
```

### Legal History

| Case | Type | Year | Status |
|------|------|------|--------|
| Case Name | Patent | 2022 | Settled |
| ... | ... | ... | ... |

---

## Automation

```bash
#!/bin/bash
# business_records.sh

COMPANY=$1

echo "=== Business Records OSINT ==="
echo "Target: $COMPANY"
echo ""

# OpenCorporates
echo "[*] OpenCorporates Search:"
echo "    https://opencorporates.com/companies?q=${COMPANY// /+}"

# SEC EDGAR
echo ""
echo "[*] SEC EDGAR Search:"
echo "    https://www.sec.gov/cgi-bin/browse-edgar?company=${COMPANY// /+}"

# Patents
echo ""
echo "[*] Google Patents:"
echo "    https://patents.google.com/?q=${COMPANY// /+}"

# Crunchbase
echo ""
echo "[*] Crunchbase:"
echo "    https://www.crunchbase.com/textsearch?q=${COMPANY// /%20}"
```

---

## Deliverables

1. Corporate profile summary
2. List of subsidiaries
3. Key officers/directors
4. Financial overview
5. Relevant legal cases
6. Regulatory filings summary
7. Risk factors analysis

---

## Tools

| Tool | Purpose |
|------|---------|
| OpenCorporates | Corporate records |
| SEC EDGAR | Public company filings |
| PACER | Federal court records |
| Google Patents | Patent search |
| Crunchbase | Funding/startup data |
| LinkedIn | Officer verification |
