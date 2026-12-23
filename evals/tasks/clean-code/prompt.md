---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Review this Python function for readability and score it out of 10. Say how you got the score, then show a rewrite that keeps the behavior the same.

def proc(d, f=True):
    # process
    r = []
    for x in d:
        if x['st'] == 2 and x['amt'] > 500:
            t = x['amt'] * 1.23
            if f:
                t = t * 0.95
            r.append((x['id'], t))
    return r if r else None
