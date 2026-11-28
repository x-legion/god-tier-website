# Modern Web Guidance audit — visual/UI gaps in god-tier-website v2

Retrieved **2026-11-28** from the installed catalog using:

```sh
npx -y modern-web-guidance@latest list --json
npx -y modern-web-guidance@latest retrieve <comma-separated-ids>
```

Live catalog ids: **210** (all 210 enumerated from `list --json`). Guides retrieved for this audit: **70**. Rules selected below: **57**. `legacy-scan` was **not** run (out of scope).

## Fallback policy used for every selected rule

- **Widely available** — safe as a primary path; still keep the semantic/no-JS baseline required by R7/Q1. No polyfill.
- **Newly available** — progressive enhancement only. Ship a selector/static default and let the modern rule override it; feature-detect and record the result at BUILD (C56, D3). Never the sole path for a critical interaction.
- **Limited availability / single-engine** — never a critical path. A static fallback is mandatory where the feature carries meaning; record a capability check (C56) and verify reduced-motion parity (Q5/Q8).
- **No Baseline line in guide** — marked `[I]` inference; no tier is asserted. The policy column states only the fallback the guide itself prescribes.
- **Volatile / gated** — excluded from selection. Four catalog ids are gated behind explicit user opt-in (`npx modern-web-guidance@latest set-allow-volatile-features`); that command was **not** run, so no verified quote or fallback was available and no rule is issued from them.

Each rule below is one sentence; every quote is copied verbatim from the retrieved guide body and every fallback line is copied verbatim from that guide's support/fallback section (or explicitly marked as absent).

## F1 — Intrinsic sizing

*Coverage note:* No intrinsic-size animation/calculation rule exists in C1–C64/Q1-Q8; C64 covers WAAPI but not size keywords.

### Intrinsic sizing · 1. Animate accordions/menus to auto/max-content with `interpolate-size`/`calc-size()` instead of max-height hacks; one end must be a fixed length

- **Rule:** Animate accordions/menus to auto/max-content with `interpolate-size`/`calc-size()` instead of max-height hacks; one end must be a fixed length.
- **Guide id:** `animate-to-intrinsic-sizes`
- **Exact retrieved quote:** “The `interpolate-size` property and `calc-size()` function allow the browser to natively interpolate between fixed lengths and intrinsic sizing keywords.”
- **Fallback line (verbatim):** “Browser support for interpolate-size: Limited availability.”
- **Policy:** Limited -> progressive enhancement; static fixed-height fallback; gate at BUILD (C56).

### Intrinsic sizing · 2. Use `calc-size()` only when arithmetic on an intrinsic size is needed, wrapped in `@supports` for capable browsers

- **Rule:** Use `calc-size()` only when arithmetic on an intrinsic size is needed, wrapped in `@supports` for capable browsers.
- **Guide id:** `calculate-with-intrinsic-sizes`
- **Exact retrieved quote:** “`calc-size()` is a CSS function for performing mathematical operations on intrinsic sizing keywords like `auto`, `min-content`, and `fit-content`.”
- **Fallback line (verbatim):** “Browser support for calc-size(): Limited availability.”
- **Policy:** Limited -> `@supports` progressive enhancement; static sizing fallback.

## F2 — Container & style queries

*Coverage note:* D3 names container queries and `:has()` (Widely) and style queries (Newly) but issues no per-capability rule; R21 mentions container queries only as a contested UX heuristic.

### Container & style queries · 1. Size a component from its own available width with `@container`, not the viewport, so cards work in sidebars and main areas alike

- **Rule:** Size a component from its own available width with `@container`, not the viewport, so cards work in sidebars and main areas alike.
- **Guide id:** `size-aware-styling`
- **Exact retrieved quote:** “Size-aware styling allows components to change their layout or appearance based on the space available to them, rather than the size of the whole screen.”
- **Fallback line (verbatim):** “Baseline status for Container queries (size): Widely available. It's been Baseline since 2023-02-14.”
- **Policy:** Widely available -> safe primary path; media-query fallback optional (guide emits one).

### Container & style queries · 2. Vary a component's layout by the presence of child content via `:has()` rather than injected modifier classes

- **Rule:** Vary a component's layout by the presence of child content via `:has()` rather than injected modifier classes.
- **Guide id:** `content-based-styling`
- **Exact retrieved quote:** “The `:has()` pseudo-class eliminates this need by acting as a parent selector.”
- **Fallback line (verbatim):** “Baseline status for :has(): Widely available. It's been Baseline since 2023-12-19.”
- **Policy:** Widely available -> safe primary; JS class fallback only if layout-critical.

### Container & style queries · 3. Let a container react to descendant state with `:has()` instead of downward-only selectors

- **Rule:** Let a container react to descendant state with `:has()` instead of downward-only selectors.
- **Guide id:** `child-state-based-styling`
- **Exact retrieved quote:** “The `:has()` pseudo-class changes this, allowing you to conditionally style a container element depending on the presence or state of its descendants.”
- **Fallback line (verbatim):** “Baseline status for :has(): Widely available. It's been Baseline since 2023-12-19.”
- **Policy:** Widely available -> safe primary; fallback for critical state styling.

### Container & style queries · 4. Make higher-order tokens (density/theme) react through `@container style()` so descendants adapt in component-appropriate ways; ship a selector default first

- **Rule:** Make higher-order tokens (density/theme) react through `@container style()` so descendants adapt in component-appropriate ways; ship a selector default first.
- **Guide id:** `design-token-reactivity`
- **Exact retrieved quote:** “This often meant that while many of their design tokens could exist as custom properties, higher-order design tokens could only be encoded as a selector pattern (i.e. using a class name or attribute convention) or as props/context in a JavaScript framework.”
- **Fallback line (verbatim):** “Baseline status for Container style queries: Newly available. It's been Baseline since 2026-05-19.”
- **Policy:** Newly available -> not for core features; selector-based default + style-query override; C56 check.

## F3 — Anchor positioning

