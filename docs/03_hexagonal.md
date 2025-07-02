# 3️⃣ Backend Hexagonal Core

```mermaid
graph TD
  subgraph "Domain"
    OrderAgg[Order Aggregate]
    InspectionAgg[Inspection Aggregate]
    MediaAgg[Media Aggregate]
    ReportAgg[Report Aggregate]
  end

  subgraph "Inbound Adapters"
    REST[REST Controller]
    Webhook[Webhook Listener]
    Cron[Scheduled Job]
  end

  subgraph "Outbound Adapters"
    TeslaPort[Tesla API Port]
    DrivePort[Drive Port]
    MailPort[Mail Port]
    DBPort[DB Port]
  end

  REST --> OrderAgg & InspectionAgg
  Webhook --> MediaAgg
  Cron --> ReportAgg

  OrderAgg --> TeslaPort
  InspectionAgg --> DBPort
  MediaAgg --> DrivePort
  ReportAgg --> MailPort
```

