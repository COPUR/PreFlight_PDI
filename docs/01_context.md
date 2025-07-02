# 1️⃣ Context Diagram (C4 L1)

```mermaid
graph TD
  subgraph "End Users"
    User[Driver / New Owner]
    Admin[Ops & Support]
  end

  MobileApp["Tesla Delivery Companion\n(React Native)"]
  Backend["Backend API\n(Node.js)"]
  TeslaAPI[("Tesla Fleet API\n(OAuth 2.0)")]
  Drive[("Google Drive\nService‑Acct")]
  SendGrid[(SendGrid Mail)]
  Monitoring[(Telemetry / Sentry / Datadog)]

  User -->|iOS / Android| MobileApp
  Admin -->|Web| MobileApp
  MobileApp -->|HTTPS REST| Backend
  Backend -->|PKCE flow| TeslaAPI
  Backend -->|Resumable upload| Drive
  Backend -->|Mail Send| SendGrid
  MobileApp -.-> Monitoring
  Backend --> Monitoring
```

