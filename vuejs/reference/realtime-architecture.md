# Real-Time Architecture (Vue 3)

## Overview

This document defines the real-time communication system for enterprise Vue applications.

Supports:

- WebSocket
- Socket.io
- Server-Sent Events (SSE)

---

# Core Principles

- ALL real-time connections MUST be centralized
- EACH module MUST NOT create its own socket instance
- CONNECTIONS MUST support auto-reconnect

---

# Architecture

```
UI Layer
  ↓
Realtime Composable
  ↓
Realtime Manager
  ↓
Socket / SSE / WebSocket Client
```

---

# Connection Manager

```ts
class RealtimeManager {
  private socket: any;

  connect(url: string) {
    this.socket = new WebSocket(url);
  }

  on(event: string, handler: Function) {
    this.socket.addEventListener(event, handler);
  }

  emit(event: string, data: any) {
    this.socket.send(JSON.stringify({ event, data }));
  }

  disconnect() {
    this.socket.close();
  }
}
```

---

# Rules

- MUST support reconnect strategy
- MUST handle network interruption gracefully
- MUST support event namespaces per module

---

# Event Handling

- Events MUST be namespaced:

```
user:updated
chat:message
order:status
```

- MUST avoid global event pollution

---

# Performance Rules

- MUST throttle high-frequency events
- MUST batch updates when possible

---

# Security Rules

- MUST validate incoming events
- MUST ignore unknown event types

---

# Offline Handling

- MUST queue events when offline
- MUST sync on reconnect

---

# AI Agent Rules

- NEVER create multiple socket instances
- ALWAYS centralize realtime logic
- ALWAYS enforce event validation
