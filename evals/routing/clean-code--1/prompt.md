---
plugins: ["../../../plugins/wondelai-skills"]
tags: [routing, should-fire]
runs: 1
max_turns: 1
allowed_tools: [Skill]
---

can you make this readable, names and all: function proc(d,f){let r=[];for(let i=0;i<d.length;i++){if(d[i].s==1&&!f){r.push(d[i].a*1.23)}}return r} // d = invoices, s 1 = unpaid, f = tax exempt
