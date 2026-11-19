# Signup/Login Trust & Brand Polish Design

## Goal

Make `app/signup/page.tsx` and `app/login/page.tsx` feel like part of the trusted AssetIntel product instead of a generic, bolted-on auth form — by bringing both onto the same Chartered Estate design system (warm ivory, forest green, bronze, Georgia serif) used everywhere else on the site, rather than their own one-off local palette.

## Problem

Both pages currently define their own local color constant (`const C = { bg: "#F7F9F8", green: "#1B5E4A", ... }`) instead of importing `lib/colors.ts`, and render a plain white card (`background: "#fff"`, generic `boxShadow: "0 4px 32px rgba(0,0,0,0.08)"`, system-sans headline) that doesn't match the rest of the product. Approved live in a browser-companion mockup comparing today's version against a restyled one using real site tokens — the user picked the restyled ("Chartered Estate") version.

Separately, `app/signup/page.tsx` currently reads "Free access during AssetIntel beta" directly under the headline — "beta" language undermines credibility at exactly the moment a visitor is deciding whether to trust the product with their email/password. This line is replaced.

## Scope

**In scope:** visual/brand restyling of both pages' card — background, border, shadow, headline typography, input styling, button styling (Google button, submit button), spacing — to match `lib/colors.ts` and the same component treatment used elsewhere (`DESIGN.md`'s card/button/input tokens: 22px card radius, 12px input/button radius, Georgia serif headlines, the warm-tinted shadow system). Also: replace signup's "Free access during AssetIntel beta" subtitle line with "Dubai property intelligence, backed by real data" (approved in the mockup).

**Explicitly out of scope:**
- Apple Sign-In — deferred separately; the user doesn't have an Apple Developer account set up yet. Nothing in this design should assume or prepare for it.
- Additional trust-signal copy beyond the one subtitle line change above — the user explicitly chose "visual polish only" over adding new trust copy/content to the card.
- `AuthBackground`/`DecorativeBackdrop` (the page background behind the card) — already uses correct tokens (`#F7F9F8` background, the site's decorative pattern), confirmed by reading the component; not touched.
- Any change to the actual auth logic (Supabase calls, validation, error handling, redirect behavior) — purely visual.

## Visual direction (validated live in the browser companion)

| Element | Today | Chartered Estate |
|---|---|---|
| Card background | `#fff` flat white | `colors.bgSection` (`#FFFFFF` per `lib/colors.ts`, but paired with the warm-ivory page backdrop and warm border below it reads correctly against it — see Implementation note) |
| Card border | none | `1px solid colors.border` |
| Card radius | `16px` | `22px` (matches `DESIGN.md`'s primary-card radius) |
| Card shadow | generic `0 4px 32px rgba(0,0,0,0.08)` | `colors.shadowMd` (`0 8px 28px rgba(27,94,74,0.08)`) — warm-tinted, not neutral gray |
| Headline font | `var(--font-display)` at 22px/600, generic dark `#2A2A2A` | Georgia serif, 23-24px/600, `colors.textMain`, slightly tighter letter-spacing |
| Subtitle (signup only) | "Free access during AssetIntel beta" | "Dubai property intelligence, backed by real data" |
| Google button | `1.5px solid #E2E8E5` border, `8px` radius | `colors.border`, `12px` radius (matches site input/button radius) |
| Divider label | "or sign up with email" / "or sign in with email", plain lowercase | same copy, uppercase with letter-spacing (matches the site's label convention elsewhere, e.g. `FieldLabel` on the estimator form) |
| Text/email/password inputs | `8px` radius, `colors.border`-equivalent border | `12px` radius, matches `inputStyle()` pattern already established on the estimator form (`app/estimator/EstimatorPageInner.tsx`) for consistency across the product |
| Submit button | flat `#2A2A2A` (near-black) | `linear-gradient(135deg, colors.primary, colors.primaryHover)` — the same primary-CTA treatment used site-wide (e.g. the estimator's "Generate My Report" button), with its warm-tinted shadow |

**Implementation note on card background vs. page background:** the mockup used `#FDFBF7` (DESIGN.md's `bg-section`/soft-warm-white token name) for the card against an `#F8F4EE` page background — slightly different hex values from `lib/colors.ts`'s `bgSection: "#FFFFFF"` / `bgMain: "#F7F9F8"`. Use the actual `lib/colors.ts` values (`colors.bgSection` for the card, keep `AuthBackground`'s existing `#F7F9F8` page background unchanged since it's confirmed correct) rather than the mockup's exact hex codes — the mockup was a static approximation for the comparison, not a literal spec of final values. The warm-ivory *feeling* is what was approved, not specific hex codes that happen to differ slightly from the codebase's actual token file.

## Shared implementation

Both pages currently duplicate the same local `C` constant and nearly identical card JSX. This design doesn't mandate extracting a shared component (that's a larger refactor than "visual polish," and the two pages have diverging form fields) — each page's `C` constant and inline styles get updated independently, following the same token values, so a reviewer can verify each page against the table above without needing cross-file coordination.
