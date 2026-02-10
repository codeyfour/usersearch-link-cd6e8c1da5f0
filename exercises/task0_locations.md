# Task 0: Physical Locations Investigation

## Introduction

A client has hired you for a penetration test. Before any technical testing, you need to understand the target's physical presence. Identifying office locations, data centers, and facilities helps map the attack surface and may reveal opportunities for physical security testing.

## Objective

Discover all physical locations associated with a target organization including headquarters, branch offices, data centers, and remote facilities.

## Task

Using OSINT techniques, identify and document at least 5 physical locations for a target organization.

---

## Techniques

### 1. Company Website

```
Check:
- Contact page
- About Us / Company page
- Careers page (job locations)
- Footer information
- Office directory
```

### 2. Google Maps Research

```
Search queries:
- "Company Name" offices
- "Company Name" headquarters
- "Company Name" data center

Use Street View for:
- Building appearance
- Security measures visible
- Neighboring businesses
```

### 3. LinkedIn Company Page

```
1. Go to company's LinkedIn page
2. Click "See all X employees"
3. Filter by location
4. Note all cities where employees work
```

### 4. Job Postings

```
Search on:
- LinkedIn Jobs
- Indeed
- Glassdoor
- Company careers page

Look for:
- "Location:" field
- "On-site" positions
- Multiple location options
```

### 5. Business Registrations

```
Sources:
- Secretary of State databases
- OpenCorporates (opencorporates.com)
- State business filings

Information found:
- Registered agent address
- Principal office
- Branch registrations
```

### 6. SEC Filings (Public Companies)

```
URL: https://www.sec.gov/cgi-bin/browse-edgar

Check:
- 10-K annual reports (property section)
- Proxy statements
- Form 8-K for facility announcements
```

---

## Hands-On Exercise

### Scenario

You are conducting OSINT on **Cloudflare, Inc.** (a public company, safe for practice).

### Tasks

1. **Find Headquarters:**
   ```bash
   # Google search
   "Cloudflare headquarters address"
   
   # Check website
   https://www.cloudflare.com/about-overview/
   ```

2. **Identify Global Offices:**
   ```bash
   # LinkedIn
   Search: Cloudflare employees by location
   
   # Job postings
   Search Cloudflare careers page for office locations
   ```

3. **Data Center Locations:**
   ```bash
   # Check their network page
   https://www.cloudflare.com/network/
   
   # Or search
   "Cloudflare data center locations"
   ```

4. **SEC Filings:**
   ```bash
   # Search EDGAR
   https://www.sec.gov/cgi-bin/browse-edgar?company=cloudflare
   
   # Download 10-K, search for "properties"
   ```

---

## Expected Output

Document findings in a table:

| Location Type | Address | City | Country | Source |
|--------------|---------|------|---------|--------|
| Headquarters | 101 Townsend St | San Francisco | USA | Website |
| Office | ... | London | UK | LinkedIn |
| Office | ... | Singapore | Singapore | Job posting |
| Data Center | ... | ... | ... | Network page |

---

## Deliverables

1. List of at least 5 physical locations
2. Source for each location
3. Map visualization (optional)
4. Notes on visible security (from Street View)

---

## Tools

| Tool | Purpose |
|------|---------|
| Google Maps | Location research, Street View |
| LinkedIn | Employee locations |
| OpenCorporates | Business registrations |
| SEC EDGAR | Public company filings |
| Glassdoor | Office locations from reviews |