*Coverage note:* D3 labels anchor positioning Newly available; no rule, fallback or use case is defined in the canonical skill.

### Anchor positioning · 1. Move a tab underline between active tabs with anchor positioning; fall back to a static `border-block-end` on the active tab

- **Rule:** Move a tab underline between active tabs with anchor positioning; fall back to a static `border-block-end` on the active tab.
- **Guide id:** `anchor-positioning-tab-underline`
- **Exact retrieved quote:** “With anchor positioning, you can create a smooth animation between the positions of the underline as the active tab changes.”
- **Fallback line (verbatim):** “Baseline status for the css.types.anchor capability: Newly available. It's been Baseline since 2026-01-13.”
- **Policy:** Newly available -> static border fallback mandatory when anchor unsupported.

### Anchor positioning · 2. Tether dropdowns/popovers to their trigger with anchor positioning so they flip at viewport edges instead of clipping

- **Rule:** Tether dropdowns/popovers to their trigger with anchor positioning so they flip at viewport edges instead of clipping.
- **Guide id:** `viewport-aware-dropdowns`
- **Exact retrieved quote:** “This overlay pattern comes with layout complexity, as the panel must remain tethered to a trigger element while adapting to viewport constraints.”
- **Fallback line (verbatim):** “Baseline status for Popover: Newly available. It's been Baseline since 2025-01-27.”
- **Policy:** Newly available -> top-layer/light-dismiss/popovertarget have no CSS-only equivalent; polyfill or manual fallback (guide: MANDATORY).

### Anchor positioning · 3. Flip a tooltip arrow with anchor-position container queries; hide the arrow where that query is unsupported

- **Rule:** Flip a tooltip arrow with anchor-position container queries; hide the arrow where that query is unsupported.
- **Guide id:** `position-aware-tooltips`
- **Exact retrieved quote:** “When building tooltips or popovers with CSS Anchor Positioning, the browser can automatically "flip" the element to a fallback position if it would otherwise overflow the viewport.”
- **Fallback line (verbatim):** “Browser support for Anchor position container queries: Limited availability.”
- **Policy:** Limited -> progressive enhancement; hide arrow via `@supports`.

## F4 — @starting-style

*Coverage note:* Absent from C1–C64/Q1-Q8; C15/Q5 cover motion intent but not entry/exit from `display:none` or the top layer.

### @starting-style · 1. Animate DOM insertion/removal and `display:none` toggles with `@starting-style` plus `transition-behavior: allow-discrete`

- **Rule:** Animate DOM insertion/removal and `display:none` toggles with `@starting-style` plus `transition-behavior: allow-discrete`.
- **Guide id:** `animate-element-entry-exit`
- **Exact retrieved quote:** “The `@starting-style` at-rule and `transition-behavior: allow-discrete` provide a declarative way to create smooth entry and exit animations.”
- **Fallback line (verbatim):** “Baseline status for @starting-style: Newly available. It's been Baseline since 2024-08-06.”
- **Policy:** Newly available -> element appears/disappears instantly where unsupported; still honor reduced-motion (Q5/Q8).

### @starting-style · 2. Animate dialogs/popovers in and out of the top layer with `@starting-style`, `allow-discrete` and `overlay`

- **Rule:** Animate dialogs/popovers in and out of the top layer with `@starting-style`, `allow-discrete` and `overlay`.
- **Guide id:** `animate-to-from-top-layer`
- **Exact retrieved quote:** “Elements that render in the "top layer" (like `<dialog>`, elements with the `popover` attribute, or tooltips) have historically been difficult to animate because they toggle between `display: none` and a visible state.”
- **Fallback line (verbatim):** “Browser support for overlay: Limited availability.”
- **Policy:** overlay Limited (Chromium-only) -> static show/hide fallback; @starting-style Newly available.

## F5 — View transitions

*Coverage note:* C63 already covers `@view-transition { navigation: auto }` + matching names generically; these rules add the missing cross-document load consistency, direction, scoping and DOM-state specifics only.

### View transitions · 1. Morph a persisting element across SPA states with `document

- **Rule:** Morph a persisting element across SPA states with `document.startViewTransition()`; unsupported browsers just swap the DOM instantly.
- **Guide id:** `same-document-transitions`
- **Exact retrieved quote:** “When a user clicks a product thumbnail to view its details, the thumbnail disappears and a new, larger image appears instantly elsewhere on the screen.”
- **Fallback line (verbatim):** “Baseline status for View transitions: Newly available. It's been Baseline since 2025-10-14.”
- **Policy:** Newly available -> progressive enhancement, no fallback animation needed.

### View transitions · 2. Drive MPA navigations with `@view-transition { navigation: auto }` and matched names; Firefox lacks the cross-document form in the v2 snapshot

- **Rule:** Drive MPA navigations with `@view-transition { navigation: auto }` and matched names; Firefox lacks the cross-document form in the v2 snapshot.
- **Guide id:** `cross-document-transitions`
- **Exact retrieved quote:** “Cross-document view transitions allow you to create smooth, app-like transitions between different pages of a Multi-Page Application (MPA).”
- **Fallback line (verbatim):** “Browser support for Cross-document view transitions: Limited availability.”
- **Policy:** Limited -> progressive enhancement; v2 contested note says not shipped in Firefox at 2026-11-27 -> C56 detect, plain navigation fallback.

### View transitions · 3. Make forward/back navigation slide content from the matching direction using view-transition classes

- **Rule:** Make forward/back navigation slide content from the matching direction using view-transition classes.
- **Guide id:** `directional-navigation-transitions`
- **Exact retrieved quote:** “Directional transitions can visually reinforce a spatial relationship between views.”
- **Fallback line (verbatim):** “Baseline status for View transitions: Newly available. It's been Baseline since 2025-10-14.”
- **Policy:** Newly available -> neutral cross-fade/instant swap fallback.

### View transitions · 4. Scope a transition to a subtree so the rest of the page stays interactive and fixed/popover layers are not obscured

