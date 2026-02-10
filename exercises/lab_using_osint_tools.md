# Lab: Using OSINT Tools

## Objectives

In this lab, you will explore several OSINT tools that are commonly used by pentesters:

- Examine OSINT resources
- Use SpiderFoot
- Investigate Recon-ng
- Find interesting files with Recon-ng

---

## Background / Scenario

When performing information gathering activities, passive reconnaissance uses open, publicly accessible data to guide active reconnaissance efforts and to gather information about the enterprise and employees. In OSINT, it is the data that is open source. OSINT tools may or may not be open source. Some tools are free and open, others require registration to use free versions, and others require a fee for use.

OSINT commonly uses data sources that are available to any hacker, so part of the PenTesting effort is to report on sensitive information that is commonly available in order to evaluate vulnerabilities that it may cause.

**The objectives of OSINT are:**
- To determine the digital footprint of the organization
- Determine what data about the organization is available to cyber criminals

---

## Required Resources

- Kali VM
- Internet access

---

## Part 1: Examine OSINT Resources

### Step 1: Access the OSINT Framework

The OSINT Framework is a useful way to visualize the OSINT tools and resources that are available. Unfortunately, it has become a bit outdated, with some resources no longer available. It is still valuable to help you understand the types of tools available and their uses.

1. Go to the OSINT Framework site at **https://osintframework.com/**

2. You will see a vertical tree-like structure that consists of categories of OSINT tools and resources. Click **Username** at the top of the tree.

3. You will then see two subcategories appear. Click each to open the resource trees for each subcategory.

   > **Note:** In the upper-right corner of the page is a legend that identifies the type of resource.

4. Under **Username Search Engines**, click **"WhatsMyName(T)"**.

5. The link takes you to a Git repository for the WhatsMyName project. In the README.md content for the tool, the various sites that implement WhatsMyName are listed. Click the first link: **https://whatsmyname.app/**

6. In the search box, type in a few usernames, each on a separate line. Use your own usernames or others that you find.

   > **Tip:** Try searching the internet for "common username wordlist" for other potential search terms.

7. Click the green magnifying glass button to start the search.

8. Investigate the results. You can open the links to the accounts either from the green rectangles or the table of results.

**Question:** What is the value of doing username searches and account enumeration?

```
Answer Area:
_______________________________________________
_______________________________________________
_______________________________________________
```

<details>
<summary>Show Answer</summary>

Username searches and account enumeration can reveal:
- Multiple accounts belonging to the same person
- Password reuse opportunities
- Social engineering targets
- Personal information across platforms
- Patterns in username creation that could reveal other accounts
- Potential for credential stuffing attacks

</details>

---

### Step 2: Investigate SMART - Start Me Aggregated Resource Tool

The start.me web service is a popular bookmark manager and productivity tool. The people at My OSINT Training (MOT) have set up a search system that finds all OSINT-related links that people have bookmarked and shared.

1. Go to **https://smart.myosint.training/**

2. In the search box, enter the term **usernames**. You will see a list of username-related OSINT tools that other people have found.

3. Open some of the links to review the resources.

   > **Warning:** Be careful - these websites come from public sources. Some may be malicious.

4. Choose some of the categories that you saw in the OSINT Framework and see what links appear.

5. Use this site to search for OSINT tools and resources to help you in your pentesting work.

---

## Part 2: Use SpiderFoot

SpiderFoot is an automated OSINT scanner. It is included with Kali. SpiderFoot queries over 1000 open-information sources and presents the results in an easy-to-use GUI. SpiderFoot can also be run from a console.

### SpiderFoot Seed Types

SpiderFoot seeds its scan with one of the following:
- Domain names
- IP addresses
- Subnet addresses
- Autonomous System Numbers (ASN)
- Email addresses
- Phone numbers
- Personal names

### SpiderFoot Use Cases

| Use Case | Description |
|----------|-------------|
| **All** | Get every possible piece of information about the target. Can take a very long time. |
| **Footprint** | Understand the target's network perimeter, associated identities via web crawling and search engines. |
| **Investigate** | For targets suspected of malicious behavior. Includes blacklist lookups. |
| **Passive** | Used when target should not suspect scanning. Form of passive OSINT. |

---

### Step 1: Start and Run SpiderFoot

1. In a terminal, enter the following command:

