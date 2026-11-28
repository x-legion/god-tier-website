# Award-Tier Design Ruleset — distilled SOTA (2026-11-27)

Terse imperatives. `[OFFICIAL]` = standard/spec/government guidance; `[PRACTITIONER]` = consultancy/vendor heuristic. `[CONTESTED]` = disputed or unverified — do not present as settled. All source retrieval dates 2026-11-27.

1. [OFFICIAL] Target WCAG 2.2 Level AA as the only stable conformance baseline; treat 2.1 and earlier as superseded. Scope it to dynamic content, multimedia, mobile, and AI web interfaces; extend to native via WCAG2ICT. Source: https://www.w3.org/WAI/standards-guidelines/wcag/

2. [OFFICIAL] Implement all nine WCAG 2.2 additions: 2.4.11 Focus Not Obscured (Minimum, AA), 2.4.12 Focus Not Obscured (Enhanced, AAA), 2.4.13 Focus Appearance (AAA), 2.5.7 Dragging Movements (AA), 2.5.8 Target Size (Minimum, AA), 3.2.6 Consistent Help (A), 3.3.7 Redundant Entry (A), 3.3.8 Accessible Authentication (Minimum, AA), 3.3.9 Accessible Authentication (Enhanced, AAA). Corollary: keep the focused control visible; give focus indicator >=3:1 contrast and a 2-CSS-pixel-perimeter area; offer a non-dragging alternative; allow cognitive-test-free login (copy/paste, password manager, object recognition); never force re-entry. Source: https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/

3. [OFFICIAL] [CONTESTED] Never claim WCAG 3.0 conformance; it is a draft Working Draft (latest 2026-09-10) with a non-final structure, guidelines, and conformance model; no WCAG 2.3 is planned. CONTESTED: vendors market "WCAG 3 alignment" prematurely — 2.2 AA is the sole stable target. Sources: https://www.w3.org/TR/2026/WD-wcag-3.0-20260910/ ; https://www.w3.org/WAI/standards-guidelines/wcag/faq/

4. [OFFICIAL] Use WCAG-EM 2.0 for structured conformance evaluation, but label it draft (First Draft Note 2026-02-05), not a finished methodology. Source: https://www.w3.org/WAI/news/2/

5. [OFFICIAL] Design cognitive accessibility as an explicit workstream: reduce memory/executive-function load, provide supported decision-making paths, make conversational agents predictable. Flag as draft research notes (Voice Systems, Wayfinding, Online Safety, Supported Decision-Making). Sources: https://www.w3.org/TR/coga-research-modules/ ; https://www.w3.org/WAI/cognitive/

6. [OFFICIAL] [CONTESTED] Adopt DTCG Design Tokens Format 2025.10 (Format/Color/Resolver modules, published 2025-10-28) as the stable, vendor-neutral exchange format; generate cross-platform tokens from one file. CONTESTED: it is a W3C Community Group Final Report, explicitly NOT a W3C Standard and not on the Standards Track — never call it a W3C Recommendation. Sources: https://www.designtokens.org/tr/2025.10/ ; https://www.w3.org/community/design-tokens/2025/10/28/design-tokens-specification-reaches-first-stable-version/

7. [OFFICIAL] Build accessibility at the source: semantic HTML first, progressive enhancement, and a working no-JS fallback. Use landmarks, H1->H2->H3 order, labels on every control, meaningful alt text, and keep main content available without CSS. Accessibility cannot be bolted on at the end. Sources: https://gds-way.digital.cabinet-office.gov.uk/manuals/accessibility.html ; https://design-system.service.gov.uk/accessibility/accessibility-strategy/

8. [OFFICIAL] [CONTESTED] Reuse an accessibility-certified component library and pin to the latest published WCAG version that has been stable >=1 year (GOV.UK Frontend v6.6.0, 2026-10-15). CONTESTED: accessible components do NOT make a service accessible — additional research, design, development, and testing are mandatory. Sources: https://design-system.service.gov.uk/accessibility/ ; https://www.gov.uk/guidance/guidance-and-tools-for-digital-accessibility

9. [PRACTITIONER] Treat design guidance as four tiers, not one checklist: principles (values), heuristics (research-based), patterns (repeatable solutions), charters (team agreements). Make principles memorable, brand-aligned, general-but-actionable. Source: https://www.nngroup.com/articles/design-guidance/

10. [PRACTITIONER] Design for neuroinclusion via simplicity, clarity, control, support, and co-creation: high contrast, no colour-only signalling, identifiable controls, useful and non-redundant alt text. Designing for neurodivergent users benefits all. Sources: https://www.nngroup.com/topic/accessibility/ ; https://www.nngroup.com/articles/accessibility-inclusivity-study-guide/

