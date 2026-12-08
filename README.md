# Fullstack AI Resume Analyzer — Local Hosting & Viva Guide

A full-stack AI-powered Resume Builder, Legacy PDF Importer, Portrait Background Studio, and Applicant Tracking System (ATS) Compatibility Analyzer built on the **MERN Stack (MongoDB, Express.js, React.js 18, Node.js v20)** with **Google Gemini AI** and **ImageKit** integrations.

> **Engineered according to the B.Tech (IT) Mini Project Report:**
> *"Fullstack AI Resume Analyzer"* — Department of Information Technology, G. L. Bajaj Institute of Technology & Management (GLBITM), Greater Noida.

---

## Quick Start — Host Locally in 2 Minutes

### Prerequisites
- **Node.js v22.23.5 LTS ("Jod")** — recommended exact version (minimum supported: v20.16.0). Download from [https://nodejs.org/dist/v22.23.5/](https://nodejs.org/dist/v22.23.5/)
- *(Optional)* **MongoDB Community Server / MongoDB Compass** (`mongodb://127.0.0.1:27017`) — **Not required to start!** If local `mongod` is not running, the backend automatically switches to **Zero-Config Local Persistent Mode** (`server/data/local-db.json`) so everything works out-of-the-box offline.

---

### Option A: One-Click Launcher
- **Windows:** Double-click **`start-local.bat`**
- **macOS / Linux:**
  ```bash
  chmod +x start-local.sh
  ./start-local.sh
  ```

### Option B: Manual Terminal Commands
Open a terminal inside the `ai-resume-analyzer` folder and run:

```bash
# 1. Install dependencies for root, server, and client
npm run install:all

# 2. Start both Backend (port 5000) and Frontend (port 5173)
npm run dev
```

Then open **`http://localhost:5173`** in Chrome, Edge, or Brave!

*(Optional Single-Port Production Mode on `http://localhost:5000`:)*
```bash
npm run build
npm start
```

---

## Pre-Seeded Demo Account (For Instant Testing & Viva Demo)

On first startup, the server automatically seeds a demonstration workspace with two sample resumes (**Sarthak Singh — Full Stack Engineer** and **Rahul Kumar — Data Science & AI**):

- **Demo Email:** `demo@glbitm.ac.in`
- **Demo Password:** `Demo@1234`
- *(Or click the **"Instant Demo Login"** button directly on the Sign-In screen!)*

---

## Connecting Optional Cloud Services (`server/.env` or In-App Settings)

The app works **100% locally offline** out of the box using its built-in **Local Smart NLP CAR Engine** and **Canvas Portrait Studio**. Whenever you want to connect external cloud services, either click **"Local Host & API Status"** in the Dashboard header OR edit `server/.env`:

```env
PORT=5000
JWT_SECRET=glbitm_fullstack_ai_resume_analyzer_256bit_secret_2026

# 1. MongoDB (Local mongod or MongoDB Atlas URI)
MONGODB_URI=mongodb://127.0.0.1:27017/ai-resume-analyzer

# 2. Google Gemini AI (Free key from https://aistudio.google.com/app/apikey)
GEMINI_API_KEY=your_gemini_api_key_here
GEMINI_MODEL=gemini-2.5-flash

# 3. ImageKit Cloud AI Portrait Studio (https://imagekit.io)
IMAGEKIT_PUBLIC_KEY=your_public_key
IMAGEKIT_PRIVATE_KEY=your_private_key
IMAGEKIT_URL_ENDPOINT=https://ik.imagekit.io/your_endpoint

# 4. CORS whitelist (optional). Only needed if you open the API directly from
#    another device/origin, e.g. http://192.168.1.5:5173 on your phone.
CORS_ORIGINS=http://localhost:5173,http://127.0.0.1:5173,http://localhost:5000
```

---

## Project Architecture & Report Alignment

```text
ai-resume-analyzer/
├── package.json                     # Concurrent dev/build/start scripts
├── start-local.bat / start-local.sh # One-click local launchers (Win/Mac/Linux)
├── server/                          # Tier 2: Node.js v20 + Express.js REST API
│   ├── server.js                    # Express gateway, CORS, 10MB JSON guard, static SPA host
│   ├── config/db.js                 # Mongoose ODM connector + Zero-Config local fallback
│   ├── models/
│   │   ├── User.js                  # users collection (name, unique email, bcrypt hash)
│   │   └── Resume.js                # resumes collection (1:N indexed userId, 6 nested sections)
│   ├── middlewares/
│   │   ├── authMiddleware.js        # Stateless HS256 JWT verification (7-day expiry)
│   │   └── multer.js                # RAM memoryStorage multipart portrait filter (< 5 MB)
│   ├── services/
│   │   ├── aiService.js             # Gemini OpenAI-compatible SDK + Local CAR NLP + ATS Engine
│   │   ├── imageService.js          # ImageKit (e-bgremove + fo-face) + Local Studio storage
│   │   └── dataStore.js             # Unified Mongoose / Persistent JSON repository + Demo Seed
│   ├── controllers/                 # userController, resumeController, aiController, configController
│   ├── routes/                      # /api/users, /api/resumes, /api/ai, /api/config
│   └── scripts/verify-tc01-tc10.js  # Automated QA Suite verifying TC-01 to TC-10 from Chapter 5
└── client/                          # Tier 1: React.js 18 + Tailwind CSS + Vite SPA
    ├── vite.config.js               # Native ESM bundler + /api proxy to port 5000
    └── src/
        ├── context/AuthContext.jsx  # Global JWT session & workspace synchronization
        ├── pages/                   # Home, Auth, Dashboard, ResumeBuilder, PublicResumeView
        ├── components/
        │   ├── ResumePreview.jsx    # Live 60fps A4 print-calibrated vector renderer
        │   ├── ATSAnalyzerPanel.jsx # 4-axis ATS Compatibility & Target JD Keyword Matcher
        │   ├── LocalConfigModal.jsx # Live DB / Gemini / ImageKit local status & key manager
        │   ├── forms/               # 6 Guided Editor Tabs (Personal, Summary, Exp, Edu, Proj, Skills)
        │   └── templates/           # ClassicTemplate, ModernTemplate, MinimalTemplate
        └── utils/                   # Axios JWT interceptor, client ATS scorer, Portrait BG remover
```

---

## Running the Automated Chapter 5 QA Test Suite (`TC-01` to `TC-10`)

While the server is running (`npm run dev`), open a second terminal and execute:

```bash
npm run test:api --prefix server
```

This runs all **10 End-to-End Functional & Security Verification Tests** documented in **Table 5.5** of your project report (bcrypt registration, duplicate email `400`, missing JWT `401`, cross-tenant IDOR `404` isolation, legacy PDF JSON extraction, summary & CAR bullet AI enhancement, multipart portrait upload, template switching, and public recruiter link privacy).
