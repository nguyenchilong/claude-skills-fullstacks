# Realtime Communication Standards

## Scope

This document defines enterprise realtime communication standards for:

- Socket.IO
- WebSocket
- SSE (Server-Sent Events)
- hybrid realtime architectures

---

# Core Principles

Applications MUST:

- support reconnect-safe communication
- support scalable event handling
- support authentication per connection
- avoid memory leaks in subscriptions

---

# Transport Selection

Use:

- WebSocket → bidirectional realtime
- Socket.IO → fallback + reliability
- SSE → server-to-client streaming

---

# Connection Lifecycle

Connections MUST:

- authenticate on connect
- revalidate tokens on reconnect
- cleanup on disconnect

---

# Event Naming Standards

Events SHOULD:

- be versioned
- be domain-based
- avoid ambiguous naming

Example:

```
chat.message.created.v1
user.presence.updated.v1
```

---

# Payload Standards

Event payloads MUST:

- remain minimal
- avoid sensitive data
- be versioned

---

# Reconnect Strategy

Clients SHOULD:

- use exponential backoff
- limit retry attempts
- detect stale connections

---

# Heartbeat Standards

Systems SHOULD:

- send periodic ping/pong
- detect dead connections
- cleanup stale sessions

---

# Authentication

Realtime systems MUST:

- validate JWT on connection
- reject invalid tokens
- support token refresh

---

# Authorization

Realtime events MUST:

- enforce backend permissions
- validate subscription access

---

# Channel/Room Standards

Applications SHOULD:

- isolate domains via rooms
- avoid global broadcast misuse

---

# Scaling Strategy

Realtime systems SHOULD:

- use pub/sub backends (Redis/NATS)
- support horizontal scaling
- avoid sticky-session dependency where possible

---

# Message Ordering

Systems SHOULD:

- support ordered delivery when required
- handle out-of-order events gracefully

---

# Deduplication

Clients SHOULD:

- deduplicate events using IDs
- ignore duplicate payloads

---

# Offline Handling

Clients SHOULD:

- queue events locally if needed
- resync on reconnect

---

# SSE Standards

SSE SHOULD:

- reconnect automatically
- resume via Last-Event-ID
- handle stream interruption

---

# WebSocket Standards

WebSocket systems SHOULD:

- define message envelopes
- handle binary/text messages safely

---

# Message Envelope Format

```json
{
  "event": "chat.message.created.v1",
  "timestamp": "2026-01-01T00:00:00Z",
  "data": {}
}
```

---

# Observability

Realtime systems SHOULD:

- log connection metrics
- track event throughput
- monitor latency

---

# Error Handling

Realtime systems SHOULD:

- handle disconnect errors gracefully
- retry safely
- notify user state changes

---

# Security Rules

Realtime MUST:

- validate all incoming events
- avoid trusting client payloads
- enforce server-side rules

---

# AI Agent Rules

Generated code MUST:

- avoid exposing internal channels
- validate all realtime inputs
- never bypass authentication layer