- **Rule:** Scope a transition to a subtree so the rest of the page stays interactive and fixed/popover layers are not obscured.
- **Guide id:** `scoped-component-transitions`
- **Exact retrieved quote:** “Starting a view transition with `document.startViewTransition()` attaches the `::view-transition` overlay to the `:root` element, which blocks pointer events on the rest of the page, prevents concurrent transitions, and obscures `position: fixed` headers or open `[popover]` elements (even when nested view transition groups are used to prevent overflow bleeding).”
- **Fallback line (verbatim):** “Browser support for Element-scoped view transitions: Limited availability.”
- **Policy:** Limited (Chromium 147) -> root-scoped transition or no transition fallback; C56 check.

### View transitions · 5. Load critical CSS/JS and parse the initial view before starting a cross-document transition so the snapshot is not of an unstyled page

- **Rule:** Load critical CSS/JS and parse the initial view before starting a cross-document transition so the snapshot is not of an unstyled page.
- **Guide id:** `consistent-cross-document-transitions`
- **Exact retrieved quote:** “If the new page has not finished loading critical resources — stylesheets, layout scripts, or key DOM elements — the transition animates to an incomplete or unstyled state.”
- **Fallback line (verbatim):** “Browser support for Cross-document view transitions: Limited availability.”
- **Policy:** Limited -> plain navigation fallback (rule `@view-transition` ignored); no flash of unstyled snapshot.

## F6 — Scroll-driven effects

*Coverage note:* C63 covers `animation-timeline: scroll()/view()` generically and C58/C62 cover GSAP scroll; these rules add concrete patterns, `scrollsnapchange` and scroll-state queries not in the skill.

### Scroll-driven effects · 1. Fade/scale elements on scrollport entry/exit with `animation-timeline: view()`; decorative-only effects need no fallback

- **Rule:** Fade/scale elements on scrollport entry/exit with `animation-timeline: view()`; decorative-only effects need no fallback.
- **Guide id:** `scroll-entry-exit-effects`
- **Exact retrieved quote:** “Entry and exit effects are animations that are triggered when an element enters or leaves the viewport.”
- **Fallback line (verbatim):** “Baseline status for Scroll-driven animations: Newly available. It's been Baseline since 2026-10-27.”
- **Policy:** Newly available -> no fallback for decorative; scroll listener fallback for meaningful reveals; respect reduced motion.

### Scroll-driven effects · 2. Create depth by driving foreground/background layers at different rates from one scroll timeline

- **Rule:** Create depth by driving foreground/background layers at different rates from one scroll timeline.
- **Guide id:** `parallax-scroll-effects`
- **Exact retrieved quote:** “A parallax effect on scroll is a visual technique where different layers of content move at varying speeds as the user scrolls down a page.”
- **Fallback line (verbatim):** “Baseline status for Scroll-driven animations: Newly available. It's been Baseline since 2026-10-27.”
- **Policy:** Newly available -> static layers fallback; transform-only, never scroll-listener layout writes (C58/Q8).

### Scroll-driven effects · 3. Drive a target element's properties from a different element's scroll progress with CSS Scroll-Driven Animations

- **Rule:** Drive a target element's properties from a different element's scroll progress with CSS Scroll-Driven Animations.
- **Guide id:** `scrollytelling`
- **Exact retrieved quote:** “It involves animating elements on a page as the user scrolls, effectively telling a story or guiding the user through a narrative.”
- **Fallback line (verbatim):** “Baseline status for Scroll-driven animations: Newly available. It's been Baseline since 2026-10-27.”
- **Policy:** Newly available -> scroll-listener or IntersectionObserver fallback; compositor-only properties.

### Scroll-driven effects · 4. Render a scroll progress bar from `animation-timeline: scroll()` instead of scroll handlers

- **Rule:** Render a scroll progress bar from `animation-timeline: scroll()` instead of scroll handlers.
- **Guide id:** `scroll-progress-indicator`
- **Exact retrieved quote:** “A scroll progress indicator is a common user interface pattern that visually communicates the user's progress through a scrollable document or container.”
- **Fallback line (verbatim):** “Baseline status for Scroll-driven animations: Newly available. It's been Baseline since 2026-10-27.”
- **Policy:** Newly available -> decorative, omit fallback; keep accessible text alternative.

### Scroll-driven effects · 5. Sync nav indicators and panels to the settled snap item via `scrollsnapchange`

- **Rule:** Sync nav indicators and panels to the settled snap item via `scrollsnapchange`.
- **Guide id:** `scroll-snap-state-sync`
- **Exact retrieved quote:** “The `scrollsnapchange` event provides a native, efficient way to detect when a scroller has settled on a new snap target, making it useful for synchronizing sidebars or highlighting the active section in a table of contents.”
- **Fallback line (verbatim):** “Browser support for Scroll snap events: Limited availability.”
- **Policy:** Limited -> IntersectionObserver fallback (note: fires during scroll, not only at settle).

### Scroll-driven effects · 6. Give a sticky header its stuck-state styling through scroll-state container queries rather than scroll listeners

- **Rule:** Give a sticky header its stuck-state styling through scroll-state container queries rather than scroll listeners.
- **Guide id:** `state-aware-sticky-headers`
- **Exact retrieved quote:** “Modern CSS allows you to handle this natively using **Scroll State Queries**.”
- **Fallback line (verbatim):** “Browser support for Container scroll-state queries: Limited availability.”
- **Policy:** Limited -> header still sticks; loses visual transform; acceptable progressive enhancement.

## F7 — Dialog & popover

*Coverage note:* The registry carries shadcn/Radix dialog but C1–C64 has no native `<dialog>`/Popover/Invoker/closedby rule; this is a clean gap.

### Dialog & popover · 1. Use native `<dialog>` for modal/non-modal overlays to get semantics, focus handling, top layer and Esc for free

