# WebSocket / Realtime Standards

Realtime systems MUST:

- remain scalable
- remain secure
- support reconnects
- support authorization
- support observability

Supported realtime transports may include:

- WebSocket
- Socket.IO
- SSE
- GraphQL subscriptions

---

# Core Principles

Realtime systems should:

- remain event-driven
- avoid blocking operations
- support horizontal scaling
- support distributed messaging

Avoid tightly coupling realtime systems to single-node memory state.

---

# Recommended Structure

```text
app/
  websocket/
    handlers/
    events/
    managers/
    schemas/
```

---

# Example WebSocket Endpoint

```python
from fastapi import APIRouter
from fastapi import WebSocket
from fastapi import WebSocketDisconnect

router = APIRouter()


@router.websocket('/ws')
async def websocket_endpoint(websocket: WebSocket):
    await websocket.accept()

    try:
        while True:
            message = await websocket.receive_text()

            await websocket.send_json(
                {
                    'event': 'MessageReceived',
                    'data': message,
                },
            )

    except WebSocketDisconnect:
        pass
```

---

# Authentication Standards

Realtime systems MUST:

- authenticate connections
- validate JWT tokens
- validate tenant boundaries
- validate channel permissions

Avoid unauthenticated privileged events.

---

# Event Standards

Events should contain:

```json
{
  "event": "OrderUpdated",
  "data": {},
  "timestamp": "2026-05-15T10:00:00Z"
}
```

Avoid inconsistent event structures.

---

# Event Naming Standards

Event names should use:

```text
PascalCase
```

Examples:

```text
UserConnected
OrderUpdated
ChatMessageCreated
```

---

# Payload Validation Standards

Realtime payloads MUST:

- validate schema
- validate size
- validate permissions
- reject malformed events

---

# Scaling Standards

Realtime systems should support:

- Redis pub/sub
- NATS
- Kafka
- distributed event brokers

Avoid in-memory-only scaling strategies.

---

# Presence Standards

Presence systems should:

- support disconnect handling
- support heartbeat/ping
- support stale connection cleanup

---

# Queue Standards

Heavy realtime workflows should:

- enqueue background processing
- avoid blocking socket handlers
- support retries

---

# SSE Standards

SSE endpoints should:

- support reconnects
- support heartbeat events
- support auth validation

Recommended for:

- dashboards
- notifications
- lightweight realtime updates

---

# GraphQL Subscription Standards

Subscriptions should:

- validate authorization
- validate tenant isolation
- support scalable brokers

---

# Security Standards

Realtime systems MUST:

- limit payload size
- limit event rates
- validate origins
- isolate private channels

---

# Logging Standards

Realtime logs should include:

- connection ID
- request ID
- actor ID
- event type

Avoid excessive payload logging.

---

# Observability Standards

Realtime systems should expose:

- connection counts
- event throughput
- error metrics
- reconnect metrics

---

# AI Agent Rules

Generated realtime systems MUST:

- support authentication
- support horizontal scaling
- support distributed messaging
- support event validation
- support reconnect handling
- support observability
- avoid blocking socket operations
- avoid insecure anonymous channels
