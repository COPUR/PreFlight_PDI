# 2️⃣ Container Diagram (C4 L2)

```mermaid
graph LR
  subgraph "Mobile"
    RNApp[React‑Native Bundle]
    Cache[(SQLite / MMKV)]
    Keychain[(Keychain / Keystore)]
  end

  subgraph "Server"
    APIGW[API Gateway\nTLS + rate‑limit]
    Express[Express App]
    Worker[Queue Worker]
    DB[(PostgreSQL)]
  end

  RNApp --> APIGW
  APIGW --> Express
  Express --> DB
  Express <--> Worker
  Express -->|events| Monitoring

  %% external
  Express --> TeslaAPI
  Express --> Drive
  Express --> SendGrid
```