```bash
spiderfoot -l 127.0.0.1:5001
```

2. The command should run without errors. Open a browser and navigate to:

```
http://127.0.0.1:5001
```

3. You will see the SpiderFoot interface appear. If this is the first time SpiderFoot has been opened, you will see the Scans screen (empty).

---

### Step 2: Explore SpiderFoot

1. Before starting a scan, look at the scanners that SpiderFoot uses. Go to the **Settings** tab.

2. The first two entries in the menu are concerned with the operation of SpiderFoot. The entries below are for the scanners (over 200 of them).

3. Click the scanners to see their SpiderFoot module name, details, and settings.

   > **Note:** Scanners with a lock icon indicate an API key is necessary. Click the "?" icon next to the API Settings option for more information.

4. You can also display all modules from the terminal:

```bash
spiderfoot -M > spiderfoot_modules.txt
```

5. Use grep to search for keywords:

```bash
spiderfoot -M | grep [search term]
```

**Complete the table below with examples:**

| Information Type | Scanner/Module Name | API key required? Free? | Comments |
|------------------|---------------------|-------------------------|----------|
| Possible accounts associated with a domain | Account Finder sfp_accounts | No, N/A | Over 200 sites like eBay, Reddit, Slashdot |
| Links associated with the target | | | |
| Email addresses associated with the target | | | |
| Domains and URLs associated with the target | | | |
| Geolocation information | | | |
| Data breach information | | | |

<details>
<summary>Show Answer</summary>

| Information Type | Scanner/Module Name | API key required? Free? | Comments |
|------------------|---------------------|-------------------------|----------|
| Possible accounts | sfp_accounts | No | 200+ sites |
| Links | sfp_spider | No | Web crawler |
| Email addresses | sfp_emailformat, sfp_hunter | Hunter requires API | Email discovery |
| Domains/URLs | sfp_dnsresolve, sfp_subdomains | No | DNS enumeration |
| Geolocation | sfp_geoip | No | IP geolocation |
| Breach information | sfp_haveibeenpwned | API key (free) | Breach checking |

</details>

---

### Step 3: Run a SpiderFoot Scan for a Domain

1. Click the **New Scan** tab in the GUI.

2. Enter a name for the scan and select a target. We will use: **h4cker.org**

3. Select the scan use case as **Footprint**.

   > **Warning:** The "All" use case may use active scanning. Unless you have permission, avoid this setting. Use "Passive" to be completely safe.

4. Click **Run Scan Now**.

5. You should see a bar graph appear. The scan statistics will start to increment.

6. Give this scan at least **30 minutes** to collect information. While running, you can browse the results.

---

### Step 4: Investigate Scan Results

1. Go back to scan results by clicking the **Scans** tab.

2. Click the **black square** in the right-most column to stop the scan.

3. Click the name of the scan to return to the scan view (Browse tab).

4. Each row in the table represents data found by the various modules.

5. Investigate the results thoroughly.

---

### Step 5: Register API Keys (Optional)

API keys will enhance the functionality of SpiderFoot.

1. Go to the **Settings** tab.

2. Find the modules in the table below and register for API keys:

| Module | Type of Information | Your API Key |
|--------|---------------------|--------------|
| Builtwith | Technology profiling | |
| Hunter.io | Email discovery | |
| Onion.link | Dark web search | |
| IntelligenceX | Comprehensive OSINT | |

<details>
<summary>Show Answer</summary>

- **Builtwith**: Identifies technologies used on websites (CMS, analytics, etc.)
- **Hunter.io**: Finds email addresses associated with domains
- **Onion.link**: Searches for content on .onion (Tor) sites
- **IntelligenceX**: Searches pastes, leaks, darknet, whois history

</details>

3. Enter the API keys in the settings for each module. Save your changes.

4. Click **New Scan** → **By Module** tab. Select only the modules with API keys configured.

5. Enter target as **h4cker.org** and click **Start Scan**.

---

### Step 6: Analyze Results of API Modules Scans

1. This scan should not take very long.

2. Browse the scan results. Pay attention to the **Source Module** column.

3. Go to the **Leak Site URL** type in the table of results.

**Question:** Which module contributed to this table?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

The IntelligenceX module (sfp_intelx) typically contributes leak site URLs.

</details>

**Question:** What do you see when you open entries in the Data Element column?

