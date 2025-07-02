# 4️⃣ Bounded Context Map

```mermaid
graph LR
  OrderBC("Order BC")
  InspectionBC("Inspection BC")
  MediaBC("Media BC")
  ReportingBC("Reporting BC")

  OrderBC --"VIN, DeliverySlot"--> InspectionBC
  InspectionBC --"FaultSummary"--> ReportingBC
  InspectionBC --"UploadToken"--> MediaBC
  MediaBC --"MediaLink"--> InspectionBC
```