- **Rule:** Use native `<dialog>` for modal/non-modal overlays to get semantics, focus handling, top layer and Esc for free.
- **Guide id:** `dialog`
- **Exact retrieved quote:** “It provides the accessibility semantics, focus handling, top-layer rendering and `Esc` handling that custom overlays have to rebuild by hand.”
- **Fallback line (verbatim):** “Browser support for <dialog closedby>: Limited availability.”
- **Policy:** Native dialog baseline; `closedby` Limited -> Esc/back still work, JS click-outside fallback if required.

### Dialog & popover · 2. Toggle dialogs/popovers from buttons with `commandfor`/`command` (Invoker Commands) instead of custom listeners

- **Rule:** Toggle dialogs/popovers from buttons with `commandfor`/`command` (Invoker Commands) instead of custom listeners.
- **Guide id:** `declarative-dialog-popover-control`
- **Exact retrieved quote:** “Use the Invoker Commands API to toggle the visibility of `<dialog>` and `[popover]` elements directly from HTML buttons, eliminating the need for custom JavaScript event listeners.”
- **Fallback line (verbatim):** “Baseline status for Invoker commands: Newly available. It's been Baseline since 2025-12-12.”
- **Policy:** Newly available -> polyfill MANDATORY with feature detection; Popover Newly available.

### Dialog & popover · 3. Enable click-outside close declaratively with `closedby`; supply a JS hit-test fallback where Safari lacks it

- **Rule:** Enable click-outside close declaratively with `closedby`; supply a JS hit-test fallback where Safari lacks it.
- **Guide id:** `light-dismiss-a-dialog`
- **Exact retrieved quote:** “The `closedby` attribute provides a declarative way to enable this behavior without custom JavaScript.”
- **Fallback line (verbatim):** “Browser support for <dialog closedby>: Limited availability.”
- **Policy:** Limited, Safari unsupported -> MANDATORY JS click-outside fallback (guide).

### Dialog & popover · 4. Contain background scrolling while a modal is open with `overscroll-behavior`/scroll containment, treated as progressive enhancement

- **Rule:** Contain background scrolling while a modal is open with `overscroll-behavior`/scroll containment, treated as progressive enhancement.
- **Guide id:** `prevent-page-scroll-under-modal-dialog`
- **Exact retrieved quote:** “While that blocks pointer clicks and keyboard focus on the underlying page, it does not prevent scrolling:”
- **Fallback line (verbatim):** “Browser support for overscroll-behavior: Limited availability.”
- **Policy:** Limited -> do not feature-detect via `@supports` (false positive); dialog still contains scroll where supported.

## F8 — Forms & autofill

*Coverage note:* No form-autofill or validation-timing capability in C1–C64/Q1-Q8; `forms` is not in the skill registry.

### Forms & autofill · 1. Use correct `autocomplete`, `type` and `inputmode` values so sign-in forms are secure, accessible and autofillable

- **Rule:** Use correct `autocomplete`, `type` and `inputmode` values so sign-in forms are secure, accessible and autofillable.
- **Guide id:** `autofill-sign-in-form`
- **Exact retrieved quote:** “Use cross-platform browser features to build sign-in forms that are secure, accessible and easy to use.”
- **Fallback line (verbatim):** “Autofill is a progressive enhancement. In browsers that do not support autofill, users will simply need to manually enter their sign-in credentials. The semantic HTML constraints (such as `type`, `inputmode`, and `required`) will still function appropriately to validate user input and provide the correct virtual keyboards.”
- **Policy:** Stable HTML baseline -> manual entry fallback; allow Unicode names (guide).

### Forms & autofill · 2. Style `:autofill` fields to match the design system; it stops matching once the user edits

- **Rule:** Style `:autofill` fields to match the design system; it stops matching once the user edits.
- **Guide id:** `autofill-highlight-inputs`
- **Exact retrieved quote:** “It matches fields filled by the browser or by the user picking an autofill suggestion, and stops matching once the user edits the field, even if the value is identical.”
- **Fallback line (verbatim):** “Browser support for :autofill: Limited availability.”
- **Policy:** Limited (no Firefox) -> default tint remains; no JS fallback (guide).

### Forms & autofill · 3. Tint native checkbox/radio/range/progress with `accent-color` instead of rebuilding them; add `@supports not` custom fallback

- **Rule:** Tint native checkbox/radio/range/progress with `accent-color` instead of rebuilding them; add `@supports not` custom fallback.
- **Guide id:** `brand-consistent-forms`
- **Exact retrieved quote:** “For browsers that do not support `accent-color`, the form controls fall back to the browser's default appearance.”
- **Fallback line (verbatim):** “For browsers that do not support `accent-color`, the form controls fall back to the browser's default appearance. To ensure full brand consistency and high reliability across all environments, you MUST implement a custom fallback strategy using the established "visually hidden input" technique.”
- **Policy:** Limited -> `@supports not` custom fallback MANDATORY; keep ≥3:1 base contrast (guide).

### Forms & autofill · 4. Sync `aria-invalid` with the visual `:user-invalid` state so screen readers hear errors only after interaction

- **Rule:** Sync `aria-invalid` with the visual `:user-invalid` state so screen readers hear errors only after interaction.
- **Guide id:** `accessible-error-announcement`
- **Exact retrieved quote:** “Standard HTML5 validation provides visual feedback (via `:invalid` or `:user-invalid`), but it doesn't automatically synchronize with accessibility attributes like `aria-invalid`.”
- **Fallback line (verbatim):** “Baseline status for :user-valid and :user-invalid: Widely available. It's been Baseline since 2023-11-02.”
- **Policy:** Widely available -> safe primary; no-JS validation still required (R7/Q1).

## F9 — Icons

*Coverage note:* C10 fixes the `icons.yaml` DNA; the selected rule adds CSS icon-system parameterization and forced-colors/a11y behavior without restating C10.

### Icons · 1. Parameterize one CSS icon system with masks/`currentColor` and inheritable `--icon-style-*` tokens; keep decorative icons hidden from AT

