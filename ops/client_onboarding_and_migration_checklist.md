# Client Onboarding, API Key Screen-Share & Month 2 Cloudflare Migration Checklist

Reusable operational playbook for onboarding **Metro Manila dental & aesthetic clinic clients** onto an **`aldifai-core`** client instance (`Astro + React Islands + Cloudflare Workers/D1`).

> **Guardrails Enforced (`ops/freelance_guardrails.yaml`):**
> - **`DO_04` / `DO_05`:** Signed service agreement + **50% upfront deposit** received before kickoff. Full IP/repo/Cloudflare handover is strictly contingent on **100% payment**.
> - **`G-01`:** Client instances must use pay-as-you-go API keys billed to the client (never your personal IDE quota or uncapped personal billing).

---

## 1. Pre-Kickoff Gate (Before Building Anything)

- [ ] Signed agreement on file (`offers/Clinic_Payment_Agreement_and_Pocket_Closer.md`).
- [ ] 50% upfront deposit cleared into dedicated business account (`DO_07`).
- [ ] Client intake assets collected:
  - [ ] Official clinic name, branches, addresses, phone/Viber numbers, and operating hours.
  - [ ] Approved service list + starting `₱` prices + HMO/installment partners.
  - [ ] Doctor names, credentials, specialties, and photos (or permission for studio/generated placeholders).
  - [ ] Logo file (SVG/PNG) + brand color preference (or approved Framer Fusion Blueprint).
- [ ] Preferred communication channel & response window agreed (`DO_06`: e.g., Viber/WhatsApp Mon–Fri 9 AM–6 PM PHT).

---

## 2. The 15-Minute Onboarding Screen-Share Script (`DO_06`)

*Do **not** email a clinic owner a raw list of environment variable names—they will stall. Book a 15-minute Zoom/Google Meet screen-share and guide their clicks live.*

### Part A — Google AI Studio (`GEMINI_API_KEY`, ~4 mins)
1. Have the client open **https://aistudio.google.com/** signed into their clinic Google account.
2. Click **Get API key → Create API key** and link a pay-as-you-go Google Cloud billing card (typical small clinic chat cost is `< ₱200–₱500/month`).
3. Copy the `AIza...` key and send it privately in the call chat (you immediately save it via `wrangler secret put GEMINI_API_KEY` and delete from chat).

### Part B — Resend Transactional Email (`RESEND_API_KEY`, ~4 mins)
1. Have the client sign up at **https://resend.com/** (Free tier includes 3,000 emails/month—plenty for a local clinic).
2. Go to **API Keys → Create API Key** (Sending access) and copy the `re_...` key.
3. Go to **Domains → Add Domain** and enter their domain (e.g., `clinicname.ph`) so you can add the DKIM/SPF DNS records during launch.

### Part C — Domain Registrar Access (~3 mins)
1. Confirm where their domain is registered (Namecheap, GoDaddy, Cloudflare Registrar, etc.).
2. Either have them add you as a delegate/DNS manager, or keep them on a 5-minute launch call to paste the Cloudflare nameservers / DNS records.

### Part D — Cloudflare Account (Day 1 *or* Month 2, ~4 mins)
- **If on your 1-Month Free Hosting promo:** You host Month 1 under your managed Cloudflare account so they launch fast with zero friction.
- **If they continue on your `₱5,000–₱8,000/mo` retainer:** Keep it hosted under your managed Cloudflare account (no migration needed).
- **If they opt for self-hosting on Month 2:** Have them create a Cloudflare account at **https://dash.cloudflare.com/** (upgrade to **Workers Paid — `$5/mo`** if using Workflows/Crew crons) and invite your email under **Manage Account → Members → Invite** (Administrator).

---

## 3. Complete Client API Key & Secret Matrix (`aldifai-core`)

