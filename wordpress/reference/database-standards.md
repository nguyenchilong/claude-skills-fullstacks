# WordPress Database Standards

## Purpose

Defines enterprise database architecture rules.

---

# Schema Standards

Database structures SHOULD:
- remain normalized when practical
- avoid excessive meta abuse
- document relationships clearly

---

# Naming Standards

Tables SHOULD:
- use prefixes correctly
- remain descriptive
- avoid ambiguous names

---

# Column Standards

Columns SHOULD:
- remain typed correctly
- include timestamps
- include indexes where appropriate

---

# Comment Standards

Important fields SHOULD include comments.

Examples:
- status fields
- audit fields
- foreign keys
- business identifiers

---

# Migration Standards

Database changes SHOULD:
- remain versioned
- remain reversible
- avoid destructive defaults

---

# Indexing Standards

Indexes SHOULD exist for:
- foreign keys
- search fields
- frequently queried columns

---

# Query Standards

Queries SHOULD:
- remain optimized
- avoid N+1 patterns
- avoid unbounded scans

---

# Backup Standards

Production DBs MUST:
- support backups
- support restore testing
- support retention policies

---

# AI Agent Rules

Generated DB logic MUST:
- remain optimized
- remain indexed
- remain migration-safe

---

# FINAL RULE

Database integrity is critical infrastructure.