- **Rule:** Parameterize one CSS icon system with masks/`currentColor` and inheritable `--icon-style-*` tokens; keep decorative icons hidden from AT.
- **Guide id:** `icons`
- **Exact retrieved quote:** “Icon storage and rendering are separate choices.”
- **Fallback line (verbatim):** “To support browsers without Container Style Queries, use classes or component selectors as fallback hooks. Keep icon selection in custom properties; inline-style selectors alone miss icons assigned through CSS rules.”
- **Policy:** Style-query tier Newly available -> class/component fallback hooks; mask icons need `forced-color-adjust: none` where fill is essential.

## F10 — Scrollbar theming

*Coverage note:* Absent from C1–C64/Q1-Q8 except `color-scheme` being mentioned inside dark-mode pins; no scrollbar rule.

### Scrollbar theming · 1. Theme scrollbars with `scrollbar-color`/`scrollbar-width` instead of custom JS scrollbar widgets

- **Rule:** Theme scrollbars with `scrollbar-color`/`scrollbar-width` instead of custom JS scrollbar widgets.
- **Guide id:** `customize-scrollbar-color-and-thickness`
- **Exact retrieved quote:** “You can customize the appearance of scrollbars using the standard CSS properties `scrollbar-color` and `scrollbar-width`.”
- **Fallback line (verbatim):** “Baseline status for scrollbar-width: Newly available. It's been Baseline since 2024-12-11.”
- **Policy:** Newly available -> default UA scrollbar fallback; no critical interaction depends on it.

### Scrollbar theming · 2. Theme browser-generated UI (`::selection`, form controls, pickers, scrollbars) with CSS rather than re-creating it

- **Rule:** Theme browser-generated UI (`::selection`, form controls, pickers, scrollbars) with CSS rather than re-creating it.
- **Guide id:** `browser-ui-theming`
- **Exact retrieved quote:** “Most browser-generated UI can be customized to some extent using CSS.”
- **Fallback line (verbatim):** “Even if it requires modern features, it degrades gracefully in older browsers, and thus often does not require a polyfill or fallback.”
- **Policy:** No polyfill needed (guide); pair with `color-scheme` and forced-colors tokens.

### Scrollbar theming · 3. Keep scrollbars legible in high-contrast/forced-colors modes; do not hide them when they are the only scroll cue

- **Rule:** Keep scrollbars legible in high-contrast/forced-colors modes; do not hide them when they are the only scroll cue.
- **Guide id:** `adapt-scrollbar-to-contrast-preferences`
- **Exact retrieved quote:** “Users who enable high-contrast modes in their operating system or browser expect UI elements (like scrollbars) to be extremely legible, often relying on stark foreground-background separation rather than subtle grays or theme colors.”
- **Fallback line (verbatim):** “Baseline status for scrollbar-color: Newly available. It's been Baseline since 2025-12-12.”
- **Policy:** Newly available -> system-color fallback under `forced-colors: active`; never rely on scrollbar alone for scroll affordance.

## F11 — Responsive tables

*Coverage note:* No table capability in C1–C64/Q1-Q8; only generic 320px reflow in Q1.

### Responsive tables · 1. Keep a semantic `<table>`, add sticky headers and a stacked small-screen presentation rather than div-based tables

- **Rule:** Keep a semantic `<table>`, add sticky headers and a stacked small-screen presentation rather than div-based tables.
- **Guide id:** `responsive-table`
- **Exact retrieved quote:** “This guide demonstrates how to use **sticky positioning** to keep headers visible during scrolling and how to transform the table into a mobile-friendly "stacked" layout when space is limited.”
- **Fallback line (verbatim):** No Baseline/fallback statement emitted by this guide.
- **Policy:** No Baseline line in guide -> semantic table + CSS is the universal baseline; stacked view is enhancement; keep 320px reflow (Q1).

### Responsive tables · 2. Progressively enhance a complete semantic `<table>` with clickable column-header sorting

- **Rule:** Progressively enhance a complete semantic `<table>` with clickable column-header sorting.
- **Guide id:** `sortable-table`
- **Exact retrieved quote:** “Start from a complete, semantic `<table>` that is readable without JavaScript, then enhance it.”
- **Fallback line (verbatim):** “Baseline status for Invoker commands: Newly available. It's been Baseline since 2025-12-12.”
- **Policy:** Newly available (invoker option) -> plain semantic table readable without JS; sort is enhancement.

## F12 — Focus & a11y

*Coverage note:* C32/R1/R2/Q1 gate keyboard/focus/reflow but do not prescribe OS text scale, spatial arrow navigation, `hidden=until-found` or DOM-preserving truncation.

### Focus & a11y · 1. Honor OS text scale with relative units and the `text-scale` meta opt-in; never override the root font-size when opted in

- **Rule:** Honor OS text scale with relative units and the `text-scale` meta opt-in; never override the root font-size when opted in.
- **Guide id:** `respect-os-text-scale`
- **Exact retrieved quote:** “By default, mobile browsers ignore these OS-level accessibility settings to prevent legacy, fixed-pixel websites from breaking visually.”
- **Fallback line (verbatim):** “Browser support for <meta name="text-scale">: Limited availability.”
- **Policy:** Limited (Chromium only) -> relative units still scale with browser font settings; no double-scaling with `env(preferred-text-scale)`.

### Focus & a11y · 2. Add arrow-key focus only to composite widgets, using live geometry and preserving native boundary scrolling

- **Rule:** Add arrow-key focus only to composite widgets, using live geometry and preserving native boundary scrolling.
- **Guide id:** `spatial-navigation`
- **Exact retrieved quote:** “Directional focus navigation (using arrow keys or D-Pads) enables keyboard-only and alternative-input users to navigate interactive items based on their visual 2D layout.”
- **Fallback line (verbatim):** No Baseline/fallback statement emitted by this guide.
- **Policy:** No Baseline line in guide -> plain JS/DOM baseline; keep Tab order and never `preventDefault` at boundaries.

