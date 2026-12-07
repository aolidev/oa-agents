---
name: interactive-figures
description: House style and build checklist for interactive figures (one HTML page that teaches several concepts) - one 16:9 slide, overview and zoom, pulsing points with short tips, elbow leaders, read-more links, keys, phone layout, byte budget, preview round and a test harness. Use before briefing, building or reviewing an interactive figure.
---

# Interactive figures

The project design reference wins on conflict: its tokens, its page contract, its size caps, its lint and its upload. Visible text follows Skill `my-voice`. Drawing rules (tokens, strokes, accent on one thing) follow Skill `svg-figures`.

## 1. Ask before the brief

1. Which live component is the reference? Load it before the first draft.
2. The current design file: ask for the newest link. A file in the repo can be older.
3. Where does the text live: tips on the figure (default) or a text column?
4. Controls or clickable points? Default: points on the figure. Sliders, radios and toggles were all dropped in favour of points.
5. Tone: define, then ask (default), or numbers and prices?

## 2. Frame

- One 16:9 slide (`aspect-ratio: 16 / 9; overflow: hidden`). Title, figure, tips and navigation sit inside it. No page scroll and no frame scroll at desktop widths.
- Left rail 20 percent, stage 80 percent, figure in the middle of the stage. The overview alone uses the whole stage.
- Rail, top to bottom: a small copy of the overview (parts clickable, the open part in dark accent), the step list (Overview, then "1 Cache", "2 Database"; the open part lists its concepts as sub-steps; the current step in accent with `aria-current`), then back (ghost) and next (accent; "start" on the overview).
- A "pause motion" control sits top right. The title keeps clear space for it.
- Title on top of the stage: "Part · concept title", with a muted "concept n of m" below.

## 3. Overview and zoom

- The overview is one literal picture of the system (the real path a request takes, such as user, cache, database, object store, archive, backups) in iso 3D with real shapes, not cubes.
- Next to each part sits a tiny unlabelled copy of its zoom drawing. Opening a part grows that same drawing into the stage.
- When a part opens, the overview shrinks into the rail, greyscale at half opacity, still. The open part is redrawn in a dark accent fill: no outline, no frame, no card.
- Camera: a viewBox tween, one animation-frame ticker, 300 ms, `cubic-bezier(.2, .7, .2, 1)`. No camera move inside a part. One moving thing at a time.

## 4. Views and points

- One concept a view. Every concept the guide names has a view or a point; map them before the build.
- 1 to 4 points a view. A point: accent dot, halo ring, mono label, and a transparent hit area of 44 px at least.
- A change point changes the drawing and at least one label (the "after" state, such as a second database for "replicate"). An info point opens only a tip.
- One point open at a time. A second click closes it and restores the "before" state. Leaving the view resets it.
- Closed points pulse with the design system's pin wave. An open point holds a steady ring.

## 5. Tips

- 3 or 4 lines, 40 characters a line at most, no "$", no brackets:
  1. the term, bold;
  2. what it is;
  3. what it does to the bill, or "Pro: x. Con: y.";
  4. a self-check question in accent that ends with "?".
- Then a "Read more" link to the step that solves it. The figure is then the chapter overview: no separate overview slide.
- Example: "IOPS / Reads and writes the disk does a second / You pay for IOPS above the standard. / Does your app need this speed?"
- Define, then ask. No prices in tips. Drawing labels may show a simple value that changes ("3,000 a second"). Name products once, inline ("buckets in AWS and GCP, Blob in Azure"), never as a cloud table.

## 6. Layout engine

- Measure the union box of the "before" state, every "after" state and every point label, so a change never runs into the tip.
- Text keeps a fixed size (labels 13 px mono, tips 14 px sans, title 1.375 rem); only the drawing scales, up to 1.2 (1.6 on a phone). Fit 3 times with a 5 percent text margin.
- Tip to the right of the figure, or below it when the figure is wide and low. Keep it inside the viewBox.
- Leader: an elbow line. It starts past the point's own label, runs out past the figure's edge, then turns into the tip. It never crosses the drawing.

## 7. Keys, focus and access

- Points and hotspots: `role="button"`, `tabindex="0"`, `aria-label`, `aria-pressed`. Enter and Space open (Space calls `preventDefault`). The svg is `role="group"`.
- Opening a part moves focus to the title (`tabindex="-1"`). Left and right arrows step (also from a focused point, never inside an input). Escape closes the tip first, then goes back to the overview and to the hotspot it left.
- One polite live region carries the tip text.
- Pause has `aria-pressed`, stops every loop and makes tweens instant. Under reduced motion: no keyframes, static end states, static cues (an arrow in place of moving cars); the pause control hides. Keyframes sit only inside `prefers-reduced-motion: no-preference`.

## 8. Phone (under 44 rem)

The rail becomes a top bar: back, "n of m", next, and a "steps" toggle (`aria-expanded`). The small overview sits above, the figure fills the width, the tip is plain text below with no leader, and its link is 44 px high. The phone may scroll.

## 9. Byte budget

- Build the DOM from data tables in the script; the HTML is a holder of about 1 KB.
- Short class names; small `createElementNS` helpers (box, cylinder, lines).
- Keep the source readable and upload a minified copy. Check each part against the project caps before the upload.

## 10. Preview and versions

1. 3 options on one sheet (one PNG) first, unfiltered, recommendation last.
2. A short brief per revision. The newest brief wins over the older ones.
3. Build, run the harness, render a montage (light, dark, phone).
4. Fix every issue the harness or the montage finds before you show it. Never ask about a problem you can fix.
5. Show the operator. Upload only after the yes; "go" means fix the reported points, then upload.
6. Keep each build as `r<N>` until one is accepted. Remove the dropped versions and unused files at the end (Skill `article-structure`, cleanup).

## 11. Harness checklist

Run in a headless browser, light and dark, at 1100, 704 and 375 px wide:

- [ ] No console error; `mount` returns a cleanup that removes every listener, timer, observer and animation frame.
- [ ] 16:9 frame, no scroll and no spill at desktop widths.
- [ ] Each rail item opens its step; the overview shapes match the last approved revision.
- [ ] 1 to 4 points a view; each point opens exactly one tip; the tip lines follow section 5.
- [ ] Tip inside the viewBox, clear of the drawing, points, title, rail and pause.
- [ ] Leader sampled every 2 units: no hit on the drawing.
- [ ] A change point changes the drawing and a label; closing restores both.
- [ ] Rendered text 13 and 14 px (plus or minus 0.6); hit areas 44 px at least.
- [ ] Enter, Space, arrows and Escape work; focus moves as in section 7; the live region updates.
- [ ] Each "Read more" link has a real target, a visible focus ring, and scrolls.
- [ ] Motion: closed points pulse, the open point is steady, pause stops all; reduced motion has no animation.
- [ ] The project lint passes and every part is under its size cap.
