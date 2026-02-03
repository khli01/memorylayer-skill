# MemoryLayer - ClawdBot Skill

🧠 Semantic memory for AI agents. 95% token savings with vector search.

## Quick Start

### 1. Install

```bash
clawdbot skill install memorylayer
```

### 2. Sign Up

Visit [memorylayer.clawbot.hk](https://memorylayer.clawbot.hk) and sign up with Google.

**FREE tier includes:**
- 10,000 operations/month
- 1GB storage
- Community support

### 3. Configure

```bash
# Option 1: Email/Password
export MEMORYLAYER_EMAIL=your@email.com
export MEMORYLAYER_PASSWORD=your_password

# Option 2: API Key (recommended)
export MEMORYLAYER_API_KEY=ml_your_api_key_here
```

## Usage

### JavaScript

```javascript
const memory = require('memorylayer');

// Store a memory
await memory.remember(
  'User prefers dark mode UI',
  { type: 'semantic', importance: 0.8 }
);

// Search memories
const results = await memory.search('UI preferences');
console.log(results[0].content);

// Get formatted context for prompt injection
const context = await memory.get_context('user preferences', 5);
console.log(context);
```

### Python

```python
from memorylayer_skill import memory

# Store
memory.remember(
    "Boss prefers direct reporting",
    memory_type="semantic",
    importance=0.9
)

# Search
results = memory.search("preferences")
for r in results:
    print(f"{r['relevance_score']:.2f}: {r['memory']['content']}")
```

## Why MemoryLayer?

### Token Savings

**Before:** Inject entire memory files (10,500 tokens)  
**After:** Inject only relevant memories (500 tokens)  
**Result:** 95% reduction = $900/month savings

### Speed

- **Sub-200ms** memory retrieval
- **Vector search** finds relevant context by meaning
- **Multi-tenant** isolated memory per agent

## Examples

Check out the `examples/` folder:
- `basic-usage.js` - Simple remember + search
- `agent-integration.js` - How to use in agent workflows
- `token-savings-demo.js` - Before/after comparison

## Documentation

**Full docs:** See [SKILL.md](./SKILL.md) for complete API reference, advanced usage, and pricing.

**Links:**
- [Homepage](https://memorylayer.clawbot.hk)
- [Dashboard](https://dashboard.memorylayer.clawbot.hk)
- [API Docs](https://memorylayer.clawbot.hk/docs)

## Support

- **Community:** Discord (link in docs)
- **Issues:** GitHub (link in docs)
- **Email:** support@quantech.co

---

Built by [QuantechCo](https://quantech.co) 🚀