### Tier 1 — Required for Every Clinic (Website + Booking + AI Receptionist)
| Secret / Resource | Owner | Purpose |
| :--- | :--- | :--- |
| `GEMINI_API_KEY` | Client (Google AI Studio) | Powers 24/7 AI Care Assistant & booking chat |
| `RESEND_API_KEY` | Client (Resend.com) | Sends instant lead/booking email alerts & confirmations |
| Domain DNS Access | Client | Points `clinicname.ph` + verifies Resend DKIM/SPF |
| Cloudflare Account | Agency (Month 1 / Retainer) or Client (Self-Hosted) | Hosts Worker, D1 database, and Workflows |

### Tier 2 — Optional Add-Ons (Only Request If Purchased)
| Add-On Package | Secrets Required from Client |
| :--- | :--- |
| **Facebook Messenger / WhatsApp AI** | `META_ACCESS_TOKEN`, `META_PAGE_ACCESS_TOKEN`, `META_PHONE_NUMBER_ID`, `META_VERIFY_TOKEN` |
| **CRM / Google Sheets / Slack / n8n Alerts** | `HANDOFF_WEBHOOK_URL`, `CRM_WEBHOOK_URL`, `GOOGLE_SHEETS_WEBHOOK_URL`, `VISUAL_WORKFLOW_WEBHOOK_URL` |
| **Cloudflare AI Gateway / AI Search** | `CF_AI_GATEWAY_URL`, `CF_AIG_TOKEN`, `CF_AI_SEARCH_URL`, `CF_AI_SEARCH_TOKEN` *(falls back to D1 RAG if unset)* |

### Tier 3 — Agency / Internal Keys (Do NOT Ask the Client)
- **Random security tokens YOU generate:** `ADMIN_API_TOKEN`, `INBOUND_WEBHOOK_SECRET`.
- **Growth Crew / Social Add-On (high-tier retainer only):** `POSTFLARE_API_KEY`, `AIMLAPI_KEY`, `EXA_API_KEY`, `SERPER_API_KEY`, `WP_BRIDGE_APP_PASSWORD`, `REMOTION_GITHUB_TOKEN`.

---

## 4. Month 2 Cloudflare Account Migration Runbook (~15–20 Mins)

*Execute only after **100% of setup/balance payments have cleared** (`DO_04`).*

### Step 1 — Export Month 1 D1 Data (From Your Cloudflare Account)
```powershell
cd "D:\ALDIFAI 2027\<client-repo>"
npx wrangler d1 export <old_db_name> --remote --output=month1-backup.sql
```

### Step 2 — Switch Wrangler to Client's Cloudflare Account
```powershell
npx wrangler logout
npx wrangler login
# Sign into the client's Cloudflare account (or select their account when prompted)
```

### Step 3 — Create Client D1 Database & Update `wrangler.jsonc`
```powershell
npx wrangler d1 create <client_db_name>
```
1. Copy the new `"database_id"` UUID into `wrangler.jsonc`.
2. Apply schema migrations and import Month 1 data:
```powershell
npx wrangler d1 migrations apply <client_db_name> --remote -c wrangler.jsonc
npx wrangler d1 execute <client_db_name> --remote --file=month1-backup.sql -c wrangler.jsonc
```

### Step 4 — Set Client Secrets & Deploy
```powershell
npx wrangler secret put GEMINI_API_KEY
npx wrangler secret put RESEND_API_KEY
# Add any Tier 2 secrets if purchased

npm ci
npm run build
npx wrangler deploy
```

### Step 5 — DNS Cutover & Clean Handover
1. Remove the custom domain route from your agency Worker in your Cloudflare Dashboard.
2. Attach the custom domain (e.g., `clinicname.ph`) under **Workers & Pages → `<client-worker>` → Settings → Domains & Routes** in the client's Cloudflare account.
3. Verify HTTPS loads (`200 OK`), run 1 live test booking, and confirm the client receives the Resend email alert.
4. Delete `month1-backup.sql` locally after confirming the client's production D1 has all records.
5. Transfer or grant access to the client's private GitHub repository if included in their signed contract.
