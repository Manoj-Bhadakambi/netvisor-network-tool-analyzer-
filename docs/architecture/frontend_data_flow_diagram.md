# NetVisor Frontend Data Flow Architecture

This document illustrates the data flow architecture of the **NetVisor** frontend application built with **React**, **Vite**, **Zustand / Context API**, **TanStack React Query**, **Axios**, and **Socket.IO Client**.

---

## 1. High-Level Data Flow Diagram

```mermaid
flowchart TD
    subgraph Browser ["User Browser / Client"]
        subgraph UI ["UI Layer (React 18)"]
            App["App Component (Routing & Suspense)"]
            Pages["Pages (Dashboard, Devices, Threats, DPI, Agents, Logs)"]
            Components["Reusable Components & Charts (Chart.js, Framer Motion)"]
        end

        subgraph Guard ["Security & Routing"]
            Router["React Router (BrowserRouter)"]
            ProtectedRoute["ProtectedRoute (Role Guard & Auth Check)"]
        end

        subgraph State ["Global & Local State Management"]
            AuthProvider["AuthProvider (Auth State & Refresh)"]
            ImmersionProvider["ImmersionProvider (Theme Engine & Aesthetics)"]
            ReactQueryCache["TanStack Query Cache (API Data Caching)"]
        end

        subgraph Hooks ["Custom Data Hooks"]
            useAuth["useAuth Hook"]
            useWebSocket["useWebSocket Hook"]
            useVisPolling["useVisibilityPolling Hook"]
            useImmersion["useImmersion Hook"]
        end

        subgraph Service ["Network / Communication Layer"]
            AxiosClient["Axios REST Client (Interceptors, XSRF, Session)"]
            SocketClient["Socket.IO Client Singleton (socket.js)"]
        end
    end

    subgraph Backend ["NetVisor Backend Services"]
        Gateway REST API ["Backend Gateway (FastAPI / REST API)"]
        WebSocket Gateway ["WebSocket Server (Real-time Stream Engine)"]
    end

    %% User interaction and routing
    App --> Router
    Router --> ProtectedRoute
    ProtectedRoute --> Pages
    Pages --> Components

    %% Context & State bindings
    AuthProvider <--> useAuth
    ImmersionProvider <--> useImmersion
    Pages --> useAuth
    Pages --> useImmersion

    %% Data fetching hooks
    Pages --> useWebSocket
    Pages --> useVisPolling
    Pages --> ReactQueryCache

    %% Service connections
    useWebSocket <--> SocketClient
    useVisPolling --> AxiosClient
    ReactQueryCache --> AxiosClient
    AuthProvider --> AxiosClient

    %% Network I/O
    AxiosClient <== "HTTP/REST API Calls (XSRF Cookies / Credentials)" ==> Gateway REST API
    SocketClient <== "WebSocket Connections & Real-time Events" ==> WebSocket Gateway
```

---

## 2. Real-Time Data Flow (WebSocket Stream)

