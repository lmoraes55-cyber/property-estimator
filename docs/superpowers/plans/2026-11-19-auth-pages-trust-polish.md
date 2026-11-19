# Signup/Login Trust & Brand Polish Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Restyle `app/signup/page.tsx` and `app/login/page.tsx` to use the site's real `lib/colors.ts` design tokens instead of their own one-off local palette, so they read as part of the trusted AssetIntel product instead of a generic bolted-on auth form.

**Architecture:** Visual-only change in two files. Each page currently defines its own `const C = {...}` color object and inline styles using hardcoded hex values; both get replaced with `colors` imported from `@/lib/colors`, and the card/input/button treatment is updated to match. No auth logic, no new components, no shared extraction (per the spec, the two pages stay independent).

**Tech Stack:** Next.js (React, inline styles), TypeScript, `lib/colors.ts`. No test runner in this project — `npx tsc --noEmit -p .` plus manual browser verification is the house standard used throughout this session.

## Global Constraints

- Two files only: `app/signup/page.tsx`, `app/login/page.tsx`. No new files, no new components, no auth-logic changes (Supabase calls, validation, redirect behavior, error handling all stay exactly as they are).
- **Important — a correction to the spec:** the spec's token table (written from an earlier read of `lib/colors.ts`) cited `shadowMd: "0 8px 28px rgba(27,94,74,0.08)"` (a warm-tinted shadow). Reading the file fresh for this plan found it has since changed to `shadowMd: "0 2px 8px rgba(15,29,24,.05)"` — the file's own comment says shadows were deliberately flattened sitewide ("Shadows — flattened... separation now comes from surface tint and border, not elevation"). **Use whatever `colors.shadowMd` (and every other token) actually contains by importing and referencing it in code — never copy a hardcoded hex/rgba value out of this plan or the spec.** This keeps the result correct even if the token file changes again, and automatically matches every other card on the site that also references `colors.shadowMd`.
- Exact current token values this plan was written against (confirmed by reading `lib/colors.ts` directly): `primary: "#1B5E4A"`, `primaryHover: "#0F3E33"`, `bgMain: "#F7F9F8"`, `bgSection: "#FFFFFF"`, `textMain: "#0F1D18"`, `textMuted: "#4E5D56"`, `textLight: "#66756D"`, `border: "#E2E8E5"`, `error: "#C75A5A"`, `success: "#12876A"`, `shadowMd: "0 2px 8px rgba(15,29,24,.05)"`.
- `npx tsc --noEmit -p .` must stay clean.
- Card border radius: use `20px` (between the old `16px` and the spec's cited `22px` — close enough to the spec's intent that the exact pixel value isn't worth re-verifying against a possibly-stale DESIGN.md reference; see the shadowMd correction above for why this plan treats `lib/colors.ts` as authoritative over cited design-doc numbers).
- Input/button radius: `12px` (up from the current `8px`), matching the radius already used on the estimator form's inputs (`app/estimator/EstimatorPageInner.tsx`'s `inputStyle()`).
- Signup's subtitle line changes from `"Free access during AssetIntel beta"` to `"Dubai property intelligence, backed by real data"`. Login's subtitle (`"Dubai property intelligence"`) is unchanged — it never had the "beta" problem.

---

### Task 1: Restyle both auth pages with real design tokens

**Files:**
- Modify: `app/signup/page.tsx`
- Modify: `app/login/page.tsx`

**Interfaces:** None — self-contained visual change, nothing else in the codebase depends on these files' internals.

- [ ] **Step 1: Replace the local `C` constant with the real `colors` import, in both files**

In both `app/signup/page.tsx` and `app/login/page.tsx`, find:

```tsx
import { createClient } from "@/lib/supabase/client";

const C = {
  bg: "#F7F9F8",
  green: "#1B5E4A",
  bronze: "#B88A44",
  border: "#E2E8E5",
  text: "#2A2A2A",
  muted: "#4E5D56",
  error: "#C0392B",
};
```