### Focus & a11y · 3. Hide content with `<details>` or `hidden="until-found"` so find-in-page, fragment deep links and AT still reach it

- **Rule:** Hide content with `<details>` or `hidden="until-found"` so find-in-page, fragment deep links and AT still reach it.
- **Guide id:** `search-hidden-content`
- **Exact retrieved quote:** “To hide content visually but still allow it to be searchable by users and enable it to be deep linked to via URL fragments and "Scroll to Text Fragment" links, you can use either the HTML `<details>` element or the `hidden="until-found"` attribute.”
- **Fallback line (verbatim):** “Browser support for hidden="until-found": Limited availability.”
- **Policy:** Limited -> `<details>` (Widely available) fallback; never `display:none` on `until-found` nodes.

### Focus & a11y · 4. Keep truncated single-line text in the DOM and reveal the full value via a scroll-driven fade/ticker

- **Rule:** Keep truncated single-line text in the DOM and reveal the full value via a scroll-driven fade/ticker.
- **Guide id:** `single-line-overflow`
- **Exact retrieved quote:** “Keep the full text in the DOM and only adapt how it renders: the full text is the accessible name, and what find-in-page, copy, and search see.”
- **Fallback line (verbatim):** “Baseline status for Scroll-driven animations: Newly available. It's been Baseline since 2026-10-27.”
- **Policy:** Newly available -> plain ellipsis truncation fallback; text never lost from DOM.

## F13 — CWV & INP

*Coverage note:* Q2/C21/R17 bind the INP/LCP/CLS budget but do not specify yielding, attribution APIs, post-load paint metrics or LCP priority; no overlap with the budget itself.

### CWV & INP · 1. Yield long synchronous work with `scheduler

- **Rule:** Yield long synchronous work with `scheduler.yield()` so input can be handled and INP stays low.
- **Guide id:** `break-up-long-tasks`
- **Exact retrieved quote:** “To prevent this, yield control back to the browser periodically with `scheduler.yield()`, which pauses an already-running task so the browser can handle pending user input and rendering before continuing.”
- **Fallback line (verbatim):** “Browser support for Scheduler API: Limited availability.”
- **Policy:** Limited (no Safari) -> `setTimeout`/`requestIdleCallback` yield fallback; Q2 INP ≤200ms still binds.

### CWV & INP · 2. Attribute poor INP with Event Timing and Long Animation Frames entries instead of guessing

- **Rule:** Attribute poor INP with Event Timing and Long Animation Frames entries instead of guessing.
- **Guide id:** `identify-inp-causes`
- **Exact retrieved quote:** “Interaction to Next Paint (INP) is a metric based on the Event Timing API.”
- **Fallback line (verbatim):** “Baseline status for Event timing performance entries: Newly available. It's been Baseline since 2025-12-12.”
- **Policy:** Newly available / LoAF Limited -> fall back to total blocking time and field RUM; never cite FID (R17).

### CWV & INP · 3. Measure post-load interaction and soft-navigation paint gaps with `interaction-contentful-paint`/`soft-navigation` entries

- **Rule:** Measure post-load interaction and soft-navigation paint gaps with `interaction-contentful-paint`/`soft-navigation` entries.
- **Guide id:** `interaction-paint-timing`
- **Exact retrieved quote:** “The `InteractionContentfulPaint` (`interaction-contentful-paint`) and `PerformanceSoftNavigation` (`soft-navigation`) performance entry types fill this gap.”
- **Fallback line (verbatim):** “Browser support for Interaction contentful paint performance entries: Limited availability.”
- **Policy:** Limited (Chromium 151 only) -> use INP + LCP as the measured baseline; mark unverified (Q2).

### CWV & INP · 4. Set `fetchpriority="high"` on the LCP image and deprioritize non-critical images

- **Rule:** Set `fetchpriority="high"` on the LCP image and deprioritize non-critical images.
- **Guide id:** `optimize-image-priority`
- **Exact retrieved quote:** “Using `fetchpriority` on an `<img>` element allows you to explicitly signal an image's importance to the browser, ensuring critical images load faster while non-essential ones don't compete for bandwidth.”
- **Fallback line (verbatim):** “Baseline status for Fetch priority: Newly available. It's been Baseline since 2024-10-29.”
- **Policy:** Newly available -> browser heuristics fallback; never use deprecated `importance`/`loading=auto`.

## F14 — WebGL shaders / canvas

*Coverage note:* C41–C52 already own renderers, TSL, shaders, worklets and feature detection; only the off-screen suspend/resume rule is selected to avoid duplication.

### WebGL shaders / canvas · 1. Pause canvas/WebGL rAF and polling off-screen with `content-visibility:auto` / IntersectionObserver and resume just in time

- **Rule:** Pause canvas/WebGL rAF and polling off-screen with `content-visibility:auto` / IntersectionObserver and resume just in time.
- **Guide id:** `efficient-background-processing`
- **Exact retrieved quote:** “Pause heavy background tasks when a component is not being rendered by the browser to conserve system resources and battery life.”
- **Fallback line (verbatim):** “Baseline status for content-visibility: Newly available. It's been Baseline since 2025-09-15.”
- **Policy:** Newly available -> visibilitychange/IntersectionObserver fallback; complements C41–C52, does not duplicate shader pins.

## F15 — Color & OKLCH

*Coverage note:* C6/C9/R21 own token contrast and WCAG; no OKLCH gamut, interpolation-space or `contrast-color()` guidance exists.

### Color & OKLCH · 1. Generate tints with `color-mix(in oklab, …)`, not by raw lightness edits in `oklch`/`oklab`, because browsers lack gamut mapping; add forced-colors token fallbacks

