# 7️⃣ Cloud Deployment (Azure EU)

```mermaid
graph TD
  subgraph Azure_EU[Azure / EU Region]
    LB[Layer‑4 LB]
    AKS[(AKS Cluster)]
    AKS --> WebPod[web pod]
    AKS --> WorkerPod[worker pod]
    AKS --> CronPod[cron]
    Postgres[(Azure Postgres)]
  end

  WebPod --> Postgres
  WorkerPod --> Postgres
  CronPod --> Postgres

  WebPod --> Drive & TeslaAPI & SendGrid
```
# 0️⃣ End‑to‑End Implementation Walkthrough

1. **Enterprise Context** – Identify actors (*New Owner*, *Ops*, *External APIs*).  
2. **Define Bounded Contexts** – Order, Inspection, Media, Reporting.  
3. **Create Hexagonal Skeleton** – Domain layer + ports (use `pnpm dlx` script).  
4. **Hook up Containers** – Mobile bundle, API Gateway, Express App, Worker, DB.  
5. **Integrate External Services** – Tesla OAuth, Drive resumable, SendGrid mail.  
6. **Secure Data Flow** – TLS 1.3 everywhere, Keychain storage, SA tokens.  
7. **CI/CD** – GitHub Actions → EAS (mobile) / Docker → AKS (backend).  
8. **Observability** – Sentry (RN + Node), Datadog APM, FluentBit logs.  
9. **Compliance & Guardrails** – 12‑Factor, MASVS‑L1, GDPR purge jobs.  
10. **Operate & Evolve** – Feature flags, ADRs, schema migrations.

