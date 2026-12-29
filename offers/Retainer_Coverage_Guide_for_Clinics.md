# Monthly Software & Care Retainer Coverage Guide (Dental & Aesthetic Clinics)

**By Aldifai | Metro Manila · Worldwide**  
*Internal review sheet + ready-to-send client reference for `₱5,000` / `₱8,000` / `₱12,000` monthly plans.*

> **Core Positioning Rule:**  
> Month 1 hosting & AI usage are included **free** with Packages 1 & 2. Starting **Month 2**, while the clinic is on an active monthly plan, Aldifai keeps hosting, AI usage, security, and updates running smoothly under our managed Cloudflare stack—no technical setup or `$30` Google prepay hassle for the clinic. If a clinic cancels the monthly plan after settling their setup fee in full (`DO_04`), we can migrate the Worker + D1 database to their own Cloudflare account.

---

## 1. Side-by-Side Retainer Coverage Comparison

| Included Monthly Service | Starter Plan (`₱5,000/mo` · `$89/mo`) | Founding Clinic Care (`₱8,000/mo` · `$149/mo`) | Full AI Growth Engine (`₱12,000/mo` · `$219/mo`) |
| :--- | :---: | :---: | :---: |
| **Managed Cloud Hosting, SSL & Uptime** *(Cloudflare Workers + D1)* | — | ✅ Included | ✅ Included |
| **24/7 Website AI Receptionist** *(trained on prices, HMOs, hours, FAQs)* | — | ✅ Included | ✅ Included |
| **24/7 Facebook Messenger AI Auto-Responder** | ✅ Basic FAQs | ✅ Full Booking + FAQs | ✅ Full Booking + FAQs |
| **Managed AI Usage Credits** *(zero `$30` prepay wall for the clinic)* | ✅ Included | ✅ Included | ✅ Included |
| **Patient Lead Capture + Instant Front-Desk Email/Sheet Alerts** | — | ✅ Included | ✅ Included |
| **White-Labeled Social Media Portal (`Postflare`)** | ✅ Included | — | ✅ Included |
| **Automated Follow-Up & CRM/Webhook Workflows** | — | — | ✅ Included |
| **Monthly AI & Content Tune-Up** *(promos, new treatments, holiday hours)* | Minor FAQ tweaks | Minor price/hours tweaks | ✅ Full monthly tune-up |
| **Security Patches & Core Engine Upgrades (`aldifai-core`)** | ✅ Included | ✅ Included | ✅ Included |

---

## 2. What Is NOT Included (Scope-Creep Shield — `DONT_02`)

To keep monthly retainers fast, predictable, and affordable for clinics, the following are **quoted separately** as add-ons:
- Full website redesigns or brand-new custom landing pages / funnels.
- Paid ad management or ad spend (Facebook/Instagram Ads, Google Ads).
- Custom third-party software integrations outside standard email/Google Sheets/webhook alerts.
- Professional clinic photography or custom video production.

**Standard Response Script (`DONT_02`):**  
> *"I can add that to the project for ₱X, which will adjust the delivery date by Y days. Would you like me to send a quick add-on quote?"*

---

## 3. Ready-to-Send Client Message (Copy-Paste for Viber / Messenger / Email)

```text
Hi Doc / [Manager Name]! Here’s a quick summary of what’s covered under your Monthly Software & Care plan (starts Month 2, since Month 1 hosting & AI usage are free):

✅ Managed Cloud Hosting & Security — your clinic website, SSL, and patient database stay fast and online 24/7 (no separate hosting bills).
✅ 24/7 AI Receptionist & AI Usage Included — answers patient questions on peso pricing, HMOs, and clinic hours automatically on Website + Messenger (you don’t need to set up or top up separate AI billing accounts).
✅ Automatic Lead & Booking Alerts — every inquiry saves straight to your database and alerts your front desk immediately.
✅ Ongoing Updates & Maintenance — minor price, promo, and clinic hour updates plus core security upgrades.
[If Full AI Growth Engine — ₱12,000/mo, also include:]
✅ Postflare Social Media Portal — plan and auto-schedule your weekly clinic posts.
✅ Monthly AI & Promo Tune-Up — we refresh your seasonal promos, new treatments, and follow-up workflows every month.

(Note: Major redesigns, new standalone pages, or paid ad campaigns are quoted separately so your monthly fee stays simple and predictable.)

Let me know if you have any questions!
```

---

## 4. Billing & Ownership Quick Reference (`Clinic_Payment_Agreement_and_Pocket_Closer.md`)

- **Payment Methods:** MariBank (InstaPay / PESONet), GCash (`09750953527`), or automated card billing via Polar:
  - Starter (`$89/mo`): `https://aldifai.com/api/billing/checkout?plan=starter`
  - Founding Clinic Care (`$149/mo`): `https://aldifai.com/api/billing/checkout?plan=founding-care`
  - Full AI Growth Engine (`$219/mo`): `https://aldifai.com/api/billing/checkout?plan=growth-engine`
- **Grace Period:** Invoices are due within 5 calendar days; accounts >7 days overdue may have AI replies and hosting paused until settled (patient data is never deleted).
- **Self-Hosting Option:** If a clinic cancels the monthly plan after settling 100% of setup fees, follow `ops/client_onboarding_and_migration_checklist.md` to migrate their Worker + D1 database cleanly to their own Cloudflare account.