- **Rule:** Generate tints with `color-mix(in oklab, …)`, not by raw lightness edits in `oklch`/`oklab`, because browsers lack gamut mapping; add forced-colors token fallbacks.
- **Guide id:** `color`
- **Exact retrieved quote:** “While that is theoretically the correct way, browsers do not yet implement gamut mapping, so the resulting color is unpredictable.”
- **Fallback line (verbatim):** “- **Support Forced Colors Mode**: In Forced Colors Mode (High Contrast on Windows), the browser overrides author colors with system keywords, removes `box-shadow`, `text-shadow`, and gradient backgrounds, and may also remove `border-image`. `url()` background images can't be relied on either: they may be removed, or kept in their own colors, which may not contrast with the system colors. Define system color fallbacks for color tokens using `@media (forced-colors: active)`.”
- **Policy:** No Baseline line in guide -> `color-mix(in oklab)` is the in-gamut fallback; forced-colors system tokens; 4.5:1/3:1 still bind.

### Color & OKLCH · 2. Use `contrast-color()` for readable text on dynamic backgrounds; hard-code a contrasting color where unsupported

- **Rule:** Use `contrast-color()` for readable text on dynamic backgrounds; hard-code a contrasting color where unsupported.
- **Guide id:** `contrast-color`
- **Exact retrieved quote:** “The `contrast-color()` CSS function resolves to `black` (`rgb(0, 0, 0)`) or `white` (`rgb(255, 255, 255)`), maximizing the contrast ratio (targeting at least 4.5:1 WCAG AA contrast) against the specified solid `<color>` value.”
- **Fallback line (verbatim):** “Baseline status for contrast-color(): Newly available. It's been Baseline since 2026-04-10.”
- **Policy:** Newly available -> hard-coded contrasting color for fixed backgrounds (guide MANDATORY).

### Color & OKLCH · 3. Declare `color-scheme` so UA scrollbars, form controls and canvas match the theme and white flash is reduced

- **Rule:** Declare `color-scheme` so UA scrollbars, form controls and canvas match the theme and white flash is reduced.
- **Guide id:** `dark-mode`
- **Exact retrieved quote:** “This informs the browser that it can automatically theme native UI elements—like scrollbars, form controls, and the default canvas background—to match your site's design and help minimize white flashes during initial loading.”
- **Fallback line (verbatim):** “Baseline status for color-scheme: Widely available. It's been Baseline since 2022-02-03.”
- **Policy:** Widely available -> progressive enhancement; unsupported UAs stay light.

## F16 — Fluid typography

*Coverage note:* C29/Q3 polish type but no rule names `clamp()`, container-relative scaling, `text-box` or `text-wrap` strategy.

### Fluid typography · 1. Use unitless line-height and `clamp(rem, rem+vw, rem)` for type that scales without breaking 200% zoom or 320px reflow

- **Rule:** Use unitless line-height and `clamp(rem, rem+vw, rem)` for type that scales without breaking 200% zoom or 320px reflow.
- **Guide id:** `typography`
- **Exact retrieved quote:** “**DO** combine viewport-relative and font-relative units in `clamp()` for font sizes that scale with the viewport size while ensuring they stay within a desired range.”
- **Fallback line (verbatim):** “- **Support user zoom preferences**: Allow users to resize text up to 200% without loss of content or functionality, and let text reflow at a 320 CSS px viewport width without horizontal scrolling (WCAG 1.4.10 Reflow); avoid `white-space: nowrap` and fixed widths on running text.”
- **Policy:** No Baseline line in guide -> clamp() is stable; zoom/reflow (WCAG 1.4.10) is the binding fallback.

### Fluid typography · 2. Scale internal spacing/type from the container's own size with container query units; fall back to viewport units or media queries

- **Rule:** Scale internal spacing/type from the container's own size with container query units; fall back to viewport units or media queries.
- **Guide id:** `fluid-scaling`
- **Exact retrieved quote:** “Fluid scaling allows components to adjust their internal proportions (like font sizes and spacing) based on their current dimensions.”
- **Fallback line (verbatim):** “Baseline status for Container queries (size): Widely available. It's been Baseline since 2023-02-14.”
- **Policy:** Widely available -> viewport-unit/media-query fallback supplied by guide.

### Fluid typography · 3. Use `text-box`/`text-fit` for poster-style equal-width headline lines; keep tight `line-height` as the no-op fallback

- **Rule:** Use `text-box`/`text-fit` for poster-style equal-width headline lines; keep tight `line-height` as the no-op fallback.
- **Guide id:** `equal-width-text-lines`
- **Exact retrieved quote:** “Poster-style lockups where each line is scaled so it spans the container's full width can create visually striking headings.”
- **Fallback line (verbatim):** “Browser support for text-box: Limited availability.”
- **Policy:** Limited (no Firefox) -> tight line-height fallback is a no-op under support.

### Fluid typography · 4. Use `text-wrap: balance` on headings and `pretty` on short paragraphs, deliberately rather than on `*`

- **Rule:** Use `text-wrap: balance` on headings and `pretty` on short paragraphs, deliberately rather than on `*`.
- **Guide id:** `improve-text-layout-and-legibility`
- **Exact retrieved quote:** “The layout of text, particularly at the ends of lines and ends of paragraphs, can impact the legibility and aesthetic appeal of a page.”
- **Fallback line (verbatim):** “Baseline status for text-wrap: balance: Newly available. It's been Baseline since 2024-05-13.”
- **Policy:** balance Newly available / pretty Limited -> normal wrapping fallback; performance cost on `*`.

## F17 — Visual effects

*Coverage note:* C14 owns generative art and C29/Q3 own polish; none of the CSS masking/blend/interpolation recipes below appears in C1–C64.

### Visual effects · 1. Specify gradient/`color-mix()` interpolation with `in oklab` (neutrals) or `in oklch` (saturated hues) behind `@supports`

- **Rule:** Specify gradient/`color-mix()` interpolation with `in oklab` (neutrals) or `in oklch` (saturated hues) behind `@supports`.
- **Guide id:** `visual-effects`
- **Exact retrieved quote:** “Use `in oklab` or `in oklch` to explicitly specify the interpolation color space for gradients or `color-mix()`.”
- **Fallback line (verbatim):** “Some pre-2024 browsers do not support gradient color interpolation space.”
- **Policy:** Pre-2024 gap -> `@supports (background: linear-gradient(in oklab, …))` flag fallback; no fallback needed for `color-mix()` itself.

