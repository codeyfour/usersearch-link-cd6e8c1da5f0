#!/usr/bin/env python3
"""
Email Generator Tool
Generates email addresses based on name patterns and domain
"""

import argparse
import sys


def generate_emails(first_name: str, last_name: str, domain: str) -> list:
    """Generate common email format variations"""
    
    first = first_name.lower().strip()
    last = last_name.lower().strip()
    
    # Handle middle names
    first_parts = first.split()
    if len(first_parts) > 1:
        first = first_parts[0]
        middle = first_parts[1][0] if len(first_parts) > 1 else ""
    else:
        middle = ""
    
    patterns = [
        f"{first}.{last}@{domain}",           # john.smith
        f"{first}{last}@{domain}",            # johnsmith
        f"{first[0]}{last}@{domain}",         # jsmith
        f"{first}{last[0]}@{domain}",         # johns
        f"{first}_{last}@{domain}",           # john_smith
        f"{first}-{last}@{domain}",           # john-smith
        f"{last}.{first}@{domain}",           # smith.john
        f"{last}{first}@{domain}",            # smithjohn
        f"{last}{first[0]}@{domain}",         # smithj
        f"{first}@{domain}",                  # john
        f"{last}@{domain}",                   # smith
        f"{first[0]}.{last}@{domain}",        # j.smith
        f"{first}.{last[0]}@{domain}",        # john.s
        f"{first[0]}{last[0]}@{domain}",      # js
    ]
    
    # Add middle initial variants if available
    if middle:
        patterns.extend([
            f"{first}.{middle}.{last}@{domain}",  # john.m.smith
            f"{first}{middle}{last}@{domain}",    # johnmsmith
            f"{first[0]}{middle}{last}@{domain}", # jmsmith
        ])
    
    return patterns


def main():
    parser = argparse.ArgumentParser(
        description="Generate email address variations from names",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  python email_generator.py -n "John Smith" -d company.com
  python email_generator.py -f names.txt -d company.com -o emails.txt
  cat names.txt | python email_generator.py -d company.com
        """
    )
    
    parser.add_argument("-n", "--name", help="Single name (First Last)")
    parser.add_argument("-f", "--file", help="File with names (one per line)")
    parser.add_argument("-d", "--domain", required=True, help="Target domain")
    parser.add_argument("-o", "--output", help="Output file")
    parser.add_argument("-p", "--pattern", help="Single pattern to use (e.g., 'first.last')")
    
    args = parser.parse_args()
    
    names = []
    
    # Get names from various sources
    if args.name:
        names.append(args.name)
    elif args.file:
        with open(args.file, 'r') as f:
            names = [line.strip() for line in f if line.strip()]
    elif not sys.stdin.isatty():
        names = [line.strip() for line in sys.stdin if line.strip()]
    else:
        parser.print_help()
        sys.exit(1)
    
    all_emails = []
    
    for name in names:
        parts = name.split()
        if len(parts) < 2:
            print(f"[!] Skipping '{name}' - need first and last name", file=sys.stderr)
            continue
        
        first = " ".join(parts[:-1])
        last = parts[-1]
        
        if args.pattern:
            # Use single pattern
            pattern = args.pattern.lower()
            first_clean = first.split()[0].lower()
            last_clean = last.lower()
            
            email = pattern.replace("first", first_clean)
            email = email.replace("last", last_clean)
            email = email.replace("f", first_clean[0])
            email = email.replace("l", last_clean[0])
            
            all_emails.append(f"{email}@{args.domain}")
        else:
            # Generate all patterns
            emails = generate_emails(first, last, args.domain)
            all_emails.extend(emails)
    
    # Remove duplicates while preserving order
    seen = set()
    unique_emails = []
    for email in all_emails:
        if email not in seen:
            seen.add(email)
            unique_emails.append(email)
    
    # Output
    if args.output:
        with open(args.output, 'w') as f:
            f.write('\n'.join(unique_emails) + '\n')
        print(f"[+] Generated {len(unique_emails)} emails to {args.output}")
    else:
        for email in unique_emails:
            print(email)


if __name__ == "__main__":
    main()
