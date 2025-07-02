# 6️⃣ Security Data‑Flow

```mermaid
flowchart TB
  User -->|TLS| Mobile
  Mobile -->|TLS| Backend
  Backend -->|TLS+JWT| Tesla
  Backend -->|TLS+SA| Drive
  Backend -->|TLS+API| SendGrid

  classDef boundary fill:#f0f8ff,stroke:#000;
  class Mobile,Backend boundary;
```

