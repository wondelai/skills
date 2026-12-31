---
name: top-design
description: 'Load before you design, fix or review a showpiece website or portfolio, add or speed up scroll animation or 3D, or judge if a striking site works, even with all the facts given. Use for "make it look like an Awwwards site" or "it needs a wow factor". Everyday product UI: refactoring-ui.'
license: MIT
metadata:
  author: wondelai
  version: "1.8.1"
---

# Top-Design: Award-Winning Digital Experiences

Create websites and applications at the level of world-class digital agencies. This skill embodies the craft of studios that consistently win FWA, Awwwards, CSS Design Awards, and Webby Awards.

## Core Principle

**Every pixel is intentional -- nothing default, nothing accidental.** The agencies you are emulating -- Locomotive, Studio Freight, AREA 17, Active Theory, Hello Monday -- share a common DNA: typography IS the design, motion creates emotion, white space is a weapon, and performance is non-negotiable (60fps or nothing).

**The foundation:** Every decision must answer: "Does this serve the visitor and the one idea of the site, or is it just filling space?"

## Working a Case

Most requests come with a history: figures, deadlines, people, a site that already exists. Work in this order. The steps and checks are for finding the answer, not a list of things to print.

1. **Set the length first.** If the user gives a limit, plan the whole reply at 85% of it, tables, lists and drafts included. Do the same for any message inside it that has its own limit. Then turn the plan into lines, because lines can be counted while writing: a sentence or bullet is about 15 words, a table row about 12. A 600-word limit means 510 words, or about 34 lines. Share them out between the parts asked for, and stop when a part has used its share.
2. **Ration the extras.** Under a word limit, add at most four single lines nobody asked for, and only ones that change what the user does next: a test with its pass mark, what to cut if time runs short, a question that could overturn the plan. Put each inside the part it belongs to. Decide what to leave out before writing.
3. **List the material.** Note every figure, date, name, wish and odd remark, and use each one or drop it on purpose. Where two figures or rules disagree, say which one counts and why: the later agreement, or the value measured on the visitor's own device. A designed value is not a measurement, and one device's timing does not stand for another's.
4. **Test the user's explanation against their own data** before building on it. If it fails, say so early, with the figure. Say "probably" where the data only shows two things together. When you turn down a wish, give every hard reason the material holds, in one sentence.
5. **Rank problems by what fixing them would bring.** An early step often loses the most people only because everyone passes through it. Compare each step's rate with a better group or an earlier version, then work out what repairing that step alone would add. Name the worst step on that basis and give the runner-up one sentence. Carry the gain through to the last step, to show which later step still holds it back. The better group may be losing people too, so matching it is a first target.
6. **Walk the page as the least patient visitor:** ordinary phone, slow connection, first visit. Say plainly where the page depends on something that device cannot do, such as hover on a touch screen. Add every wait on that path (load, intro, transitions) into one figure and give it before and after. The main action (book, buy, sign up) must be reachable from the first screen. If it was buried, say that you moved it and why.
7. **Protect the one thing people will remember.** Remove what stands in its way before adding anything. Keep the page quieter before it, so its effect is not spent early. Put the most human detail in the material on the page at that moment, not only in your explanation. Decide what people get if they scroll past it, if it fails to load or if they have motion off.
8. **Fit headlines per screen.** Work out the limit by width and by height, and give the true maximum rounded down to a whole pixel. Before accepting a small size on phones, try shorter words and another line break there. Read the words aloud: they must sound natural in every language of the site and mean what the idea says.
9. **Keep the budget whole.** An optional extra that breaks an agreed limit still breaks it: leave it out and say what takes its place. Do not cut what already fits, and do not guess the size of one file from an average. Add up every combination again, row by row, and keep room for markup, styles and text nobody listed. Say what happens to the loading order if a visitor starts an optional download early.
10. **Plan the build so it can slip.** Essentials first, real devices early, more than a single closing day for testing and fixes, text and translation checks before the last days, then a cut order. If motion-off or keyboard support has to wait, name the stopgap.
11. **When you write code,** use one simple mechanism per problem, so that one person can check it. Give everything that starts a matching stop. Do heavy setup at first load, never during a transition. Decode media before showing it. Load only light files ahead of a click, never large media, and cancel what is no longer needed. Give every load a time limit and a failure path, including no WebGL. After a page swap, update the title, move focus to the new content, honour section links and `prefers-reduced-motion`. Then trace first load, two fast clicks and Back in mid-transition by hand.

