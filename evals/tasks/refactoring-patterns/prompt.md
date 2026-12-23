---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

All tests are green. Plan the refactoring of this JavaScript in the order you would do it, then show the final code.

function price(order) {
  let p = order.qty * order.unit;
  if (order.type === 'retail') { if (order.qty > 100) p = p * 0.95; p += 10; }
  else if (order.type === 'wholesale') { p = p * 0.8; if (p > 1000) p = p - 50; }
  else if (order.type === 'internal') { p = order.qty * order.cost; }
  return Math.round(p * 100) / 100;
}
