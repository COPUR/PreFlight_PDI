# 5️⃣ End‑to‑End Sequence (Delivery Day)

```mermaid
sequenceDiagram
  participant User
  participant App as ReactNativeApp
  participant Cache as OfflineCache
  participant APIGW as Gateway
  participant BE as Backend
  participant Tesla as TeslaAPI
  participant Drive
  participant Mail as SendGrid

  User ->> App: Start PDI
  App ->> Cache: loadChecklist()
  Cache -->> App: checklist
  loop each item
    User ->> App: mark pass/fail
  end
  alt Item failed
    App ->> App: capture photo/video
    App ->> Cache: save media
  end
  User ->> App: sign
  alt Offline
    App ->> Cache: queue submit
  else Online
    App ->> APIGW: POST /inspection
    APIGW ->> BE
    BE ->> Drive: upload media (resumable)
    BE ->> Tesla: fetch order/user email
    BE ->> Drive: create PDF
    BE ->> Mail: send PDF
    BE -->> App: status 204
    App ->> Cache: purge local media
  end
  App -->> User: Success screen
```