Before sending, check:
- Times worked out from file sizes cover the download only. End a timeline on one figure, call it an estimate, name the test that will confirm it, and promise clients an aim, not a result. If the slowest ordinary case misses the target, say so.
- Tables, prose and drafts give the same figure for the same thing, in the "before" column too.
- A test covers the hardest ordinary case (first visit, nothing loaded ahead) and has a pass mark that warns before the limit is reached. If it fails or the number does not move, the next step is to find out why, then change the design.
- A message to a client or colleague names what they lose as well as what they gain, including any change to a detail they defended. It credits their idea, gives them a real part in what comes next, and claims nothing that is unconfirmed. If the loss is large, advise a talk first and word the message to match: it either asks for that talk or follows it.
- Facts the user has not supplied (prices, image rights, sign-off, device support) are asked for, not assumed.
- The reply is still inside the line count from step 1. If in doubt, cut extras, repeated points and praise, never a figure or a decision that was asked for.

## Scoring

**Goal: 10/10.** Rate any digital experience 0-10 using the rubric below -- a 10/10 would be featured on Awwwards. The [Quick Diagnostic](#quick-diagnostic) count sets the band; the weighted category total below picks the number inside that band. When the user asked for a score, a rating or an audit, state that one score and the specific improvements needed to reach 10/10, in plain words. For any other request, use the score to check your own work.

### Scoring Rubric

| Score | Level | Description |
|-------|-------|-------------|
| **0-2** | Amateur | Default fonts, no hierarchy, generic layout, template feel |
| **3-4** | Basic | Decent typography, some hierarchy, but forgettable |
| **5-6** | Competent | Good fundamentals, clean execution, but lacks soul |
| **7-8** | Professional | Strong typography, intentional motion, clear POV |
| **9** | Exceptional | Signature moments, memorable details, near-flawless craft |
| **10** | World-class | Would win Awwwards SOTD, defines new standards |

### Category Scoring (Each 0-10)

**TYPOGRAPHY (Weight: 25%)**
| Score | Criteria |
|-------|----------|
| 0-3 | System fonts, uniform scale, default tracking |
| 4-6 | Premium fonts, some scale contrast, basic hierarchy |
| 7-8 | Dramatic scale contrast (10:1+), perfect tracking, optical alignment |
| 9-10 | Typography IS the design -- gasping moments, custom/variable fonts, type as architecture |

**VISUAL COMPOSITION (Weight: 25%)**
| Score | Criteria |
|-------|----------|
| 0-3 | Centered everything, equal spacing, rigid grid, no tension |
| 4-6 | Some asymmetry, decent spacing rhythm, basic depth |
| 7-8 | Intentional grid breaks, layered elements, strong negative space |
| 9-10 | Magnetic compositions, unexpected scale shifts, elements that breathe and surprise |

**MOTION & INTERACTION (Weight: 20%)**
| Score | Criteria |
|-------|----------|
| 0-3 | No animation or default/linear motion |
| 4-6 | Basic transitions, some scroll effects |
| 7-8 | Custom easing, orchestrated reveals, purposeful parallax |
| 9-10 | Motion that tells stories, perfectly timed choreography, scroll feels invented |

**COLOR & ATMOSPHERE (Weight: 15%)**
| Score | Criteria |
|-------|----------|
| 0-3 | Random colors, pure black/white, no mood |
| 4-6 | Cohesive palette, some atmosphere |
| 7-8 | Colors feel owned, contextual shifts, intentional contrast |
| 9-10 | Colors feel invented for this project, atmosphere you can feel |

**DETAILS & CRAFT (Weight: 15%)**
| Score | Criteria |
|-------|----------|
| 0-3 | Default cursors, no hover states, generic everything |
| 4-6 | Basic hover states, some custom elements |
| 7-8 | Magnetic buttons, branded selection colors, custom cursor (if user-approved) |
| 9-10 | Every micro-detail considered -- focus states, loading, empty states, scroll indicators |

## The Seven Pillars of 10/10 Design

### 1. Typography as Architecture

**Core concept:** Typography is not decoration layered onto a design -- it IS the design. Your typeface, scale, and tracking dictate color mood, animation style, spacing rhythm, and overall personality.

**Why it works:** Dramatic scale contrast creates hierarchy that communicates even when blurred or seen from across the room. The tension between monumental display type and intimate body text is what makes people stop scrolling.

**Key insights:**
- Massive scale contrast is non-negotiable -- minimum 10:1 between display and body (e.g., 180px / 16px); viewport-filling type at the extreme
- Negative tracking on large type (-0.02em to -0.05em) tightens display into cohesive units; body needs generous line-height (1.5-1.7)
- Font selection defines tier -- premium foundries (Pangram Pangram, Dinamo, Grilli Type, Klim, Commercial Type) or quality Google alternatives (Space Grotesk, Instrument Serif, Fraunces); never Inter, Roboto, Arial, or system-ui for hero experiences
- Variable fonts let weight animate on hover, but heavier weights are wider: use a grade (GRAD) axis or reserve the bold width so the line does not jump
- Optical alignment beats mathematical alignment -- adjust visually, not just numerically
- Control every line break on headlines -- beautiful breaks require manual intervention at key breakpoints

**Applications:** viewport-filling display dropping hard to body (Locomotive hero); variable font with hover weight-animation (Studio Freight); serif/sans pairing at extreme scale contrast (AREA 17 editorial). Display = one statement, 3-7 words; body = 16-18px minimum, 45-75 character measure.

See [references/typography.md](references/typography.md) when choosing typefaces or building the type scale -- named font pairings by style, full fluid `clamp()` and step-based scales, tracking/leading ladders, and font-subsetting/FOUT mechanics.

### 2. Layout & Composition

**Core concept:** Master the grid so you can break it with intention -- every violation should feel deliberate, not accidental. The rhythm of density and breathing room creates a reading experience that holds attention.

**Why it works:** White space is active design material that creates tension and controls pacing. Asymmetry generates visual energy that centered compositions cannot; elements that overlap or bleed with intention feel alive and confident.

**Key insights:**
- White space as a weapon -- amateurs fill every gap; 10/10 designers use emptiness to create tension that controls the eye
- Asymmetric balance creates interest -- offset elements from center, let images bleed beyond containers
- Unexpected scale shifts create rhythm -- alternate massive/intimate, dense/sparse for narrative pacing
- The grid paradox -- a strong underlying grid is what makes breaks meaningful; without it, breaks are chaos

**Applications:** offset title with bleeding imagery (`margin-left: 8.33%; margin-right: -5vw`); varied card sizes for intentional asymmetry (Locomotive showcases); overlapping elements for depth (Active Theory). Alternate full-width immersion with contained reading sections.

**Ethical boundary:** Layout experimentation must never compromise navigation clarity -- users must always know where they are and how to move forward.

See [references/layout-systems.md](references/layout-systems.md) when laying out sections or going responsive -- grid frameworks, breakpoint systems, and asymmetric/bleeding-element patterns.

### 3. Motion & Animation

**Core concept:** Every animation must answer "Why does this move?" The three laws of elite motion: purpose over decoration, custom curves over browser defaults, orchestration over isolation.

**Why it works:** Choreographed motion guides attention, communicates hierarchy, and creates emotional resonance. Custom easing curves give movement a physical quality default browser easing cannot achieve.

**Key insights:**
- Custom easing on all time-based motion -- replace `ease`, `ease-in`, `ease-out`, `linear` with `cubic-bezier(0.16, 1, 0.3, 1)` (expo out), `cubic-bezier(0.25, 1, 0.5, 1)` (quart out), `cubic-bezier(0.87, 0, 0.13, 1)` (expo in-out); keep linear only where something else sets the pace: scroll-scrubbed, progress, and endless motion
- Page load follows a strict choreography -- structure (0-200ms), hero title words staggered (200-600ms), subtitle (400-800ms), navigation cascade (600-900ms), supporting elements (800-1200ms); reference holds the canonical per-element stagger values
- Animate in relationship, not isolation -- elements that move together feel cohesive and intentional
- 60fps is non-negotiable -- if an animation drops frames, simplify or remove it

**Applications:** choreographed staggered page-load reveal (Studio Freight); clip-path/mask image reveals on scroll-enter (AREA 17); hover weight-shifts and magnetic buttons (Dogstudio). Text lines slide up individually with stagger -- never fade in as a block; pages morph rather than cut.

**Ethical boundary:** Motion must never block interaction or cause motion sickness -- respect `prefers-reduced-motion`, keep all content accessible without animation, and justify anything longer than 1.2s.

See [references/animation-patterns.md](references/animation-patterns.md) when implementing motion -- copy-pasteable scroll reveals, staggered load choreography, page transitions, and magnetic/hover micro-interactions with code.

### 4. Color & Contrast

**Core concept:** Color should feel invented for each project -- never pulled from a generic palette generator. Three approaches: monochromatic tension (95% one color, 5% accent), bold signature (own a combination), contextual shifting (palette responds to content).

**Why it works:** Color creates atmosphere before a single word is read. Pure black/white feel digital and lifeless; warm variants feel physical and considered. A restrained accent draws the eye exactly where intended.

**Key insights:**
- Never use pure black or pure white -- #0a0a0a and #fafaf9 have a physical quality that #000/#fff lack
- Build a functional hierarchy -- text-primary, text-secondary (60% opacity), text-tertiary (40%), surface, border (10%) for consistent depth
- One strong accent used sparingly, taken from the brand or subject, beats a complex multi-color palette
- Contextual color shifts between sections create visual chapters
- Design the system for both light and dark contexts, not individual instances

**Applications:** monochromatic with signature accent (Locomotive: cream + black + orange spark); contextual shifting per case study (AREA 17); dark mode with one vibrant accent (Stripe: navy + purple). Drive everything from CSS custom properties (`--color-dark/-light/-accent` plus functional `--color-text-primary/-surface`); the accent appears only on CTAs, links, and single-detail moments.

See [references/case-studies.md](references/case-studies.md) when you need a worked example of any pillar -- agency-by-agency breakdowns of color systems in each studio's style (approximations, not sampled values), type treatments, and micro-interactions to reverse-engineer.

### 5. Scroll-Based Design

**Core concept:** Scroll is the web's primary interaction and should feel designed, not default. Treat scroll as a narrative device -- controlling pacing, creating reveals, building tension, delivering signature moments.

**Why it works:** Default scroll is mechanical and treats all content as equally important. When scroll position drives reveals and transitions, moving through content becomes participatory rather than passive.

**Key insights:**
- Smooth scroll is the foundation -- implement Lenis or Locomotive Scroll for a weighted, physical feel on showpiece pages; keep native touch, keyboard, and anchor scrolling working
- Parallax must be purposeful -- sparing, and only on decorative elements; never on text or critical content
- Pinned sections create storytelling beats -- lock a section while content transforms within it
- Horizontal scroll galleries need clear visual affordance
- Reveals should be progressive -- elements enter as they become visible, creating discovery
- Scroll velocity can modulate animation speed for a responsive feel

**Applications:** pinned hero with scroll-driven transformation (Apple deep-dives); horizontal scroll gallery with affordance (Studio Freight); scroll-driven animation sequences (Active Theory). Use IntersectionObserver for lightweight class toggling; reserve GSAP ScrollTrigger for complex multi-step sequences.

**Ethical boundary:** Scroll hijacking is hostile UX -- users must always be able to scroll at their own pace and reach all content.

See [references/technical-stack.md](references/technical-stack.md) to wire up smooth scroll (Lenis/Locomotive setup, library tradeoffs) and [references/animation-patterns.md](references/animation-patterns.md) for pinning, horizontal galleries, and scroll-velocity sequences.

### 6. Performance & Loading

**Core concept:** Performance is a design constraint from day one, not an optimization step. A beautiful animation that drops frames or a stunning font that causes layout shift fails the craft test.

**Why it works:** Users perceive performance as quality -- instant load and fluid scroll feel premium regardless of visual complexity, while a stunning site that stutters feels broken.

**Key insights:**
- Subset and preload fonts -- only needed glyphs, `font-display: swap` or `optional`, preload critical files
- Optimize images -- WebP/AVIF with fallbacks, responsive `srcset`, lazy-load below the fold
- GPU-accelerate animations -- only animate `transform` and `opacity`; never `width`, `height`, `top`, `left`, or `margin`
- CLS near zero -- reserve space for images, fonts, and dynamic content (`aspect-ratio` on containers)
- LCP under 2.5s -- optimize the critical rendering path for the hero
- Loading states are designed elements -- custom skeletons and progress indicators, not afterthoughts

**Applications:** subset/preload/swap fonts (`<link rel="preload" as="font" crossorigin>`); AVIF/WebP with responsive `srcset` (`<picture>` fallbacks); GPU-only animation (`transform: translate3d()` + `opacity`). Audit with Lighthouse targeting 90+; code-split and defer non-critical JS.

**Ethical boundary:** Fast-but-inaccessible is not a valid tradeoff -- never strip accessibility features or semantic HTML for speed.

See [references/technical-stack.md](references/technical-stack.md) when choosing libraries or hitting a perf budget -- the recommended stack and concrete font/image/animation optimization techniques.

### 7. Micro-Interactions

**Core concept:** Craft lives in the 1% most designers skip: branded selection colors, magnetic buttons, designed focus states, considered loading states, crafted error pages, correct micro-typography.

**Custom cursors are opt-in.** Keep the native cursor until the user requests or confirms a custom one -- misapplied, they hurt usability and feel gimmicky.

**Why it works:** Micro-interactions signal that every pixel was considered. Individually subtle, collectively transformative -- users feel the care embedded in the experience.

**Key insights:**
- Custom cursor reflects brand personality, with variants on interactive elements (subject to the opt-in rule above)
- Branded `::selection` color that works on all backgrounds
- Every link and card has a considered hover state -- scale, overlay, or meaningful transform; whatever hover reveals must also be there for touch and keyboard
- Focus states are visible AND beautiful -- on-brand indicators that keyboard users can clearly see
- Loading, empty, 404, and error states are designed, helpful moments
- Micro-typography is correct -- smart quotes, en/em dashes, no orphans on headlines, `text-wrap: balance` on key text

**Ethical boundary:** Focus states must meet keyboard-visibility requirements even when styled on-brand, and error/empty/404 states must be genuinely helpful, not just decorative.

See [references/animation-patterns.md](references/animation-patterns.md) for copy-pasteable magnetic-button, cursor, and `::selection`/hover micro-interaction code.

## Design Process

Work in this order -- the sequence is the discipline:

1. **Concept before code.** Define four things first, for yourself. Give the user the resulting idea in plain words, not this list:
```
BRAND ESSENCE: What single word captures the soul?
VISUAL TENSION: What opposing forces create interest?
SIGNATURE MOMENT: What will people screenshot and share?
TECHNICAL AMBITION: What pushes the browser's limits?
```
2. **Design the signature moment first** -- not the header. Every 10/10 project has at least one moment people stop and share (a never-seen hero animation, typography bold enough to BE the visual, a scroll sequence that tells a story). Pin it down by asking: what will people screenshot, describe to a colleague, try to reverse-engineer, and what makes it unmistakably THIS project?
3. **Choose the display typeface next** -- it dictates the rest (Pillar 1).
4. **Prototype motion alongside visual design, not after** -- motion is not polish (Pillar 3).
5. **Ship with restraint** -- 3 things perfect beats 10 things mediocre. Cut ruthlessly.

## Implementation Notes

1. **Conceptualize desktop-first, build mobile-first** -- dream big, implement progressively
2. **Use project conventions** -- if Tailwind 4+ and/or shadcn/ui are available, extend their design tokens and components as the foundation for 10/10 craft rather than fighting them

## Common Mistakes

Each fix points to the pillar that defines the rule -- do not re-derive values here.

| Mistake | Why It Fails | Fix (see) |
|---------|-------------|-----|
| Inter, Roboto, Arial, or system-ui as primary typeface | Application fonts signal generic, not premium | Premium foundry or quality Google alternative (Pillar 1) |
| Uniform type scale (everything within 2x) | No hierarchy, no gasping moments | Hit the display-to-body ratio (Pillar 1) |
| `ease`, `ease-in`, `ease-out`, or `linear` easing | Mechanical, lifeless -- instantly signals amateur | Custom cubic-bezier; linear only for scrubbed or endless motion (Pillar 3) |
| Animating everything simultaneously | Visual noise, no hierarchy or narrative | Stagger and sequence by importance (Pillar 3) |
| Center-aligning everything | Safe but boring -- no tension or energy | Asymmetry, grid offsets, bleeding elements (Pillar 2) |
| Equal spacing everywhere | Monotony -- the eye has nowhere to rest | Vary density: dense sections, then breathing room (Pillar 2) |
| Pure #000000 / #ffffff | Lifeless and harsh | Warm variants (Pillar 4) |
| Default browser scroll on a showpiece page | Mechanical, treats all content equally | Smooth-scroll library, unless visitors use old or slow devices (Pillar 5) |
| Purple-to-blue gradient hero | The "AI gradient" -- generic trend-following | Signature color approach specific to the project (Pillar 4) |
| Cream background, serif headline with one italic word, orange or terracotta accent, 01/02/03 labels, monospace labels, pill buttons -- chosen by default | The current AI house style; as recognizable as the gradient | Use one of these only when the brand essence calls for it; otherwise derive palette and type from the subject (Pillars 1, 4) |
| No signature moment | Competent but forgettable | Design the screenshot-worthy moment FIRST (Process step 2) |
| Any emoji in professional interfaces | Signals casual/amateur craft | Custom iconography or typographic treatments |
| Parallax on text or critical content | Motion sickness, accessibility failures | Parallax only on decorative background elements (Pillar 5) |
| Animations blocking interaction | Hostile UX | Keep all animation non-blocking (Pillar 3) |
| Unmodified Font Awesome icons | Template-level design | Custom icons, or heavily customize to match brand |
| Default form styles | Breaks the illusion of craft instantly | Design every input, select, checkbox, and button (Pillar 7) |

## Quick Diagnostic

Score 1 point per row answered "yes", then map the count to the Scoring Rubric band: 11-12 -> 9-10, 8-10 -> 7-8, 5-7 -> 5-6, below 5 -> 0-4. The weighted category total then picks the number inside the band; if it falls outside, use the nearest number in the band.

| Question | If No | Fix (see) |
|----------|-------|--------|
| Does the hero typography make someone pause mid-scroll? | Display type not commanding | Pillar 1 -- scale, distinctive typeface, viewport-filling |
| Would someone screenshot any section? | No signature moment | Process step 2 -- make one section extraordinary |
| Does the design still read when you blur your eyes? | Hierarchy too flat | Bigger headlines, more white space, stronger accents |
| Does all time-based motion use custom easing (linear only when scrubbed or endless)? | Motion feels default | Pillar 3 -- custom cubic-bezier |
| Is there asymmetric tension in the composition? | Layout feels safe | Pillar 2 -- offset, bleed, vary density |
| Do the colors feel invented for THIS project? | Generic palette | Pillar 4 -- monochromatic tension, signature, or contextual |
| Is the page load choreographed? | Elements pop in at once | Pillar 3 -- staggered reveal sequence |
| Does scroll feel designed, and stay smooth on a slow device? | Default browser scroll, or a library that stutters | Pillar 5 -- smooth-scroll library on showpiece pages, native scroll for old devices |
| Are micro-details considered (selection, focus, cursor)? | Default browser behaviors remain | Pillar 7 -- branded selection, designed focus (cursors opt-in) |
| Is CLS near zero and LCP under 2.5s? | Performance undermines quality | Pillar 6 -- subset fonts, WebP/AVIF, transform/opacity only |
| Does every animation answer "why does this move?" | Decorative motion | Pillar 3 -- cut motion with no narrative or guidance |
| Are focus states both beautiful AND accessible? | One sacrificed for the other | Pillar 7 -- on-brand indicators meeting WCAG visibility |

## Further Reading

*Disclosure by the publisher, Wondel.ai: the Amazon links below are paid links. As an Amazon Associate I earn from qualifying purchases. When you give one to the user, say that it is a paid link.*

- [Designing with Type](https://www.amazon.com/Designing-Type-Essential-Typography/dp/0823014134?tag=wondelai00-20) by James Craig -- foundational text on typographic principles and hierarchy
- [Grid Systems in Graphic Design](https://www.amazon.com/Grid-Systems-Graphic-Design-Communication/dp/3721201450?tag=wondelai00-20) by Josef Muller-Brockmann -- the definitive work on grid-based composition
- [The Elements of Typographic Style](https://www.amazon.com/Elements-Typographic-Style-Version-4-0/dp/0881792128?tag=wondelai00-20) by Robert Bringhurst -- the typographer's bible on rhythm, proportion, and craft
- [Interaction of Color](https://www.amazon.com/Interaction-Color-50th-Anniversary-Edition/dp/0300179359?tag=wondelai00-20) by Josef Albers -- essential reading on color perception and contrast
- [Layout Essentials: 100 Design Principles for Using Grids](https://www.amazon.com/Layout-Essentials-Design-Principles-Using/dp/1592537073?tag=wondelai00-20) by Beth Tondreau -- practical grid-based layout principles
- [Awwwards Annual: The Best 365 Websites Around the World](https://www.awwwards.com/books/) -- yearly benchmark collection for 10/10 craft

## About the Author

This skill synthesizes techniques from the world's most awarded digital agencies: **Locomotive** (Montreal -- creators of Locomotive Scroll, masters of monochromatic tension and bold typography), **Studio Freight** (New York -- magnetic interactions and signature palettes), **AREA 17** (New York/Paris -- contextual design systems and editorial layouts), **Active Theory** (Los Angeles -- WebGL and immersive 3D storytelling), and **Hello Monday** (Copenhagen/New York -- playful interactions for Spotify, Adidas, Google). Additional inspiration from Dogstudio, Tonik, Instrument, Resn, and the broader Awwwards, FWA, CSS Design Awards, and Webby winner community.
