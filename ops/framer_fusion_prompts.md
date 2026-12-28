# Framer Site Fusion — Reusable Prompt Sheet (`aldifai-core` Compatible)

Use these copy-paste payloads with Antigravity to replicate and fuse 2 live Framer sites into a custom client website built directly on top of **`aldifai-core`** (Astro + React Islands + Vanilla CSS + Cloudflare Workers/D1).

---

## 1. Zero-Effort Copy-Paste Payloads

### Option 1: Full Auto-Fuse *(Recommended — Blueprint first, 1-word approval)*
```text
Auto-Fuse these 2 Framer sites and give me a Fusion Blueprint first:
Site A: [paste URL #1]
Site B: [paste URL #2]
Target Client: [Client Name + Niche + Location]
Build Target: aldifai-core client repo (Astro + React Islands + Vanilla CSS)
```

### Option 2: The 1-Sentence Shortcut *(Site A = Look & Vibe, Site B = Layout & Sections)*
```text
Fuse these 2 Framer sites using Site A's look & vibe (colors, fonts, spacing) with Site B's layout & sections:
Site A (Vibe): [paste URL #1]
Site B (Layout): [paste URL #2]
Target Client: [Client Name + Niche + Location]
Build Target: aldifai-core client repo (Astro + React Islands + Vanilla CSS)
```

### Option 3: Skip the Blueprint — Build Draft 1 Immediately *(Fastest — react to a live build)*
```text
Auto-Fuse these 2 Framer sites and build Draft 1 right away (skip the blueprint):
Site A: [paste URL #1]
Site B: [paste URL #2]
Target Client: [Client Name + Niche + Location]
Build Target: aldifai-core client repo (Astro + React Islands + Vanilla CSS)
```

---

## 2. How This Connects with `aldifai-core`

**`aldifai-core` is the engine; Framer Fusion is the custom frontend skin.**

| Layer | Files in `aldifai-core` | Rule During Framer Fusion |
| :--- | :--- | :--- |
| **Visual Tokens & Theme** | `src/styles/tokens.css`, dedicated `src/styles/client-theme.css` | **Customize freely** from Site A's Visual DNA (fonts, palette, radii, shadows, spacing). |
| **Landing Page Layout** | `src/pages/index.astro` + custom section components | **Rebuild freely** from the fused Site A + Site B sections. |
| **Client Copy & Config** | `config/instances/*.config.ts` | **Follow `G-05` (zero hardcoding):** keep brand name, services, offers, and contact details in config. |
| **Lead Capture & AI Widget** | `src/components/LeadCaptureForm.tsx`, `src/components/AiAssistantWidget.tsx` | **Keep wired** to `POST /api/leads`, `POST /api/chat`, and `POST /api/chat/handoff` (style to match the fused theme). |
| **Backend & Crew Engine** | `src/worker/*`, `migrations/*`, `src/pages/crew.astro` | **Do NOT modify** during UI skinning so `git fetch upstream && git merge upstream/main` stays clean. |

**Copyright Guardrail:** Use Framer sites only for layout structure, pacing, and visual tokens. Always replace 100% of copy, branding, and imagery with original client content and generated visuals.

---

## 3. Optional Cherry-Pick Menu *(Only use if you want to request a specific swap)*

- **Visual DNA *(pick mostly from 1 primary site)*:** overall vibe, color palette & surfaces, typography & type scale, spacing & grid rhythm, border radii & shadows, photo/icon treatment.
- **Navigation & Chrome:** floating pill navbar, sticky glass header, announcement/hours bar, sticky mobile bottom thumb-bar, minimal or oversized-wordmark footer.
- **Hero Patterns:** split hero, centered editorial hero, full-bleed cinematic hero, interactive booking/widget hero, Google-rating/logo trust strip.
- **Content & Showcase:** services bento grid, sticky split (scrollytelling), filterable category tabs, before/after drag slider, 3-step "How It Works", KPI metrics strip, specialist/doctor cards, masonry/marquee photo gallery.
- **Trust & Conversion:** Google-review cards / Wall of Love, pricing/package tiers, 2-column booking form + map/hours, FAQ accordion, high-contrast final CTA banner.
- **Motion ("Framer Feel"):** staggered fade-up reveals, masked headline reveals, sticky stacking cards, infinite marquees, magnetic/arrow-slide buttons, gliding tab indicators.
