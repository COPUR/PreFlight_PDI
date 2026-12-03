# Tesla Delivery Companion

A cross‑platform (iOS & Android) mobile application that helps new Tesla owners perform a thorough **Pre‑Delivery Inspection (PDI)** on delivery day.  The companion app guides users through a configurable checklist, captures photo/video evidence of any faults, records a digital signature, and mails a signed PDF report to the Tesla sales representative and the owner, with all media stored in Google Drive.

---

## ✨ Key Features

| Feature                        | Description                                                                                                                                                               |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Order tracking**             | Reads order & vehicle status via Tesla OAuth 2.0 + Fleet API.                                                                                                             |
| **Customisable PDI checklist** | Quick **10‑item** or full **30‑item** (default **52‑item** Model Y) templates; server‑side definitions allow future updates without app releases.                         |
| **Media capture & upload**     | Up to **5 photos** or **1 ≤2‑min video** per failed item. Media is compressed on‑device, uploaded via Google Drive **resumable uploads**, and served back as HTTPS links. |
| **Offline‑first**              | Uses SQLite/MMKV for local cache so the full inspection works with no connectivity; automatically syncs when online.                                                      |
| **PDF generator**              | Server‑side [`pdf-lib`](https://pdf-lib.js.org/) composes a < 10 MB report with checklist results, signatures, and Drive links.                                           |
| **E‑mail dispatch**            | Sends the PDF to the Tesla sales rep (To) and owner (Cc) through SendGrid.                                                                                                |
| **Secure storage**             | Access & refresh tokens are encrypted in device keychain; backend stores only hashed logs.                                                                                |
| **Telemetry**                  | Centralised logging (Sentry/Datadog) for both mobile and backend.                                                                                                         |

---

## 🏗️ Project Structure

```
repo
├── app/                 # React‑Native source (TypeScript)
│   ├── components/      # ChecklistScreen, MediaCapture, SignaturePad …
│   └── hooks/
├── backend/             # Node.js (Express + TypeScript)
│   ├── src/routes/      # /order, /checklist, /pdf, /mail
│   └── src/services/    # Tesla, Drive, SendGrid helpers
├── infra/               # Terraform / CDK / Helm charts (optional)
├── prisma/              # DB schema & migrations (if using Postgres)
├── docs/                # Additional docs & images
└── README.md            # ← you are here
```

### Architecture Diagrams

| Diagram                 | File                                                 |
| ----------------------- | ---------------------------------------------------- |
| **Component diagram**   | [`docs/02_container.md`](./docs/02_container.md)     |
| **Integration diagram** | [`docs/01_context.md`](./docs/01_context.md)         |
| **Sequence diagram**    | [`docs/05_sequence_e2e.md`](./docs/05_sequence_e2e.md) |

GitHub natively renders Mermaid—open any of the files above to view the diagrams.

---

## 🛠️ Tech Stack

* **Mobile:** React Native 0.74 (bare workflow), TypeScript, React Navigation 7, Expo modules, MMKV
* **Backend:** Node.js 20, Express, TypeScript, pdf‑lib, Sharp, Google Drive & SendGrid SDKs
* **Database:** PostgreSQL (can swap for DynamoDB)
* **CI/CD:** GitHub Actions + Expo EAS for mobile; Docker/Kubernetes or Render/Heroku for backend

---

## 🚀 Getting Started

### Prerequisites

* **Node.js ≥ 20** & `npm`, `pnpm`, or `yarn`
* **Xcode** (for iOS simulator) & **Android Studio** (for emulator)
* **Expo CLI** `npm i -g expo-cli`
* A **Tesla developer account** approved for Fleet API
* **Google Cloud** project with Drive API enabled + service‑account JSON key
* **SendGrid** account with an API key

### Environment Variables

Create two env files and keep them out of version control:

```bash
# app/.env
TESLA_CLIENT_ID=xxxxxxxxxxxxx
TESLA_REDIRECT_URI=tesladelivery://oauth
```

```bash
# backend/.env
PORT=4000
BASE_URL=https://api.yourdomain.com
DATABASE_URL=postgresql://user:pass@host:5432/tesla_pdi
TESLA_CLIENT_ID=xxxxxxxx
TESLA_CLIENT_SECRET=xxxxxxxx
GOOGLE_DRIVE_CREDENTIALS="{…base64 json…}"
SENDGRID_API_KEY=SG.xxxxx
```

### Running Locally

```bash
# 1. Mobile
cd app
pnpm install
expo start

# 2. Backend
cd ../backend
pnpm install
pnpm run dev
```

Open `http://localhost:4000/health` to confirm backend is running.

---

## ✍️ Scripts

| Script             | Location             | Purpose                         |
| ------------------ | -------------------- | ------------------------------- |
| `expo start`       | `app/`               | Run app in Expo/dev‑client      |
| `pnpm run ios`     | `app/`               | Build & launch iOS simulator    |
| `pnpm run android` | `app/`               | Build & launch Android emulator |
| `pnpm run test`    | `app/` or `backend/` | Jest unit tests                 |
| `pnpm run lint`    | both                 | ESLint + Prettier               |

---

## 📦 Deployment

1. **Mobile:** Configure `eas.json` and run `eas build --profile production`.
   Upload artifacts to App Store Connect & Google Play.
2. **Backend:** Build Docker image and deploy via CI to your Kubernetes cluster or PaaS (Render, Fly.io, Heroku).
   Ensure the following secrets are set: `TESLA_CLIENT_ID`, `TESLA_CLIENT_SECRET`, `GOOGLE_DRIVE_CREDENTIALS`, `SENDGRID_API_KEY`, `DATABASE_URL`.

---

## 🤝 Contributing

1. Fork the repo and create your branch: `git checkout -b feature/my‑feature`
2. Commit your changes: `git commit -m "feat: add amazing feature"`
3. Push to the branch: `git push origin feature/my‑feature`
4. Open a Pull Request.

Please follow Conventional Commits and make sure `pnpm run lint && pnpm run test` passes.

---

## 📄 License

MIT © 2025 Your Name or Company

---

## 🙏 Acknowledgements

* Tesla for the Fleet API & vehicle data
* Google for Drive storage
* SendGrid for transactional e‑mail
* Contributors to React Native, Expo, and the open‑source community
