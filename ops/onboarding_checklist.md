# Client Onboarding Checklist (Dental & Aesthetic Clinics)

**Guardrail References:** `ops/freelance_guardrails.yaml` (`DO_04`, `DO_05`, `DO_06`, `DO_07`, `DO_08`, `DONT_02`, `DONT_05`)  
**Agreement Reference:** `offers/Clinic_Payment_Agreement_and_Pocket_Closer.md`  
**Target Turnaround:** 7 days (Founding Clinic Pilot) · 10–14 days (Full AI Growth Engine) · 48 hours (Starter Plan)

---

## Phase 0: Contract, Deposit & Financial Hygiene (Day 0 — Before Starting Work)

- [ ] **Signed 1-Page Service & Payment Agreement** received (`offers/Clinic_Payment_Agreement_and_Pocket_Closer.md`) with selected package & payment option checked.
- [ ] **50% Deposit cleared** (or Month 1 Starter fee cleared) via **MariBank (InstaPay/PESONet)**, **GCash (09750953527)**, or **Polar** card link.
- [ ] **Separate finance & tax reserve (`DO_07`):** Confirm payment landed in dedicated business account and immediately transfer tax reserve (8% BIR flat tax reserve or 20–30% buffer).
- [ ] **Start time tracking (`DO_08`):** Open a dedicated project timer/log (`project_fee / total_actual_hours` including chat, revisions, and admin).

---

## Phase 1: Dedicated Folder Structure & Intake Form (Day 0–1)

### 1. Create Client Workspace Folder (`DO_06`)
Create a standardized folder per clinic (Google Drive / local):
```text
[Clinic_Name]/
├── 01_Contract_and_Invoices/
├── 02_Brand_Assets_and_Photos/
├── 03_Price_List_and_FAQs/
└── 04_Launch_and_Handover/
```

### 2. Send Reusable Clinic Intake Form (Collect Within 24–48 Hours)
Ask the clinic owner or practice manager to reply with:
- [ ] **Clinic Name, Tagline & Logo** (high-res PNG/SVG)
- [ ] **Branch Address(es), Google Maps Link & Clinic Hours**
- [ ] **Primary Contact Number, Viber/WhatsApp, Facebook Page URL & Instagram Handle**
- [ ] **Top 10–15 Services & Price Ranges** (e.g., Oral Prophylaxis, Braces/Aligners, Teeth Whitening, Implants, Veneers, Facials/Lasers)
- [ ] **Top 10 Patient FAQs** (HMO/PhilHealth acceptance, installment terms, walk-in vs. appointment policy, parking, consultation fee)
- [ ] **Front-Desk Alert Destination:** Email address (and optional Google Sheet / CRM webhook) where captured patient leads should be sent
- [ ] **Domain Access (if existing):** Registrar login or DNS access (or confirm if Aldifai will provision a new domain/subdomain)
- [ ] **Facebook Page Admin / Messaging Access** (for Messenger AI Receptionist & Postflare social scheduling, if in package)

---

## Phase 2: Communication Protocol (`DO_06` & `DONT_05`)

Send this confirmation message right after deposit clears:
- **Primary Channel:** Viber / WhatsApp / Email (`admin@aldifai.com` | `09750953527`)
- **Response Window:** Mon–Sat, 9:00 AM – 6:00 PM PHT (within 4 business hours)
- **Proactive Status Cadence (`DONT_05`):** Brief status update every **Day 3**, **Day 5 (Staging Preview)**, and **Day 7 (Launch)** — plus weekly updates thereafter covering completed work, next steps, and blockers.
- **Included Revisions (`DO_04`):** Up to **2 focused revision rounds** on copy, colors, and FAQ answers before launch.
- **Scope Creep Rule (`DONT_02`):** Any request outside the signed package gets a written quote: *"I can add that to the project for ₱X, which will adjust the final delivery date by Y days."*

---

## Phase 3: Build & Staging Review (Days 2–6)

- [ ] **Mobile-First Clinic Website** built & speed-checked on mobile (Packages 1 & 2)
- [ ] **24/7 AI Receptionist** trained on exact services, prices, branches, hours, and Taglish/English FAQs
- [ ] **Lead Capture Verified:** Test submission saves Name + Contact + Treatment to clinic database/Google Sheet AND triggers instant front-desk email alert
- [ ] **Postflare Social Portal** provisioned & connected (Package 2 & Package 3)
- [ ] **Client Staging Test:** Send mobile preview link for clinic owner/staff to test 3–5 sample patient questions and confirm accuracy
- [ ] **Revisions Completed** (within included 1–2 rounds)

---

## Phase 4: Final Approval, Balance & Go-Live (Day 7 / Day 10–14)

- [ ] **Written Launch Approval** received from clinic representative
- [ ] **Remaining 50% Balance Collected** (or Month 2–4 3-Month Pocket Closer schedule confirmed in writing)
- [ ] **Custom Domain / SSL & Live Messenger Webhook** switched to production
- [ ] **10-Minute Front-Desk Handover:** Show receptionist where leads arrive and how to follow up within 5 minutes
- [ ] **Month 2 Billing Setup:** Share Polar automated card checkout link (`founding-care`, `growth-engine`, or `starter`) or set calendar reminder for MariBank/GCash invoice 5 days before Month 2 start
- [ ] **Log Effective Hourly Rate (`DO_08`):** Record `total_actual_hours` and compute `project_fee / total_actual_hours` to refine pricing and delivery time
- [ ] **Request Testimonial / Referral:** Schedule a Day 21 check-in to review captured leads and request a short quote/case study