The Socket.IO manager ([socket.js](file:///c:/Users/USER/Desktop/Network/frontend/src/socket.js)) acts as a singleton client connecting to the real-time gateway. Components use the custom [`useWebSocket`](file:///c:/Users/USER/Desktop/Network/frontend/src/hooks/useWebSocket.js) hook to subscribe to topics and auto-clean listeners on unmount.

```mermaid
sequenceDiagram
    autonumber
    participant UI as Page / Component (e.g. DashboardPage)
    participant Hook as useWebSocket Hook
    participant Socket as Socket.IO Singleton (socket.js)
    participant WS as Backend WebSocket Gateway

    UI->>Hook: useWebSocket(topic, onData)
    Hook->>Socket: subscribeRealtimeStatus(setStatus)
    Hook->>Socket: ensureRealtimeConnection()
    alt Connection Not Established
        Socket->>WS: Handshake & Connect (transports: ['websocket', 'polling'])
        WS-->>Socket: connect_ack
        Socket->>Hook: emitStatus('connected')
    end
    Hook->>Socket: subscribeRealtimeEvent(topic, handler)
    Socket->>Socket: socket.on(topic, handler)

    loop Real-time Packet / Alert Stream
        WS->>Socket: Emit event (e.g., 'packet_burst', 'threat_alert', 'agent_status')
        Socket->>Hook: Trigger registered listener callback
        Hook->>UI: Update component state / re-render visual charts
    end

    Note over UI, Socket: Component unmounts
    UI->>Hook: Cleanup effect
    Hook->>Socket: socket.off(topic, handler) & unsubscribe status
```

---

## 3. REST Data Flow & Tab-Visibility Polling

Data requests use the Axios instance ([api.js](file:///c:/Users/USER/Desktop/Network/frontend/src/services/api.js)). Polling views utilize [`useVisibilityPolling`](file:///c:/Users/USER/Desktop/Network/frontend/src/hooks/useVisibilityPolling.js) to pause background HTTP requests when the tab is hidden, preventing unnecessary CPU and server load.

```mermaid
sequenceDiagram
    autonumber
    participant Tab as Browser Tab Visibility
    participant Page as React Page Component
    participant Poll as useVisibilityPolling Hook
    participant Axios as Axios API Client (api.js)
    participant API as Backend FastAPI Gateway

    Page->>Poll: useVisibilityPolling(fetchData, intervalMs)
    
    loop Active Interval
        alt Tab is Visible
            Poll->>Page: Trigger callback()
            Page->>Axios: Call API service (e.g. getDevices(), getLogs())
            Axios->>API: GET /api/v1/... (with XSRF token & session cookies)
            API-->>Axios: HTTP 200 OK (JSON Payload)
            Axios->>Axios: Data transform (parseTimestamp, parseByteValue)
            Axios-->>Page: Return normalized data
            Page->>Page: Update React State / React Query Cache -> UI Render
        else Tab Hidden (backgrounded)
            Tab-->>Poll: document.visibilityState == 'hidden'
            Note over Poll: Interval execution skipped
        end
    end

    alt 401 / 403 Unauthorized Interceptor
        Axios-->>Page: HTTP 401 Unauthorized
        Axios->>Axios: Response Interceptor redirects window.location to /login
    end
```

---

## 4. State Management & Auth Flow

Authentication is bootstrapped globally by [`AuthProvider`](file:///c:/Users/USER/Desktop/Network/frontend/src/context/AuthContext.jsx).

```mermaid
flowchart LR
    subgraph Bootstrap ["App Initialization"]
        Main["main.jsx"] --> App["App.jsx"]
        App --> Immersion["ImmersionProvider"]
        Immersion --> Auth["AuthProvider"]
    end

    subgraph AuthLifecycle ["Auth Lifecycle"]
        Auth --> getCurrentUser["authService.getCurrentUser()"]
        getCurrentUser -- "Authenticated User" --> SetUser["setUser(data)"]
        SetUser --> ConnectWS["ensureRealtimeConnection(true)"]
        getCurrentUser -- "Unauthenticated / Error" --> ClearUser["setUser(null)"]
    end

    subgraph Guards ["Route Guards"]
        ClearUser --> RedirectLogin["Redirect to /login"]
        SetUser --> CheckRole{"Check user.role against allowedRoles"}
        CheckRole -- "Authorized" --> RenderRoute["Render Protected Page Component"]
        CheckRole -- "Unauthorized" --> RedirectLogin
    end
```

---

## 5. Summary of Key Data Flow Layers

| Layer | Primary Files / Modules | Core Responsibilities |
| :--- | :--- | :--- |
| **Routing & Protection** | [`App.jsx`](file:///c:/Users/USER/Desktop/Network/frontend/src/App.jsx) | Handles lazy routing, code splitting with `React.Suspense`, role-based route protection via `ProtectedRoute`. |
| **Authentication Context** | [`AuthContext.jsx`](file:///c:/Users/USER/Desktop/Network/frontend/src/context/AuthContext.jsx), [`useAuth.js`](file:///c:/Users/USER/Desktop/Network/frontend/src/hooks/useAuth.js) | Manages current session state (`user`, `isAdmin`), triggers WebSocket reconnects upon authentication. |
| **Theme & Aesthetic State** | [`ImmersionProvider.jsx`](file:///c:/Users/USER/Desktop/Network/frontend/src/immersion/engine/ImmersionProvider.jsx) | Controls visual theme engine (Cyberpunk, Whiteboard, Dark mode) across canvas and styles. |
| **Real-time Event Engine** | [`socket.js`](file:///c:/Users/USER/Desktop/Network/frontend/src/socket.js), [`useWebSocket.js`](file:///c:/Users/USER/Desktop/Network/frontend/src/hooks/useWebSocket.js) | Socket.IO connection manager supporting automatic reconnects, topic subscriptions, and status listeners. |
| **REST Communication & Transforms** | [`api.js`](file:///c:/Users/USER/Desktop/Network/frontend/src/services/api.js) | Centralized Axios instance with XSRF protection, 401 auto-redirection, byte formatting (`formatByteValue`), runtime string formatting. |
| **Resource Optimization** | [`useVisibilityPolling.js`](file:///c:/Users/USER/Desktop/Network/frontend/src/hooks/useVisibilityPolling.js) | Page tab-visibility listener that pauses repetitive polling timers when the application tab is not active. |
