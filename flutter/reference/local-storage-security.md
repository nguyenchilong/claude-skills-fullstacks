# Local Storage Security Standards

---

# Core Principles

Local storage MUST be treated as:

```text
untrusted storage
```

Applications MUST:

- minimize sensitive storage
- encrypt or hash sensitive data
- validate cached data integrity
- clear invalid/stale data safely

---

# Storage Types

Applications MAY use:

- secure storage
- encrypted databases
- encrypted shared preferences
- local cache systems

Avoid insecure plain-text storage for secrets.

---

# Sensitive Data Standards

Sensitive data includes:

- JWTs
- refresh tokens
- API tokens
- PII
- session identifiers
- payment metadata

Sensitive data SHOULD:

- use secure storage
- use encryption when applicable
- avoid long retention periods

---

# Token Storage Standards

Authentication tokens SHOULD:

- use platform-secure storage
- validate expiration before use
- rotate safely

Avoid:

- storing tokens in plain SharedPreferences
- logging tokens

---

# Cache Standards

Caches SHOULD:

- support expiration
- support invalidation
- support integrity validation
- remain minimal

Avoid unbounded caches.

---

# Hash Validation Standards

Integrity-sensitive payloads SHOULD:

- include hashes/checksums
- validate before reuse

Example:

```text
sha256(payload)
```

---

# Encryption Standards

Encryption SHOULD:

- use platform-supported crypto
- avoid custom crypto algorithms
- rotate keys safely when applicable

---

# Offline Data Standards

Offline storage SHOULD:

- minimize sensitive payloads
- support secure deletion
- support sync reconciliation

---

# Secure Deletion Standards

Applications SHOULD:

- clear auth data on logout
- clear invalid sessions
- clear revoked credentials

---

# Root/Jailbreak Standards

High-security applications MAY:

- detect rooted devices
- detect jailbroken devices
- restrict sensitive actions

---

# Screenshot Standards

Sensitive screens MAY:

- block screenshots
- obscure sensitive values

---

# Clipboard Standards

Applications SHOULD:

- avoid copying secrets automatically
- clear temporary clipboard values when necessary

---

# Debug Build Standards

Debug builds SHOULD:

- separate environments clearly
- avoid production secrets
- avoid leaking sensitive logs

---

# Logging Standards

Applications MUST NOT log:

- JWTs
- passwords
- OTPs
- payment secrets
- private user data

---

# Realtime Security Standards

Realtime cached payloads SHOULD:

- validate auth state
- clear on logout
- avoid stale unauthorized reuse

---

# Push Notification Standards

Push notification payloads SHOULD:

- avoid sensitive plain-text data
- avoid full secret exposure
- support secure deep linking

---

# GraphQL Cache Standards

GraphQL caches SHOULD:

- clear sensitive entities on logout
- validate cache ownership
- support expiration

---

# Database Standards

Encrypted local databases SHOULD:

- support migrations
- support integrity validation
- support secure backup handling

---

# API Validation Standards

Applications MUST:

- validate cached API payloads
- avoid blindly trusting stale cache
- support schema validation

---

# Session Standards

Session systems SHOULD:

- support logout everywhere
- support token invalidation
- support forced refresh

---

# Device Binding Standards

High-security systems MAY:

- bind sessions to devices
- validate device fingerprints
- support risk scoring

---

# Secure Storage Recommendations

Recommended packages MAY include:

- flutter_secure_storage
- encrypted Hive setups
- encrypted Drift setups

---

# AI Agent Rules

Generated storage systems MUST:

- avoid insecure storage
- support token protection
- support cache invalidation
- support integrity validation
- support secure logout flows
- support scalable offline architectures
