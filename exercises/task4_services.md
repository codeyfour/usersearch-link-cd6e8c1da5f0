# Task 4: Services & Products Investigation

## Introduction

Understanding a target's products and services reveals their technology stack, potential vulnerabilities, and business relationships. Product documentation often exposes technical details useful for exploitation, while service offerings indicate the attack surface.

## Objective

Map the target organization's products, services, APIs, and integrations to understand their technical ecosystem.

## Task

Create a comprehensive catalog of the target's offerings and identify potential attack vectors based on their service architecture.

---

## Techniques

### 1. Product Documentation

```
Sources:
- Official documentation sites
- API documentation
- Developer portals
- Integration guides
- Knowledge bases

Look for:
- Technology stack hints
- Architecture diagrams
- Default configurations
- Version information
- Known limitations
```

### 2. API Discovery

```bash
# Common documentation URLs
/docs
/api
/api/docs
/swagger
/api-docs
/developer
/developers
/api/v1
/api/v2

# Check for OpenAPI/Swagger
curl -s https://api.example.com/swagger.json
curl -s https://api.example.com/openapi.json
```

### 3. Product Pages Analysis

```
Extract from marketing pages:
- Feature lists
- Technology claims
- Integration partners
- Customer case studies
- Pricing tiers (reveals capabilities)
```

### 4. GitHub/Open Source

```bash
# Find company repositories
https://github.com/companyname

# Look for:
- Open source products
- SDKs and libraries
- Sample code
- Configuration examples
- Dependencies
```

### 5. Customer Reviews

```
Sources:
- G2
- Gartner Peer Insights
- TrustRadius
- Capterra

Reveals:
- Real usage details
- Common issues
- Integration problems
- Security concerns
```

### 6. Press Releases & Blog

```
Search for:
- New product announcements
- Technology updates
- Partnership announcements
- Acquisition news
- Security advisories
```

---

## Hands-On Exercise

### Scenario

Research products and services of **Datadog** (monitoring company).

### Tasks

1. **Product Catalog:**
   ```
   Visit: https://www.datadoghq.com/product/
   
   Document:
   - All product offerings
   - Main features
   - Target use cases
   ```

2. **API Documentation:**
   ```
   Visit: https://docs.datadoghq.com/api/
   
   Document:
   - API endpoints
   - Authentication methods
   - Rate limits
   - Available operations
   ```

3. **Integrations:**
   ```
   Visit: https://www.datadoghq.com/product/integrations/
   
   List:
   - Third-party integrations
   - Cloud providers supported
   - Technology partnerships
   ```

4. **GitHub Repositories:**
   ```
   Visit: https://github.com/DataDog
   
   Explore:
   - Open source projects
   - Agent code
   - SDKs
   - Configuration examples
   ```

5. **Customer Reviews:**
   ```
   Search on G2: Datadog reviews
   
   Note:
   - Common complaints
   - Security mentions
   - Integration issues
   ```

---

## Expected Output

### Product Catalog

| Product | Category | Description | Tech Hints |
|---------|----------|-------------|------------|
| Infrastructure Monitoring | Monitoring | Server/container metrics | Agent-based |
| APM | Tracing | Application performance | Distributed tracing |
| Log Management | Logging | Log aggregation | Elasticsearch-like |
| Security Monitoring | Security | SIEM features | Cloud-native |

### API Analysis

```yaml
API Base: https://api.datadoghq.com/

Authentication:
  - API Key (DD-API-KEY header)
  - Application Key (DD-APPLICATION-KEY)

Key Endpoints:
  - /v1/metrics
  - /v1/events
  - /v1/hosts
  - /v1/monitors
  - /v1/logs

Rate Limits:
  - 300 requests/hour (default)
  
Security Notes:
  - API keys can be scoped
  - Supports IP whitelisting
```

### Integration Map

```
Cloud Providers:
  - AWS
  - Azure
  - GCP

Infrastructure:
  - Kubernetes
  - Docker
  - Terraform

Databases:
  - PostgreSQL
  - MongoDB
  - Redis

Third-Party:
  - PagerDuty
  - Slack
  - Jira
```

### Technology Stack Hints

```
Based on research:
- Agent written in Go
- Uses StatsD protocol
- gRPC for some communications
- Supports OpenTelemetry
- Kubernetes-native deployment
```

---

## Attack Surface Analysis

```
From services research:

1. Agent Deployment
   - Agents run on customer infrastructure
   - Configuration files may contain secrets
   - Update mechanism could be targeted

2. API Security
   - API keys could be leaked
   - Rate limits may be bypassable
   - Endpoint enumeration possible

3. Integrations
   - Third-party credentials stored
   - Webhook endpoints exposed
   - OAuth tokens in use

4. Data Exposure
   - Logs may contain sensitive data
   - Metrics expose infrastructure
   - Events reveal operations
```

---

## Deliverables

1. Complete product/service catalog
2. API documentation analysis
3. Integration/partner map
4. Technology stack summary
5. Potential attack vectors identified
6. Configuration examples found

---

## Tools

| Tool | Purpose |
|------|---------|
| Browser | Documentation review |
| curl | API endpoint testing |
| GitHub | Code repository analysis |
| G2/Gartner | Customer reviews |
| BuiltWith | Technology detection |