```
Answer Area:
_______________________________________________
_______________________________________________
```

<details>
<summary>Show Answer</summary>

You will see URLs to leak sites, paste sites, and other repositories where information about the target may have been exposed. These could include:
- Pastebin entries
- Data breach dumps
- Darknet forum posts
- Exposed documents

</details>

---

## Part 3: Investigate Recon-ng

Recon-ng is an OSINT framework similar to Metasploit or SET. It consists of modules that run in their own workspaces. Modules can be configured with options specific to each module.

---

### Step 1: Create a Workspace

1. Open a terminal and enter:

```bash
recon-ng
```

2. Note that the prompt changes to indicate you're in the Recon-ng framework.

3. Enter `help` to see available commands.

4. Type `workspaces help` to view workspace options.

**Question:** How can you display the available workspaces?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

```bash
workspaces list
```

</details>

**Question:** How can you remove a workspace?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

```bash
workspaces remove <workspace_name>
```

</details>

5. Create a workspace named **test**:

```bash
workspaces create test
```

6. Note that the prompt has changed to indicate you are in this workspace.

**Question:** What command will exit the workspace and return to the main Recon-ng prompt?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

```bash
back
```
or
```bash
workspaces load default
```

</details>

---

### Step 2: Investigate Modules

1. Return to the Recon-ng prompt. Enter:

```bash
modules search
```

**Question:** How many modules are currently available to you?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

The number varies based on installation, but typically 5-10 modules are pre-installed. The marketplace contains 80+ additional modules.

</details>

---

### Step 3: Investigate the Module Marketplace

1. View help for the marketplace command:

```bash
marketplace help
```

2. List all available modules:

```bash
marketplace search
```

3. Note that modules are organized by category and type (appears as a path prepended to the module name).

4. Try filtering with search terms:

```bash
marketplace search shodan
marketplace search email
marketplace search domain
```

**Question:** What are the requirements for Shodan modules? (Check the D and K columns)

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

- **D** = Dependencies required (usually Python packages)
- **K** = API Key required

Shodan modules typically require:
- API key (K = *)
- shodan Python package dependency (D = *)

</details>

5. To learn more about individual modules:

```bash
marketplace info recon/domains-hosts/shodan_hostname
```

---

### Step 4: Install a New Module

1. Search for a Bing module that requires no dependencies or API keys:

```bash
marketplace search bing
```

**Question:** Which module did you find?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

```
recon/domains-hosts/bing_domain_web
```

</details>

2. View information about the module:

```bash
marketplace info recon/domains-hosts/bing_domain_web
```

3. Install the module:

```bash
marketplace install recon/domains-hosts/bing_domain_web
```

4. Verify installation:

```bash
modules search
```

5. Repeat the process for the **hackertarget** module:

```bash
marketplace install recon/domains-hosts/hackertarget
```

---

### Step 5: Run the New Modules

1. Create a new workspace:

```bash
workspaces create osint_lab
```

2. Load the hackertarget module:

```bash
modules load hackertarget
```

3. Note that the prompt changes to reflect the loaded module.

4. View module information:

```bash
info
```

**Question:** What information is available for this module?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

The info command displays:
- Module name and path
- Author
- Version
- Description
- Options that can be set
- Source data requirements

</details>

**Question:** What is the only option for this module?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

**SOURCE** - The target domain to investigate

</details>

5. Set the target:

```bash
options set SOURCE hackxor.net
```

6. Verify the option:

```bash
info
```

7. Run the module:

```bash
run
```

8. Inspect the output. Data is stored in the workspace database.

9. View the dashboard:

```bash
dashboard
```

**Question:** What is the Recon-ng data label for the subdomains that have been listed? How many were discovered?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

The data label is **hosts**. The number discovered varies but typically 5-15 hosts are found for hackxor.net.

</details>

10. Display the hosts:

```bash
show hosts
```

11. Now run the Bing module:

```bash
back
modules load bing_domain_web
options set SOURCE hackxor.net
run
```

**Question:** How many subdomains did the Bing module find? How does this compare to hackertarget?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

Results vary, but Bing typically finds different or additional subdomains compared to hackertarget. The dashboard command shows cumulative results from all modules run in the workspace.

</details>

---

### Step 6: Investigate the Web Interface

1. Open a new terminal.

2. Start the Recon-ng web server:

