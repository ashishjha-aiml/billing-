---
name: "Ghar Hisab — Nepali Rental Billing"
description: "Minimal, calm, high-legibility light-mode design system for a personal Nepali rental billing and electricity meter tracking Android app."
---

## Overview

Ghar Hisab (घर हिसाब) is a personal offline rental billing and electricity management notebook designed for a single-room landlord in Nepal. The aesthetic is calm, tactile, and utilitarian—like a clean modern paper ledger translated to an Android phone. It avoids commercial property dashboard clutter, generic banking chrome, neon accents, and heavy gradients, prioritizing effortless Nepali readability, clear tabular NPR figures, and zero-friction monthly billing.

## Colors

The palette pairs a grounded Deep Navy (`#24354B`) primary with a crisp off-white paper canvas (`#F8F9FA`) and pure white (`#FFFFFF`) elevated cards separated by subtle `#E5E7EB` hairline borders. Slate (`#64748B`) supports secondary labels and inactive navigation states, while Forest Green (`#24845A`) and Warm Amber (`#D69A35`) are reserved strictly for payment status indicators (paid vs. partial/pending).

```yaml
colors:
  primary: "#24354B"
  on-primary: "#FFFFFF"
  primary-container: "#EAF1FF"
  on-primary-container: "#091C31"
  secondary: "#64748B"
  on-secondary: "#FFFFFF"
  secondary-container: "#EFF0F8"
  on-secondary-container: "#213145"
  success: "#24845A"
  on-success: "#FFFFFF"
  success-container: "#E6F4ED"
  on-success-container: "#134D34"
  warning: "#D69A35"
  on-warning: "#281900"
  warning-container: "#FEF3DC"
  on-warning-container: "#584320"
  error: "#BA1A1A"
  on-error: "#FFFFFF"
  error-container: "#FFEDEA"
  on-error-container: "#690005"
  surface: "#F8F9FA"
  surface-container: "#FFFFFF"
  surface-dim: "#F0F1F2"
  on-surface: "#191C1D"
  on-surface-variant: "#475569"
  outline: "#94A3B8"
  outline-variant: "#E5E7EB"
```

## Typography

**Noto Sans Devanagari** is used across all display, headline, body, and label roles to ensure crisp rendering of Devanagari conjuncts, vowel matras, and Nepali numerals (`०१२३४५६७८९`) on small Android screens. Currency and meter figures always use `tabular-nums` so columns and totals align cleanly.

Use inline `<svg>` Lucide-style icons (`24x24` viewBox, `stroke="currentColor"`, `stroke-width="1.75"`, `stroke-linecap="round"`, `stroke-linejoin="round"`). Do not load icon fonts or use emojis as icons.

```yaml
typography:
  display-sm:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: -0.2px
  headline-md:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 20px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: 0px
  headline-sm:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 26px
    letterSpacing: 0px
  title-lg:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 15px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 22px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 13px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0px
  label-md:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0px
  label-sm:
    fontFamily: "Noto Sans Devanagari"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0px
```

## Layout & Spacing

Mobile-first single-column Android layout (`390px` viewport) with `16px` horizontal page padding, `12px–16px` vertical gaps between cards, and a fixed `64px` bottom navigation bar with four destinations (`गृहपृष्ठ`, `बिलहरू`, `भुक्तानी`, `सेटिङ`). Secondary task flows (`नयाँ बिल बनाउनुहोस्`, `बिल विवरण`) use a focused contextual top bar with a back button and no bottom tabs.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  section: 24px
  page-margin: 16px
```

## Elevation & Depth

Cards sit on `#FFFFFF` (`surface-container`) against the `#F8F9FA` (`surface`) background, defined by a crisp `1px` `#E5E7EB` (`outline-variant`) border and very subtle ambient shadow (`0 1px 2px rgba(36, 53, 75, 0.04)`). Avoid heavy drop shadows, glassmorphism, or nested card borders deeper than two levels.

## Shapes

Friendly, approachable 12–16px rounded corners for cards, inputs, and primary buttons, paired with pill-shaped status badges.

```yaml
rounded:
  sm: 8px
  DEFAULT: 12px
  md: 12px
  lg: 16px
  xl: 20px
  full: 9999px
```

## Motion & Micro-interaction

Fast, understated transitions (`100ms` for tap/focus state changes, `200ms` for modal/dialog entry). No looping animations, pulsing dots, or decorative motion.

```yaml
motion:
  state-change:
    duration: 100ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 200ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

All UI copy is in natural, everyday Nepali. Dates use Bikram Sambat (BS) months and years (e.g., `मंसिर २०८३`), currency is formatted as `NPR` with Nepali numerals (e.g., `NPR ४,५००`), and action buttons use clear Nepali verb phrases (`नयाँ बिल बनाउनुहोस्`, `बिल तयार गर्नुहोस्`, `भुक्तानी थप्नुहोस्`). Never use English filler, corporate jargon, or emojis.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Input Field** → `@components/input-field.html` — `input-field-text`, `input-field-icon`
- **Modal** → `@components/modal.html` — `modal-standard`, `modal-alert`, `modal-drawer`
