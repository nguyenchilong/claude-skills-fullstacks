# Realtime Standards

---

# Core Principles

Realtime systems SHOULD:

- remain resilient
- remain authenticated
- remain observable
- remain scalable
- remain reconnect-safe

Applications MUST:

- validate incoming payloads
- validate auth state
- handle disconnects safely
- support retry strategies intentionally

---

# Supported Realtime Technologies

Applications MAY support:

- WebSocket
- Socket.IO
- SSE
- gRPC streams
- MQTT when required

Selection SHOULD depend on:

- latency requirements
- infrastructure requirements
- transport compatibility
- scalability needs

---

# Architecture Standards

Realtime layers SHOULD be separated:

```text
presentation
service/client
transport
serialization
```

Avoid:

- websocket logic directly inside widgets
- transport logic inside UI components

---

# Authentication Standards

Realtime connections MUST:

- authenticate users
- validate tokens
- support token refresh
- close invalid sessions safely

Avoid:

- anonymous sensitive channels
- long-lived expired sessions

---

# Connection Lifecycle Standards

Connections SHOULD support:

- connect
- reconnect
- disconnect
- retry backoff
- heartbeat/ping
- graceful shutdown

---

# Reconnect Standards

Reconnect systems SHOULD:

- use exponential backoff
- avoid reconnect storms
- support offline detection
- support manual reconnect

Example strategy:

```text
1s -> 2s -> 5s -> 10s -> 30s
```

---

# Heartbeat Standards

Connections SHOULD:

- send heartbeat signals
- detect stale connections
- terminate dead sockets safely

---

# Event Naming Standards

Event names SHOULD:

```text
feature.action
```

Examples:

```text
chat.messageCreated
notification.received
order.updated
```

Avoid:

```text
msg
update
socket1
```

---

# Event Payload Standards

Payloads SHOULD:

- remain typed
- remain versioned
- remain minimal
- avoid sensitive unnecessary fields

Example:

```json
{
  "event": "chat.messageCreated",
  "data": {
    "messageId": 1
  }
}
```

---

# Serialization Standards

Applications SHOULD:

- validate JSON payloads
- reject malformed payloads
- support schema evolution safely

---

# Queueing Standards

Realtime systems SHOULD:

- support event buffering
- support offline queues
- support replay-safe behavior

---

# Offline Standards

Applications SHOULD:

- queue outbound events when offline
- sync safely after reconnect
- avoid duplicate event execution

---

# Idempotency Standards

Realtime mutations SHOULD:

- support idempotency keys
- avoid duplicate writes
- tolerate reconnect retries

---

# Presence Standards

Presence systems SHOULD:

- debounce updates
- expire stale sessions
- support multi-device presence

---

# Notification Standards

Realtime notification systems SHOULD:

- support unread counts
- support deduplication
- support background handling

---

# Chat Standards

Realtime chat systems SHOULD:

- support optimistic UI
- support message acknowledgment
- support ordering guarantees
- support retry handling

---

# Security Standards

Realtime systems MUST:

- validate authorization
- isolate channels correctly
- avoid exposing unauthorized events
- sanitize payloads

Avoid:

- trusting client event payloads blindly
- exposing admin channels publicly

---

# Multi-Device Standards

Applications SHOULD:

- support session synchronization
- support concurrent device updates
- support device-specific state when required

---

# Scaling Standards

Large-scale realtime systems SHOULD:

- support horizontal scaling
- support distributed event brokers
- support sticky sessions when needed

---

# Broker Standards

Applications MAY integrate:

- NATS
- Kafka
- Redis Pub/Sub
- RabbitMQ

Transport abstractions SHOULD remain isolated.

---

# GraphQL Subscription Standards

GraphQL subscriptions SHOULD:

- validate auth
- support reconnect handling
- support cursor synchronization

---

# Mobile Lifecycle Standards

Applications SHOULD:

- pause unnecessary realtime work in background
- resume safely after foreground restore
- refresh stale connections on resume

---

# Performance Standards

Realtime systems SHOULD:

- minimize payload size
- batch events when appropriate
- debounce noisy updates
- avoid unnecessary rebuilds

---

# Logging Standards

Realtime logging SHOULD:

- log lifecycle changes
- log reconnect attempts
- avoid sensitive payloads

---

# Metrics Standards

Applications SHOULD monitor:

- connection failures
- reconnect frequency
- message latency
- dropped events
- duplicate events

---

# Testing Standards

Realtime systems MUST support:

- reconnect tests
- disconnect tests
- auth expiration tests
- duplicate event tests
- malformed payload tests

---

# AI Agent Rules

Generated realtime systems MUST:

- support authenticated transports
- support reconnect handling
- support retry-safe flows
- support typed payloads
- support offline-safe queues
- support scalable event architecture