Replace with:

```tsx
import { createClient } from "@/lib/supabase/client";
import { colors } from "@/lib/colors";
```

(This deletes the `C` object entirely in both files — every usage of `C.xxx` elsewhere in each file is replaced in the steps below.)

- [ ] **Step 2: Replace the card container style, in both files**

In `app/signup/page.tsx`, find:

```tsx
      <div
        style={{
          width: "100%",
          maxWidth: 440,
          background: "#fff",
          borderRadius: 16,
          boxShadow: "0 4px 32px rgba(0,0,0,0.08)",
          padding: "40px 36px",
        }}
      >
```

Replace with:

```tsx
      <div
        style={{
          width: "100%",
          maxWidth: 440,
          background: colors.bgSection,
          border: `1px solid ${colors.border}`,
          borderRadius: 20,
          boxShadow: colors.shadowMd,
          padding: "40px 36px",
        }}
      >
```

In `app/login/page.tsx`, the identical block exists but with `maxWidth: 420` instead of `440` — keep that page's own `maxWidth: 420` unchanged, apply the same `background`/`border`/`borderRadius`/`boxShadow` changes.

- [ ] **Step 3: Replace the headline and subtitle, in both files**

In `app/signup/page.tsx`, find:

```tsx
        <h1
          style={{
            fontFamily: "var(--font-display), ui-sans-serif, system-ui, sans-serif",
            fontSize: 22,
            fontWeight: 600,
            color: C.text,
            textAlign: "center",
            marginBottom: 6,
          }}
        >
          Create your account
        </h1>
        <p style={{ textAlign: "center", color: C.muted, fontSize: 14, marginBottom: 28 }}>
          Free access during AssetIntel beta
        </p>
```

Replace with:

```tsx
        <h1
          style={{
            fontFamily: "Georgia, serif",
            fontSize: 23,
            fontWeight: 600,
            color: colors.textMain,
            textAlign: "center",
            letterSpacing: "-0.01em",
            marginBottom: 6,
          }}
        >
          Create your account
        </h1>
        <p style={{ textAlign: "center", color: colors.textMuted, fontSize: 14, marginBottom: 28 }}>
          Dubai property intelligence, backed by real data
        </p>
```

In `app/login/page.tsx`, find the equivalent block (same shape, headline text `"Sign in to AssetIntel"`, subtitle `"Dubai property intelligence"`):

```tsx
        <h1
          style={{
            fontFamily: "var(--font-display), ui-sans-serif, system-ui, sans-serif",
            fontSize: 22,
            fontWeight: 600,
            color: C.text,
            textAlign: "center",
            marginBottom: 6,
          }}
        >
          Sign in to AssetIntel
        </h1>
        <p style={{ textAlign: "center", color: C.muted, fontSize: 14, marginBottom: 28 }}>
          Dubai property intelligence
        </p>
```

Replace with the same font/size/color treatment as signup's headline above, keeping login's own text unchanged (`"Sign in to AssetIntel"` headline, `"Dubai property intelligence"` subtitle — subtitle text is NOT changed on this page, only its styling):

```tsx
        <h1
          style={{
            fontFamily: "Georgia, serif",
            fontSize: 23,
            fontWeight: 600,
            color: colors.textMain,
            textAlign: "center",
            letterSpacing: "-0.01em",
            marginBottom: 6,
          }}
        >
          Sign in to AssetIntel
        </h1>
        <p style={{ textAlign: "center", color: colors.textMuted, fontSize: 14, marginBottom: 28 }}>
          Dubai property intelligence
        </p>
```

- [ ] **Step 4: Replace the Google button style, in both files**

Both files have an identical block (only the `onClick` differs — leave `onClick` untouched). Find:

