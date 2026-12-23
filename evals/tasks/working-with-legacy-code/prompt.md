---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

I must add a 5% loyalty discount to this untested Java method. Tell me the exact order of steps and show the first test.

public BigDecimal invoiceTotal(int customerId) {
  Customer c = Db.getInstance().find(customerId);
  BigDecimal t = BigDecimal.ZERO;
  for (Line l : c.lines()) t = t.add(l.price());
  if (new Date().getDay() == 1) t = t.multiply(new BigDecimal("0.9"));
  Mailer.send(c.email(), t);
  return t;
}