```bash
recon-web
```

3. Note the URL in the command output (usually http://127.0.0.1:5000).

4. In a browser, access the webpage.

5. Click the orange workspace name at the top to switch between workspaces.

6. Explore the data visualization and export options.

---

## Part 4: Find Interesting Files with Recon-ng

### Step 1: Install Another Module

1. Search the marketplace for a module that discovers interesting files:

```bash
marketplace search interesting
```

**Question:** Which module did you find?

```
Answer Area:
_______________________________________________
```

<details>
<summary>Show Answer</summary>

```
discovery/info_disclosure/interesting_files
```

</details>

2. Install and load the module:

```bash
marketplace install discovery/info_disclosure/interesting_files
modules load interesting_files
```

---

### Step 2: Run the New Module

1. Set the source option:

```bash
options set SOURCE hackxor.net
```

2. Run the module:

```bash
run
```

3. This module creates a .csv file in the recon-ng data folder. Locate and view the contents:

```bash
ls ~/.recon-ng/
cat ~/.recon-ng/*.csv
```

4. Some files can be downloaded or viewed using the URLs in the command output.

---

### Step 3: Experiment with Different Modules

Try these additional modules:

```bash
# Whois POC (Point of Contact)
marketplace install recon/domains-contacts/whois_pocs
modules load whois_pocs

# DNS brute force
marketplace install recon/domains-hosts/brute_hosts
modules load brute_hosts

# Certificate transparency
marketplace install recon/domains-hosts/certificate_transparency
modules load certificate_transparency
```

---

## Reflection Questions

### 1. What do you think about the recon-ng workspaces feature? How could you use it?

```
Answer Area:
_______________________________________________
_______________________________________________
_______________________________________________
```

<details>
<summary>Show Answer</summary>

Workspaces are valuable for:
- **Client separation**: Keep different client engagements isolated
- **Project organization**: Separate phases of a pentest
- **Data integrity**: Prevent mixing results from different targets
- **Reporting**: Generate reports specific to each workspace
- **Collaboration**: Share workspaces with team members

</details>

### 2. Recon-ng uses a modular framework architecture. Do modules simplify using the Recon-ng tool? If so, how?

```
Answer Area:
_______________________________________________
_______________________________________________
_______________________________________________
```

<details>
<summary>Show Answer</summary>

Yes, modules simplify usage by:
- **Standardized interface**: Same commands work across all modules
- **Focused functionality**: Each module does one thing well
- **Easy configuration**: Options are set per-module
- **Extensibility**: New modules can be added from marketplace
- **Community contributions**: Developers can create and share modules
- **Maintenance**: Individual modules can be updated independently

</details>

---

## Lab Summary

In this lab, you learned to:

1. ✅ Navigate the OSINT Framework and find relevant tools
2. ✅ Use WhatsMyName for username enumeration
3. ✅ Configure and run SpiderFoot scans
4. ✅ Register and use API keys to enhance SpiderFoot
5. ✅ Create workspaces in Recon-ng
6. ✅ Install and configure Recon-ng modules
7. ✅ Run reconnaissance modules against targets
8. ✅ Use the Recon-ng web interface
9. ✅ Find interesting files using OSINT modules

---

## Additional Practice

Try these exercises on your own:

1. **SpiderFoot**: Run a "Passive" scan on a different domain and compare results with "Footprint"

2. **Recon-ng**: Install the `profiler` module and search for a username across social media

3. **Integration**: Export Recon-ng results and import email addresses into SpiderFoot for further investigation

4. **Reporting**: Use the Recon-ng web interface to export results in different formats (JSON, CSV, XML)

---

## Tools Reference

| Tool | Command | Purpose |
|------|---------|---------|
| SpiderFoot | `spiderfoot -l 127.0.0.1:5001` | Start SpiderFoot GUI |
| SpiderFoot CLI | `spiderfoot -s target.com -m sfp_accounts` | CLI scan |
| Recon-ng | `recon-ng` | Start Recon-ng |
| Recon-ng Web | `recon-web` | Start web interface |

---

## Deliverables

- [ ] Screenshots of OSINT Framework exploration
- [ ] SpiderFoot scan results for a target domain
- [ ] Recon-ng workspace with host enumeration results
- [ ] Completed reflection questions
- [ ] List of interesting files discovered
