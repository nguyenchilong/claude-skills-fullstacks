# WebSocket Template

```go
package websocket

import (
    "log"
    "net/http"
    "time"

    "github.com/gin-gonic/gin"
    "github.com/gorilla/websocket"
)

var upgrader = websocket.Upgrader{
    ReadBufferSize:  1024,
    WriteBufferSize: 1024,
    CheckOrigin: func(request *http.Request) bool {
        return true
    },
}

// Client represents a websocket client.
type Client struct {
    Connection *websocket.Conn

    UserID string

    Send chan []byte
}

// Hub manages websocket clients.
type Hub struct {
    Clients map[*Client]bool

    Broadcast chan []byte

    Register chan *Client

    Unregister chan *Client
}

// NewHub creates a new websocket hub.
func NewHub() *Hub {
    return &Hub{
        Clients:    make(map[*Client]bool),
        Broadcast:  make(chan []byte),
        Register:   make(chan *Client),
        Unregister: make(chan *Client),
    }
}

// Run starts websocket hub processing.
func (hub *Hub) Run() {
    for {
        select {
        case client := <-hub.Register:
            hub.Clients[client] = true

        case client := <-hub.Unregister:
            if _, exists := hub.Clients[client]; exists {
                delete(hub.Clients, client)
                close(client.Send)
            }

        case message := <-hub.Broadcast:
            for client := range hub.Clients {
                select {
                case client.Send <- message:
                default:
                    close(client.Send)
                    delete(hub.Clients, client)
                }
            }
        }
    }
}

// HandleConnection handles websocket upgrades.
func HandleConnection(hub *Hub) gin.HandlerFunc {
    return func(context *gin.Context) {
        connection, err := upgrader.Upgrade(
            context.Writer,
            context.Request,
            nil,
        )
        if err != nil {
            log.Println(err)
            return
        }

        client := &Client{
            Connection: connection,
            Send:       make(chan []byte, 256),
        }

        hub.Register <- client

        go client.WritePump()
        go client.ReadPump(hub)
    }
}

// ReadPump reads websocket messages.
func (client *Client) ReadPump(hub *Hub) {
    defer func() {
        hub.Unregister <- client
        client.Connection.Close()
    }()

    client.Connection.SetReadLimit(1024 * 1024)

    _ = client.Connection.SetReadDeadline(time.Now().Add(60 * time.Second))

    client.Connection.SetPongHandler(func(string) error {
        return client.Connection.SetReadDeadline(
            time.Now().Add(60*time.Second),
        )
    })

    for {
        _, message, err := client.Connection.ReadMessage()
        if err != nil {
            break
        }

        hub.Broadcast <- message
    }
}

// WritePump writes websocket messages.
func (client *Client) WritePump() {
    ticker := time.NewTicker(30 * time.Second)

    defer func() {
        ticker.Stop()
        client.Connection.Close()
    }()

    for {
        select {
        case message, ok := <-client.Send:
            _ = client.Connection.SetWriteDeadline(
                time.Now().Add(10*time.Second),
            )

            if !ok {
                _ = client.Connection.WriteMessage(
                    websocket.CloseMessage,
                    []byte{},
                )
                return
            }

            if err := client.Connection.WriteMessage(
                websocket.TextMessage,
                message,
            ); err != nil {
                return
            }

        case <-ticker.C:
            _ = client.Connection.SetWriteDeadline(
                time.Now().Add(10*time.Second),
            )

            if err := client.Connection.WriteMessage(
                websocket.PingMessage,
                nil,
            ); err != nil {
                return
            }
        }
    }
}
```

---

# WebSocket Standards

Realtime systems SHOULD:

- remain event-driven
- support graceful disconnects
- support heartbeats/pings
- support reconnect workflows

---

# Authentication Standards

WebSocket connections MUST:

- validate authentication
- validate JWT/session tokens
- validate tenant access

Avoid anonymous production sockets unless intentionally public.

---

# Authorization Standards

Realtime systems SHOULD:

- validate room access
- validate channel subscriptions
- validate event permissions

---

# Security Standards

WebSocket systems MUST:

- validate incoming payloads
- rate limit events
- restrict oversized payloads
- prevent unauthorized broadcasts

---

# Event Standards

Events SHOULD:

- use explicit names
- support versioning
- remain backward-compatible when public

Example:

```json
{
  "event": "user.created",
  "payload": {}
}
```

---

# Message Validation Standards

Incoming websocket payloads SHOULD:

- validate schema
- validate required fields
- validate message size

---

# Connection Lifecycle Standards

Connections SHOULD support:

- reconnect handling
- disconnect cleanup
- heartbeat validation
- timeout detection

---

# Room Standards

Rooms/channels SHOULD:

- remain tenant-aware
- support scoped broadcasting
- avoid global unrestricted broadcasts

---

# Scaling Standards

Large realtime systems SHOULD support:

- Redis pub/sub
- NATS
- Kafka
- horizontal scaling

---

# SSE Compatibility Standards

Realtime architecture SHOULD support:

- websocket fallback
- SSE fallback when required

---

# Mobile Compatibility Standards

Realtime systems SHOULD:

- minimize payload sizes
- support reconnect-safe flows
- support offline recovery

---

# Performance Standards

Realtime systems SHOULD:

- avoid blocking writes
- avoid excessive allocations
- support buffered channels

---

# Observability Standards

Realtime systems SHOULD support:

- connection metrics
- latency metrics
- disconnect tracking
- error metrics

---

# Queue/Event Standards

Realtime broadcasts SHOULD support:

- async event pipelines
- queue-based fanout
- retry-safe event handling

---

# GraphQL Subscription Standards

GraphQL subscriptions SHOULD:

- validate auth per subscription
- validate tenant access
- support scalable fanout

---

# AI Agent Rules

Generated websocket systems MUST:

- support auth validation
- support reconnect workflows
- support heartbeat handling
- support scalable fanout
- support observability
- support secure realtime communication
