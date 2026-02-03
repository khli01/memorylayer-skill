# MemoryLayer Skill - Quick Reference Card

## Installation

```bash
clawdbot skill install memorylayer
```

---

## Setup (Choose One)

### Option 1: Email/Password
```bash
export MEMORYLAYER_EMAIL=your@email.com
export MEMORYLAYER_PASSWORD=your_password
```

### Option 2: API Key (Recommended)
```bash
export MEMORYLAYER_API_KEY=ml_your_api_key_here
```

---

## JavaScript API

```javascript
const memory = require('memorylayer');

// Store a memory
await memory.remember('User prefers dark mode', {
  type: 'semantic',
  importance: 0.8
});

// Search memories
const results = await memory.search('UI preferences', 10);

// Get formatted context for prompts
const context = await memory.get_context('user settings', 5);

// Get usage stats
const stats = await memory.stats();
```

---

## Python API

```python
from memorylayer_skill import memory

# Store a memory
memory.remember(
    'User prefers dark mode',
    memory_type='semantic',
    importance=0.8
)

# Search memories
results = memory.search('UI preferences', limit=10)

# Get formatted context
context = memory.get_context('user settings', limit=5)

# Get usage stats
stats = memory.stats()
```

---

## Memory Types

| Type | Usage | Example |
|------|-------|---------|
| **episodic** | Events & experiences | "Deployed app on 2026-02-03" |
| **semantic** | Facts & knowledge | "User prefers dark mode" |
| **procedural** | How-to & processes | "To restart: ssh && systemctl restart" |

---

## Token Savings

| Approach | Tokens | Cost/prompt | Monthly (1K prompts) |
|----------|--------|-------------|----------------------|
| **Before** (full MEMORY.md) | 10,500 | $0.0315 | $945 |
| **After** (MemoryLayer) | 500 | $0.0015 | $45 |
| **Savings** | **95%** | **$0.03** | **$900** |

---

## Common Patterns

### Agent Context Injection
```javascript
// Get relevant context
const context = await memory.get_context(userMessage, 5);

// Build prompt
const prompt = `${context}\n\nUser: ${userMessage}`;

// Send to LLM
const response = await llm.chat(prompt);
```

### Learning from Conversations
```javascript
// After user interaction
await memory.remember(
  `User requested feature: ${feature}`,
  { type: 'episodic', importance: 0.7 }
);
```

### Metadata Tagging
```javascript
await memory.remember('User likes blue', {
  type: 'semantic',
  metadata: {
    category: 'preferences',
    source: 'profile'
  }
});
```

---

## Examples

```bash
# Basic usage
node examples/basic-usage.js

# Agent integration
node examples/agent-integration.js

# Token savings demo
node examples/token-savings-demo.js

# Python
python python/memorylayer_skill.py
```

---

## Links

- 🏠 **Homepage:** https://memorylayer.clawbot.hk
- 📊 **Dashboard:** https://dashboard.memorylayer.clawbot.hk
- 📖 **Full Docs:** See `SKILL.md`
- 💬 **Support:** Discord (link in docs)

---

## Pricing

**FREE** - 10,000 ops/month, 1GB storage  
**Pro** - $99/mo for 1M ops, 10GB  
**Enterprise** - Custom pricing

---

**Tip:** Use `memory.get_context()` for prompt injection — it formats results perfectly for LLMs!