### Visual effects · 2. Clip to organic/brush-stroke shapes with `mask-image`, not geometric `clip-path`

- **Rule:** Clip to organic/brush-stroke shapes with `mask-image`, not geometric `clip-path`.
- **Guide id:** `complex-shapes`
- **Exact retrieved quote:** “To clip elements to complex, free-form shapes like brush strokes or organic textures, use CSS Masking (`mask-image`).”
- **Fallback line (verbatim):** “Baseline status for Masks: Widely available. It's been Baseline since 2023-12-07.”
- **Policy:** Widely available -> rectangular degradation acceptable; keep text readable outside mask.

### Visual effects · 3. Combine masks for notches/cutouts while keeping text layers outside the mask so content stays readable

- **Rule:** Combine masks for notches/cutouts while keeping text layers outside the mask so content stays readable.
- **Guide id:** `shaped-cutouts`
- **Exact retrieved quote:** “CSS Masking allows you to clip an element to a custom shape, such as adding a notch to a card or creating a shaped border.”
- **Fallback line (verbatim):** “Baseline status for Masks: Widely available. It's been Baseline since 2023-12-07.”
- **Policy:** Widely available -> unmasked rectangular fallback, content unaffected.

### Visual effects · 4. Fade truncated/paywalled content with a gradient mask, not a translucent overlay

- **Rule:** Fade truncated/paywalled content with a gradient mask, not a translucent overlay.
- **Guide id:** `teaser`
- **Exact retrieved quote:** “To fade out the end of a container's content (e.g., a teaser for payment-walled text), use CSS Masking with a linear gradient, NOT a semi-transparent overlay which imposes design constraints on the background and interaction.”
- **Fallback line (verbatim):** “Baseline status for Masks: Widely available. It's been Baseline since 2023-12-07.”
- **Policy:** Widely available -> no fallback needed; do NOT add `-webkit-mask-image` (guide).

### Visual effects · 5. Animate `translate`/`rotate`/`scale` individually so one property can change without restating the whole chain

- **Rule:** Animate `translate`/`rotate`/`scale` individually so one property can change without restating the whole chain.
- **Guide id:** `individual-transform-properties`
- **Exact retrieved quote:** “The `transform` property allows you to apply multiple transformations in a specified order, but any changes to a single transformation require re-specifying the entire transformation chain.”
- **Fallback line (verbatim):** “Baseline status for Individual transform properties: Widely available. It's been Baseline since 2022-08-05.”
- **Policy:** Widely available -> `@supports not (translate: 0px)` restates the full `transform` chain (guide).

## Gaps

1. **Gated WebGL/canvas and text-decoration guides (blocked, not selected).** `apply-webgl-shaders`, `interactive-content-in-3d-scenes` and `export-html-media-from-canvas` are gated as volatile `canvas-html` (single engine); `custom-text-decorations` is gated as volatile `text-decoration-skip-spaces`. The CLI withheld their bodies and state: *“Volatile features require explicit project opt-in… Never bypass this gate (`set-allow-volatile-features`, `.mwgrc`, raw `.md` files).”* No exact quote or fallback could be retrieved under the default policy, so none is issued. The unlock command is `npx modern-web-guidance@latest set-allow-volatile-features` and was **not** executed. God-tier C41–C52 covers shader engineering through pinned renderers instead of these canvas-html recipes, so the audit leaves no unverified claim behind.
2. **Unselected component-recipe family.** The catalog contains ~25 component guides (`accordion`, `tabs`, `carousel`, `navbar`, `navigation-drawer`, `menu`, `context-menu`, `app-menus`, `toolbar`, `breadcrumbs`, `scrollspy`, `hovercard`, `checkbox`, `switch`, `slider`, `progress`, `progress-ring`, `spinner`, `persistent-toast-notifications`, `dark-mode-toggle`, `stack-drill-down`, `drag-and-drop`, `sortable-table` [selected], etc.). God-tier C24/D1–D7 owns component *sourcing* (shadcn/Radix/headless); native recipes are not mirrored here to avoid duplicating that rule. Revisit only if the canonical skill adds a component-recipes capability.
3. **Other unselected scroll/gesture family.** `pull-to-reveal`, `swipe-to-remove`, `swipe-to-reveal`, `drag`, `2d-panning`, `interest-triggered-action-previews`, `persistent-app-tours`, `group-element-transitions`, `dynamic-sort`, `move-dom-element-without-losing-state`, `highlight-text-ranges`, `faster-spa-view-transitions`, `scroll-target-on-load`, `scroll-completion-effects`, `scroll-snap-realtime-feedback`, `state-aware-sticky-headers` [selected], `shrinking-header-on-scroll`, `single-line-overflow` [selected]. These are narrower than the selected cross-family rules; Q8 already gates scrub/snap sync generically.
4. **Out-of-scope catalog families not audited.** WebMCP/agentic, passkeys/security/privacy, Temporal/date, on-device language/summarizer/translator, WASM/C++, and PWA install/origin transfer are not visual/UI capabilities and were excluded from selection.
5. **Cross-document View Transitions conflict stays [CONTESTED].** The retrieved `cross-document-transitions` guide lists Firefox 144 (Oct 2025) support, while god-tier v2 line 480 states cross-document View Transitions are not shipped in Firefox as of 2026-11-27. This audit does not settle it: C56 runtime detection plus a plain-navigation fallback is required, and the claim stays excluded from binding decisions.
6. **No Baseline line guides.** `responsive-table`, `spatial-navigation`, `color` and `typography` emit no Baseline/support line. Their policy rows are marked as guide-prescribed fallbacks only; no Baseline tier was invented for them.
7. **`legacy-scan` not run** per SCOPE; this audit reports catalog capability gaps only, not codebase findings.
