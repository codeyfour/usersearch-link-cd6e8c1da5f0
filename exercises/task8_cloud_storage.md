# Task 8: Cloud Storage Discovery

## Introduction

Misconfigured cloud storage (S3 buckets, Azure Blobs, GCS) is a common source of data exposure. Organizations often create buckets with predictable names, and misconfigurations can expose sensitive data to the public.

## Objective

Discover cloud storage resources associated with the target organization and identify any publicly accessible or misconfigured storage.

## Task

Search for cloud storage buckets belonging to the target and check for public access or data exposure.

---

## Techniques

### 1. Bucket Naming Patterns

```
Common naming conventions:

AWS S3:
- companyname
- companyname-backup
- companyname-dev
- companyname-prod
- companyname-assets
- companyname-logs
- companyname-data
- company-name-bucket

Azure Blob:
- companyname.blob.core.windows.net
- companynamedata.blob.core.windows.net

Google Cloud Storage:
- storage.googleapis.com/companyname
- companyname.storage.googleapis.com
```

### 2. AWS S3 Bucket Discovery

```bash
# Check if bucket exists
aws s3 ls s3://companyname --no-sign-request

# List bucket contents (if public)
aws s3 ls s3://companyname --no-sign-request --recursive

# Try common variations
for name in company company-backup company-dev company-prod; do
  aws s3 ls s3://$name --no-sign-request 2>/dev/null && echo "FOUND: $name"
done

# URL access
curl -s https://companyname.s3.amazonaws.com
curl -s https://s3.amazonaws.com/companyname
```

### 3. Azure Blob Discovery

```bash
# Check blob storage
curl -s "https://companyname.blob.core.windows.net/\$logs?restype=container&comp=list"

# Common container names
for container in assets backup data logs files uploads; do
  curl -s "https://companyname.blob.core.windows.net/$container?restype=container&comp=list"
done
```

### 4. Google Cloud Storage

```bash
# Check GCS bucket
curl -s "https://storage.googleapis.com/companyname"
curl -s "https://www.googleapis.com/storage/v1/b/companyname"

# Authenticated check
gsutil ls gs://companyname/
```

### 5. GrayhatWarfare (Bucket Search)

```
URL: https://buckets.grayhatwarfare.com/

Search for:
- Company name
- Domain name
- Product names
- Keywords

Finds exposed S3, Azure, GCS buckets
```

### 6. Subdomain Hints

```
Look for cloud-related subdomains:
- s3.company.com
- cdn.company.com
- assets.company.com
- static.company.com
- media.company.com
- backup.company.com
```

---

## Hands-On Exercise

### Scenario

Search for cloud storage associated with a fictional company "acmewidgets".

### Tasks

1. **Generate Bucket Names:**
   ```bash
   # Create wordlist
   cat > buckets.txt << 'EOF'
   acmewidgets
   acme-widgets
   acmewidgets-backup
   acmewidgets-dev
   acmewidgets-prod
   acmewidgets-assets
   acmewidgets-data
   acmewidgets-logs
   acme-widgets-uploads
   EOF
   ```

2. **Check AWS S3:**
   ```bash
   while read bucket; do
     result=$(aws s3 ls s3://$bucket --no-sign-request 2>&1)
     if [[ ! "$result" =~ "NoSuchBucket" ]] && [[ ! "$result" =~ "AccessDenied" ]]; then
       echo "[FOUND] $bucket"
     elif [[ "$result" =~ "AccessDenied" ]]; then
       echo "[EXISTS] $bucket (Access Denied)"
     fi
   done < buckets.txt
   ```

3. **Check Azure Blob:**
   ```bash
   while read bucket; do
     code=$(curl -s -o /dev/null -w "%{http_code}" \
       "https://$bucket.blob.core.windows.net/?comp=list")
     [ "$code" != "404" ] && echo "[FOUND] $bucket.blob.core.windows.net ($code)"
   done < buckets.txt
   ```

