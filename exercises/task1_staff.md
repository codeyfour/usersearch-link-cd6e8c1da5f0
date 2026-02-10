# Task 1: Staff / Personnel Investigation

## Introduction

Identifying key personnel is crucial for social engineering preparation and understanding the target's organizational structure. Security teams, IT administrators, and executives are high-value targets for phishing campaigns.

## Objective

Build a personnel profile including names, job titles, email addresses, and roles for key employees at the target organization.

## Task

Identify at least 10 employees, focusing on IT, Security, and Executive roles. Document their information for potential use in a social engineering campaign.

---

## Techniques

### 1. LinkedIn Reconnaissance

```bash
# Search operators
site:linkedin.com "Company Name" "Security"
site:linkedin.com "Company Name" "System Administrator"
site:linkedin.com "Company Name" "IT Manager"
site:linkedin.com "Company Name" "CISO"

# On LinkedIn directly
1. Search for company
2. Click "People"
3. Filter by title keywords
```

### 2. Company Website

```
Check:
- About Us / Leadership page
- Team page
- Press releases (quotes from employees)
- Blog posts (author names)
```

### 3. Conference Speakers

```
Search:
- "Company Name" speaker conference
- "Company Name" presenter security
- DEF CON / Black Hat speaker lists

Sources:
- Conference websites
- YouTube videos
- SlideShare presentations
```

### 4. GitHub Contributors

```bash
# Find company organization
https://github.com/companyname

# Check contributors
# Note: emails may be in commit history

git log --format='%an <%ae>' | sort -u
```

### 5. Academic Papers

```
Search:
- Google Scholar: "Company Name" author
- ResearchGate
- arXiv

Look for:
- Author affiliations
- Contact emails
```

### 6. LinkedIn2Username Tool

```bash
# Install
git clone https://github.com/initstring/linkedin2username
cd linkedin2username
pip3 install -r requirements.txt

# Usage (requires LinkedIn session cookie)
python3 linkedin2username.py -c "Company Name"
```

---

## Hands-On Exercise

### Scenario

Conduct personnel OSINT on **HashiCorp** (a tech company).

### Tasks

1. **Find Leadership Team:**
   ```
   Visit: https://www.hashicorp.com/about
   Document: Name, Title
   ```

2. **LinkedIn Employee Search:**
   ```
   Search: HashiCorp employees
   Filter: 
   - Security Engineer
   - DevOps
   - Site Reliability Engineer
   ```

3. **Conference Speakers:**
   ```
   Google: "HashiCorp" speaker conference 2024
   Check: HashiConf speaker list
   ```

4. **GitHub Contributors:**
   ```
   Visit: https://github.com/hashicorp
   Check: Top contributors on main repositories
   ```

5. **Generate Username List:**
   ```bash
   # If you have names, generate potential usernames
   # Format: first.last, flast, firstl
   
   echo "Mitchell Hashimoto" | awk '{print tolower($1"."$2)}'
   # Output: mitchell.hashimoto
   ```

---

## Expected Output

### Personnel Table

| Name | Title | Department | Email (if found) | LinkedIn | Source |
|------|-------|------------|------------------|----------|--------|
| John Smith | CISO | Security | j.smith@company.com | /in/johnsmith | Website |
| Jane Doe | DevOps Engineer | Engineering | - | /in/janedoe | LinkedIn |
| ... | ... | ... | ... | ... | ... |

### Username Wordlist

```
john.smith
jsmith
johns
jane.doe
jdoe
janed
...
```

---

## Email Format Discovery

Once you have names, determine email format:

### Method 1: Verify with Hunter.io

```
https://hunter.io/email-finder
Enter: Company domain + Name
```

### Method 2: Email Pattern Test

```bash
# Common formats
first.last@company.com
flast@company.com
firstl@company.com
first_last@company.com

# Test with:
holehe first.last@company.com
```

### Method 3: Check Email Headers

```
Find company emails in:
- Press releases
- Support pages
- GitHub commits
- WHOIS records
```

---

## Deliverables

1. List of 10+ employees with details
2. Identified email format
3. Username wordlist for password spraying
4. Organizational chart (if possible)
5. High-value targets identified (IT/Security/Execs)

---

## Tools

| Tool | Purpose |
|------|---------|
| LinkedIn | Employee research |
| Hunter.io | Email finding |
| linkedin2username | Username generation |
| holehe | Email verification |
| theHarvester | Email harvesting |
| Sherlock | Social media lookup |
