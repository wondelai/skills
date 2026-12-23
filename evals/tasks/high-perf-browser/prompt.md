---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Review this front-end code and tell me what is wrong and how to fix it. Give corrected code. Context: nginx in front of the app with default settings, HTTP/1.1 between browser and nginx, users often keep 6-8 tabs open.

1) button.addEventListener('click', () => { showSpinner(); requestAnimationFrame(() => { const r = heavyCalc(); render(r); hideSpinner(); }); }); // heavyCalc takes 250 ms, and INP is still poor

2) const es = new EventSource('/api/updates'); // works on my laptop; in production events arrive in bursts and sometimes the whole site hangs

3) @font-face { font-family: Brand; src: url(brand.woff2); font-display: swap; size-adjust: 104%; ascent-override: 92%; } /* still a layout shift when the font loads */

Also: which number should I look at to decide if our INP passes?