4. **GrayhatWarfare Search:**
   ```
   Visit: https://buckets.grayhatwarfare.com/
   Search: acmewidgets
   
   Document any findings
   ```

5. **Analyze Exposed Data:**
   ```bash
   # If bucket is accessible
   aws s3 ls s3://exposed-bucket --no-sign-request --recursive | head -50
   
   # Look for sensitive files:
   # - *.sql, *.bak, *.dump (databases)
   # - *.env, *.config (configuration)
   # - *.pem, *.key (credentials)
   # - *.xlsx, *.csv (data exports)
   ```

---

## Expected Output

### Bucket Discovery Results

| Bucket Name | Provider | Status | Exposure |
|-------------|----------|--------|----------|
| acmewidgets | AWS S3 | Not Found | - |
| acmewidgets-assets | AWS S3 | Access Denied | Exists |
| acmewidgets-backup | AWS S3 | Public | EXPOSED |
| acmewidgets.blob | Azure | Not Found | - |

### Exposed Data Analysis

```
If accessible:

Bucket: acmewidgets-backup
Total Files: 1,247
Total Size: 15.2 GB

Sensitive Files Found:
- database/customers.sql (Database dump)
- config/production.env (Environment variables)
- logs/access-2024.log (Access logs)
- uploads/contracts/*.pdf (Business documents)

Risk Level: CRITICAL
```

---

## Bucket Enumeration Tool

```bash
#!/bin/bash
# cloud_storage_enum.sh

COMPANY=$1

# Generate name variations
BUCKETS=(
  "$COMPANY"
  "${COMPANY}-backup"
  "${COMPANY}-dev"
  "${COMPANY}-prod"
  "${COMPANY}-assets"
  "${COMPANY}-data"
  "${COMPANY}-logs"
  "${COMPANY}-uploads"
  "${COMPANY}-static"
  "${COMPANY}-media"
)

echo "=== Cloud Storage Enumeration ==="
echo "Target: $COMPANY"
echo ""

echo "[*] Checking AWS S3..."
for bucket in "${BUCKETS[@]}"; do
  result=$(aws s3 ls s3://$bucket --no-sign-request 2>&1)
  if [[ "$result" =~ "NoSuchBucket" ]]; then
    continue
  elif [[ "$result" =~ "AccessDenied" ]]; then
    echo "    [EXISTS] s3://$bucket (Access Denied)"
  else
    echo "    [PUBLIC] s3://$bucket"
  fi
done

echo ""
echo "[*] Checking Azure Blob..."
for bucket in "${BUCKETS[@]}"; do
  code=$(curl -s -o /dev/null -w "%{http_code}" \
    "https://${bucket//-/}.blob.core.windows.net/?comp=list" 2>/dev/null)
  [ "$code" != "000" ] && [ "$code" != "404" ] && \
    echo "    [FOUND] ${bucket//-/}.blob.core.windows.net ($code)"
done

echo ""
echo "[*] Checking Google Cloud Storage..."
for bucket in "${BUCKETS[@]}"; do
  code=$(curl -s -o /dev/null -w "%{http_code}" \
    "https://storage.googleapis.com/$bucket" 2>/dev/null)
  [ "$code" != "000" ] && [ "$code" != "404" ] && \
    echo "    [FOUND] gs://$bucket ($code)"
done
```

---

## Legal Considerations

```
⚠️ IMPORTANT:

- Only check buckets for existence
- Do NOT download sensitive data
- Do NOT modify or delete anything
- Report findings through proper channels
- Accessing data without authorization may be illegal

This exercise is for authorized testing only.
```

---

## Deliverables

1. List of discovered cloud storage resources
2. Accessibility status for each
3. Sensitive file types identified (if accessible)
4. Risk assessment
5. Remediation recommendations

---

## Tools

| Tool | Purpose |
|------|---------|
| AWS CLI | S3 bucket checking |
| Azure CLI | Blob storage checking |
| gsutil | GCS bucket checking |
| GrayhatWarfare | Bucket search engine |
| bucket_finder | Automated enumeration |
| S3Scanner | S3 bucket scanning |
