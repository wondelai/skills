---
plugins: ["../../../plugins/wondelai-skills"]
tags: [task]
runs: 1
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

Review the design of this Python interface and propose a better one. Show the new signatures.

class Cache:
    def open_connection(self, host, port, timeout, retries)
    def serialize(self, obj, fmt)
    def write_bytes(self, key, data, ttl)
    def read_bytes(self, key)   # raises KeyMissing
    def deserialize(self, data, fmt)
    def delete(self, key)       # raises KeyMissing
    def close_connection(self)

Every caller connects, serializes to JSON, writes, and closes.