11. [PRACTITIONER] [CONTESTED] Keep usability testing with ~5 representative users: realistic tasks, observe behaviour, iterate test-fix-test, even in the AI era. CONTESTED/UNATTRIBUTED: the "75% average metric gains" figure has no verified primary source — do not cite it. Sources: https://www.nngroup.com/articles/usability-101-introduction-to-usability/ ; https://www.nngroup.com/articles/

12. [PRACTITIONER] Treat AI agents as users: support vision-based, DOM/accessibility-tree, and API-style interaction; better semantics and accessibility serve humans and agents alike. Source: https://www.nngroup.com/articles/ai-agents-as-users/

13. [PRACTITIONER] Scope generative-AI features narrowly and lead with user value, not "Powered by AI"; do not default to chat. Productive superpowers: content creation, summarization, basic data analysis, perspective-taking. Source: https://www.nngroup.com/articles/designing-ai-study-guide/

14. [PRACTITIONER] Use hybrid prompt+GUI patterns and specific, contextual prompt suggestions to lower articulation and memory load; generated output must still follow concise, scannable, inverted-pyramid, plain-language web writing. Source: https://www.nngroup.com/articles/designing-ai-study-guide/

15. [PRACTITIONER] Make site AI chatbots direct and scannable: state capabilities and limits, signal what they can see, offer prompt suggestions, enable handoff, and never rely on an ambiguous sparkles icon alone as the AI signal. Source: https://www.nngroup.com/articles/designing-ai-study-guide/

16. [PRACTITIONER] Guard user autonomy in agentic flows; UX must not collapse into "context for AI". Keep discovering needs, shaping builds, and evaluating pre/post-launch; handle personal data carefully; confirm before irreversible acts. Sources: https://www.nngroup.com/articles/ai-in-ux-survey-26/ ; https://www.nngroup.com/articles/ux-agentic-software-factories/

17. [OFFICIAL] [CONTESTED] Instrument Interaction to Next Paint (INP), not FID, as the responsiveness Core Web Vital; it observes all click/tap/keyboard latency over page life (longest interaction, outliers ignored), measures input-to-next-frame, and replaced FID in March 2024. Give performance budgets veto power over features. CONTESTED: pre-2024 guidance naming FID is obsolete. Sources: https://web.dev/articles/inp ; https://web.dev/articles/optimize-inp

18. [PRACTITIONER] [CONTESTED] Gate vendor trend reports before acting: Figma State of the Designer 2026 figures (89% faster, 80% collaboration, 91% better designs, 72% use genAI) are self-reported vendor survey data, not measured design-quality outcomes. CONTESTED: treat as directional only. Sources: https://www.figma.com/blog/state-of-the-designer-2026/ ; https://www.figma.com/reports/state-of-the-designer-2026/

19. [PRACTITIONER] [CONTESTED] Treat the Figma 2026 web-design trend list (3D, experimental nav, bold type, dark mode, motion, neumorphism, neo-brutalism, etc.) as an aesthetic menu, not usability evidence; gate every trend against WCAG 2.2 AA (low-contrast neo-brutalism and unmotivated motion create accessibility debt). CONTESTED: forecasts are not validated best practices; page carries no explicit publication date. Source: https://www.figma.com/resource-library/web-design-trends/

20. [PRACTITIONER] [CONTESTED] Use Adobe 2026 Creative Trends (multisensory visuals, surreal delight, local flavors, authenticity) for brand/aesthetic direction only, never as a usability or accessibility standard. CONTESTED: descriptive forecast from vendor data, not established findings; no explicit day/month date. Sources: https://business.adobe.com/resources/creative-trends-report.html ; https://business.adobe.com/assets/pdfs/resources/creative-trends-report/creative-trends-report-2026.pdf

21. [PRACTITIONER] [CONTESTED] Apply the practitioner design-system pattern: container queries (adapt to container, not just viewport), atomic decomposition (atoms->molecules->organisms->templates), and a three-layer token taxonomy (primitive->semantic->component), with keyboard and screen-reader testing built into components. CONTESTED: the "WCAG 2.1 AA baseline" often quoted in such articles is stale — use WCAG 2.2 AA (Rule 1). Sources: https://hiq.se/en/insight/frontend-trends-and-design-patterns-to-watch-in-2026/ ; https://uxpilot.ai/blogs/design-system-best-practices

## Contested claims at a glance
- WCAG 3.0 conformance — draft only; use 2.2 AA (Rule 3).
- DTCG 2025.10 — stable but explicitly not a W3C Standard (Rule 6).
- "75% average metric gains" from testing — unattributed (Rule 11).
- Figma/Adobe percentages and forecasts — self-reported/descriptive (Rules 18-20).
- FID as responsiveness Core Web Vital — obsolete, replaced by INP (Rule 17).
- "WCAG 2.1 AA baseline" in 2026 articles — stale (Rule 21).
- "Accessible components make a service accessible" — rejected; further testing mandatory (Rule 8).