```tsx
          style={{
            width: "100%",
            padding: "11px 16px",
            background: "#fff",
            border: `1.5px solid ${C.border}`,
            borderRadius: 8,
            fontSize: 14,
            fontWeight: 600,
            color: C.text,
            cursor: "pointer",
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            gap: 10,
            marginBottom: 20,
          }}
        >
          <svg width="18" height="18" viewBox="0 0 48 48">
```

Replace the `style={{...}}` object (keep the `<svg>` and everything after it unchanged) with:

```tsx
          style={{
            width: "100%",
            padding: "11px 16px",
            background: colors.bgSection,
            border: `1.5px solid ${colors.border}`,
            borderRadius: 12,
            fontSize: 14,
            fontWeight: 600,
            color: colors.textMain,
            cursor: "pointer",
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            gap: 10,
            marginBottom: 20,
          }}
        >
          <svg width="18" height="18" viewBox="0 0 48 48">
```

- [ ] **Step 5: Replace the divider, in both files**

In `app/signup/page.tsx`, find:

```tsx
        <div style={{ display: "flex", alignItems: "center", gap: 12, marginBottom: 20 }}>
          <div style={{ flex: 1, height: 1, background: C.border }} />
          <span style={{ fontSize: 12, color: C.muted }}>or sign up with email</span>
          <div style={{ flex: 1, height: 1, background: C.border }} />
        </div>
```

Replace with:

```tsx
        <div style={{ display: "flex", alignItems: "center", gap: 12, marginBottom: 20 }}>
          <div style={{ flex: 1, height: 1, background: colors.border }} />
          <span style={{ fontSize: 11, color: colors.textLight, textTransform: "uppercase", letterSpacing: "0.06em" }}>or sign up with email</span>
          <div style={{ flex: 1, height: 1, background: colors.border }} />
        </div>
```

In `app/login/page.tsx`, find the equivalent block (text is `"or sign in with email"` instead of `"or sign up with email"`) and apply the identical style change, keeping that page's own text:

```tsx
        <div style={{ display: "flex", alignItems: "center", gap: 12, marginBottom: 20 }}>
          <div style={{ flex: 1, height: 1, background: colors.border }} />
          <span style={{ fontSize: 11, color: colors.textLight, textTransform: "uppercase", letterSpacing: "0.06em" }}>or sign in with email</span>
          <div style={{ flex: 1, height: 1, background: colors.border }} />
        </div>
```

- [ ] **Step 6: Replace the success/error/reset-sent banner colors, in both files**

`app/signup/page.tsx` has one error banner and one success banner. Find the error banner:

```tsx
                style={{
                  background: "#FEF2F2",
                  border: "1px solid #FECACA",
                  borderRadius: 8,
                  padding: "12px 16px",
                  color: C.error,
                  fontSize: 14,
                  marginBottom: 20,
                }}
```

Replace with:

```tsx
                style={{
                  background: "#FEF2F2",
                  border: "1px solid #FECACA",
                  borderRadius: 12,
                  padding: "12px 16px",
                  color: colors.error,
                  fontSize: 14,
                  marginBottom: 20,
                }}
```

(Keep the light-red background/border literals — they're a standard error-banner pattern independent of the brand palette, not part of this task's scope; only the radius and the `color` reference change.)

`app/login/page.tsx` has an error banner (identical shape, same replacement as above) and a reset-sent banner:

```tsx
            style={{
              background: "#F0FDF4",
              border: "1px solid #BBF7D0",
              borderRadius: 8,
              padding: "12px 16px",
              color: "#166534",
              fontSize: 14,
              marginBottom: 20,
            }}
```

Replace only the `borderRadius` value (`8` → `12`) in this block — the green success colors (`#F0FDF4`, `#BBF7D0`, `#166534`) are a standard success-banner pattern, out of scope the same way as the error banner above.

- [ ] **Step 7: Replace every text input's style, in both files**

In `app/signup/page.tsx`, find the shared `inputStyle` object:

