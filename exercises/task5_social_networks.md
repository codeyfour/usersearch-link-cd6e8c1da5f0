# Task 5: Social Networks Investigation

## Introduction

Social networks are goldmines for OSINT. Employees share information about projects, technologies, and internal processes. Company accounts reveal marketing strategies, events, and sometimes security missteps.

## Objective

Map the target organization's social media presence and extract actionable intelligence from employee and company accounts.

## Task

Identify all official company social media accounts and analyze employee activity for information disclosure.

---

## Techniques

### 1. LinkedIn Intelligence

#### Company Page Analysis

```
Information available:
- Employee count
- Growth trends
- Recent hires
- Locations
- About section

Check:
- Posts (announcements)
- Jobs (tech stack hints)
- People tab
- Life tab (culture info)
```

#### Employee Search

```
Search operators on Google:
site:linkedin.com "Company Name" "Security Engineer"
site:linkedin.com "Company Name" "DevOps"
site:linkedin.com "Company Name" "IT Administrator"

On LinkedIn:
1. Company page > People
2. Filter by title/location
3. Note skills, experience
```

### 2. Twitter/X Research

```bash
# Search operators
from:@company
"company name" security
"company name" breach
"@company" interview

# Check:
- Official company account
- Employee accounts
- Technical tweets
- Event mentions
```

### 3. GitHub Organization

```
https://github.com/companyname

Analyze:
- Public repositories
- Contributors (employees)
- Commit history
- Issues (may reveal problems)
- README files (tech stack)
```

### 4. Facebook & Instagram

```
Usually less technical but reveals:
- Company culture
- Office photos (security visible?)
- Events and conferences
- Employee posts
```

### 5. YouTube

```
Company channel:
- Product demos
- Technical talks
- Conference presentations
- Training videos

Search for:
- Employee presentations
- Interviews
- Behind-the-scenes
```

### 6. Username Search with Sherlock

```bash
# Install
pip3 install sherlock-project

# Search username across platforms
sherlock username

# Search for multiple
sherlock user1 user2 user3
```

---

## Hands-On Exercise

### Scenario

Investigate social media presence of **GitLab**.

### Tasks

1. **LinkedIn Company Analysis:**
   ```
   Visit: https://www.linkedin.com/company/gitlab-com/
   
   Document:
   - Employee count
   - Recent posts
   - Key roles hiring
   - Office locations
   ```

2. **Twitter Research:**
   ```
   Search: from:@gitlab
   Search: "gitlab" security update
   
   Find:
   - Security announcements
   - Technical tweets
   - Employee accounts
   ```

3. **GitHub Organization:**
   ```
   Visit: https://github.com/gitlabhq
   Also: https://github.com/gitlab-org
   
   Analyze:
   - Number of repos
   - Top contributors
   - Recent activity
   - Tech stack from code
   ```

4. **YouTube Channel:**
   ```
   Visit: YouTube > GitLab
   
   Find:
   - Technical presentations
   - Architecture talks
   - Demo videos
   ```

5. **Employee Social Media:**
   ```
   Find 3-5 security/DevOps employees on LinkedIn
   Check if they have:
   - Twitter accounts
   - GitHub profiles
   - Personal blogs
   
   Note any information disclosure
   ```

---

## Expected Output

### Social Media Presence Map

| Platform | Account | Followers | Activity | Intel Value |
|----------|---------|-----------|----------|-------------|
| LinkedIn | /company/gitlab-com | 200K+ | High | Employee info |
| Twitter | @gitlab | 100K+ | High | Announcements |
| GitHub | gitlab-org | - | Very High | Source code |
| YouTube | GitLab | 50K+ | Medium | Tech demos |
| Facebook | GitLab | - | Low | Marketing |

### Notable Findings

```
From Employee LinkedIn:
- Tech stack: Ruby, Go, PostgreSQL, Redis
- Tools: Kubernetes, Prometheus, Grafana
- Cloud: GCP, AWS

From Twitter:
- Security update schedule
- Incident mentions
- Employee conference talks

From GitHub:
- Detailed architecture
- Security configurations
- API specifications
```

### Employee Social Activity

| Employee | Platform | Notable Posts | Risk |
|----------|----------|---------------|------|
| John Doe | Twitter | Shares internal tools | Medium |
| Jane Smith | GitHub | Personal projects reveal skills | Low |
| ... | ... | ... | ... |

---

## Information Disclosure Examples

### What to Look For

```
High Value:
- Internal tool names
- Infrastructure details
- Security products in use
- Incident mentions
- Project codenames

Medium Value:
- Technology stack
- Hiring plans (growth areas)
- Conference attendance
- Vendor relationships

Low Value:
- Marketing content
- Public announcements
- Generic company info
```

### Red Flags in Posts

```
"Just deployed our new {INTERNAL_TOOL} dashboard!"
"Fighting with {VENDOR_PRODUCT} all day..."
"Our {CLOUD_PROVIDER} bill is insane this month"
"Setting up {SECURITY_PRODUCT} for the new cluster"
```

---

## Automation

```bash
#!/bin/bash
# social_recon.sh

COMPANY=$1

echo "=== Social Media OSINT ==="
echo "Target: $COMPANY"
echo ""

echo "[*] LinkedIn:"
echo "    https://www.linkedin.com/company/${COMPANY}/"

echo ""
echo "[*] Twitter:"
echo "    https://twitter.com/search?q=${COMPANY}"

echo ""
echo "[*] GitHub:"
echo "    https://github.com/${COMPANY}"

echo ""
echo "[*] YouTube:"
echo "    https://www.youtube.com/results?search_query=${COMPANY}"

echo ""
echo "[*] Google Dorks:"
echo "    site:linkedin.com \"${COMPANY}\" \"security engineer\""
echo "    site:twitter.com \"${COMPANY}\" password OR breach"
echo "    site:github.com \"${COMPANY}\" api_key OR password"
```

---

## Deliverables

1. Social media account inventory
2. Employee social media analysis
3. Notable posts/disclosures documented
4. Technology hints extracted
5. Potential social engineering angles
6. Security concerns identified

---

## Tools

| Tool | Purpose |
|------|---------|
| LinkedIn | Company/employee research |
| Twitter Advanced Search | Tweet analysis |
| GitHub | Code and contributor research |
| Sherlock | Username search |
| Social Analyzer | Multi-platform search |
| twint | Twitter scraping |