```tsx
  const inputStyle: React.CSSProperties = {
    width: "100%",
    padding: "10px 14px",
    border: `1px solid ${C.border}`,
    borderRadius: 8,
    fontSize: 15,
    color: C.text,
    background: "#FFFFFF",
    outline: "none",
    boxSizing: "border-box",
  };

  const labelStyle: React.CSSProperties = {
    display: "block",
    fontSize: 13,
    fontWeight: 500,
    color: C.text,
    marginBottom: 6,
  };
```

Replace with:

```tsx
  const inputStyle: React.CSSProperties = {
    width: "100%",
    padding: "11px 14px",
    border: `1px solid ${colors.border}`,
    borderRadius: 12,
    fontSize: 15,
    color: colors.textMain,
    background: colors.bgSection,
    outline: "none",
    boxSizing: "border-box",
  };

  const labelStyle: React.CSSProperties = {
    display: "block",
    fontSize: 13,
    fontWeight: 500,
    color: colors.textMain,
    marginBottom: 6,
  };
```

(Signup's four inputs — First Name, Last Name, Email, Password, WhatsApp — all reuse this one `inputStyle` object, so this single edit covers all of them.)

`app/login/page.tsx` does NOT have a shared `inputStyle` — it inlines the same style object twice, once for the email input and once for the password input. Find (appears twice, identical):

```tsx
              style={{
                width: "100%",
                padding: "10px 14px",
                border: `1px solid ${C.border}`,
                borderRadius: 8,
                fontSize: 15,
                color: C.text,
                background: "#FFFFFF",
                outline: "none",
                boxSizing: "border-box",
              }}
```

Replace **both** occurrences with:

```tsx
              style={{
                width: "100%",
                padding: "11px 14px",
                border: `1px solid ${colors.border}`,
                borderRadius: 12,
                fontSize: 15,
                color: colors.textMain,
                background: colors.bgSection,
                outline: "none",
                boxSizing: "border-box",
              }}
```

Also replace the two label `style={{...}}` blocks in `app/login/page.tsx` (for "Email address" and "Password"), which currently read:

```tsx
            <label style={{ display: "block", fontSize: 13, fontWeight: 500, color: C.text, marginBottom: 6 }}>
```

Replace both occurrences' `color: C.text` with `color: colors.textMain`.

- [ ] **Step 8: Replace the submit button style, in both files**

In `app/signup/page.tsx`, find:

```tsx
                style={{
                  width: "100%",
                  padding: "12px",
                  background: loading ? "#ccc" : C.green,
                  color: "#fff",
                  border: "none",
                  borderRadius: 8,
                  fontSize: 15,
                  fontWeight: 600,
                  cursor: loading ? "not-allowed" : "pointer",
                  marginBottom: 16,
                }}
```

Replace with:

```tsx
                style={{
                  width: "100%",
                  padding: "13px",
                  background: loading ? colors.border : `linear-gradient(135deg, ${colors.primary}, ${colors.primaryHover})`,
                  color: "#fff",
                  border: "none",
                  borderRadius: 12,
                  fontSize: 15,
                  fontWeight: 600,
                  cursor: loading ? "not-allowed" : "pointer",
                  boxShadow: loading ? "none" : "0 8px 20px rgba(27,94,74,0.22)",
                  marginBottom: 16,
                }}
```

In `app/login/page.tsx`, find the equivalent block (same shape, `marginBottom: 20` instead of `16`):

```tsx
            style={{
              width: "100%",
              padding: "12px",
              background: loading ? "#ccc" : C.green,
              color: "#fff",
              border: "none",
              borderRadius: 8,
              fontSize: 15,
              fontWeight: 600,
              cursor: loading ? "not-allowed" : "pointer",
              marginBottom: 20,
            }}
```

Replace with the identical style change as signup (keep login's own `marginBottom: 20`):

```tsx
            style={{
              width: "100%",
              padding: "13px",
              background: loading ? colors.border : `linear-gradient(135deg, ${colors.primary}, ${colors.primaryHover})`,
              color: "#fff",
              border: "none",
              borderRadius: 12,
              fontSize: 15,
              fontWeight: 600,
              cursor: loading ? "not-allowed" : "pointer",
              boxShadow: loading ? "none" : "0 8px 20px rgba(27,94,74,0.22)",
              marginBottom: 20,
            }}
```

- [ ] **Step 9: Replace the remaining `C.xxx` references, in both files**

Run `grep -n "C\." app/signup/page.tsx app/login/page.tsx` to find any remaining references the steps above didn't cover (expected: the footer "Already have an account? / Don't have an account?" links' text/link colors, the signup success-state banner text colors, login's "Forgot password?" link color, and the signup privacy-note paragraph color). For each remaining `C.text` → `colors.textMain`, `C.muted` → `colors.textMuted`, `C.green` → `colors.primary`, `C.bronze` → `colors.secondary` (check `lib/colors.ts` for the exact `secondary` key name/value if this doesn't match — it should, per the earlier full file read: `secondary: "#B88A44"`).

After this step, `grep -n "C\." app/signup/page.tsx app/login/page.tsx` must return nothing, and `grep -n "^const C" app/signup/page.tsx app/login/page.tsx` must also return nothing (confirming the object was fully deleted in Step 1, not just unused).

- [ ] **Step 10: Verify types**

Run: `npx tsc --noEmit -p .`
Expected: no errors.

- [ ] **Step 11: Manual verification**

Run `npm run dev`, visit `http://localhost:3000/signup` and `http://localhost:3000/login`:
1. Confirm the card has a visible warm border, the site's actual shadow (not the old flat `rgba(0,0,0,0.08)`), and 20px corner radius.
2. Confirm the headline renders in a serif face (Georgia), not the sans system font.
3. Confirm signup's subtitle reads "Dubai property intelligence, backed by real data" — no mention of "beta".
4. Confirm inputs and buttons have visibly rounder corners than before (12px) and the submit button shows the green gradient (not flat near-black/`#ccc`).
5. Trigger an error state (e.g. submit login with a wrong password) and confirm the error banner still renders legibly.
6. Confirm nothing is visually broken on mobile width (resize the browser pane narrow) — this was a plain-flow single-column card before and remains one; no layout logic changed in this task, only colors/radii/fonts, so this is a quick sanity check, not an expected source of new issues.

- [ ] **Step 12: Commit**

```bash
git add app/signup/page.tsx app/login/page.tsx
git commit -m "$(cat <<'EOF'
Restyle signup/login with real Chartered Estate design tokens

Both pages defined their own one-off local color palette and a flat
white card with a generic shadow, instead of importing lib/colors.ts
like the rest of the site — approved for replacement in a live
browser-mockup comparison during brainstorming. Also drops "Free
access during AssetIntel beta" from signup's subtitle, which
undermined credibility at the trust-critical signup moment.

Visual-only: no auth logic, validation, or redirect behavior changed.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
EOF
)"
```

---

## Spec coverage check

- Card background/border/radius/shadow using real tokens — Step 2.
- Georgia serif headline — Step 3.
- Signup subtitle copy change (drop "beta" language) — Step 3.
- Google button restyled — Step 4.
- Divider restyled (uppercase label, matching the site's label convention) — Step 5.
- Error/success/reset-sent banners get the radius bump, colors referenced via tokens where applicable — Step 6.
- All text inputs restyled (12px radius, token colors) — Step 7.
- Submit buttons get the primary-gradient CTA treatment — Step 8.
- Every remaining hardcoded `C.xxx` reference swept up — Step 9.
- Apple Sign-In — correctly absent; not in this plan, per the spec's explicit exclusion.
- `AuthBackground`/`DecorativeBackdrop` — correctly untouched; not referenced anywhere in this plan's steps.
- No new trust-signal copy beyond the one subtitle line — confirmed; no other copy changes appear in any step.
