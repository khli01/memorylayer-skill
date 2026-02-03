# Publishing MemoryLayer Skill to ClawdHub

## Pre-publishing Checklist

- [x] All files created and in place
- [x] Dependencies installed (`npm install` successful)
- [x] Examples are executable (`chmod +x`)
- [x] SKILL.md has proper metadata header
- [x] README.md has quick start guide
- [x] Python wrapper implemented
- [ ] Local testing completed (requires credentials)
- [ ] ClawdHub CLI available

## File Structure

```
memorylayer/
├── SKILL.md              (full documentation)
├── index.js              (JavaScript wrapper)
├── package.json          (dependencies)
├── README.md             (quick start)
├── PUBLISH.md            (this file)
├── examples/
│   ├── basic-usage.js
│   ├── agent-integration.js
│   └── token-savings-demo.js
└── python/
    ├── memorylayer_skill.py
    └── requirements.txt
```

## Testing Locally

### 1. Set up test credentials

```bash
# Option 1: Email/Password
export MEMORYLAYER_EMAIL=test@example.com
export MEMORYLAYER_PASSWORD=test_password

# Option 2: API Key (recommended)
export MEMORYLAYER_API_KEY=ml_test_key_here
```

### 2. Test JavaScript wrapper

```bash
cd /home/clawd/clawd/skills/memorylayer

# Test basic usage
node examples/basic-usage.js

# Test agent integration
node examples/agent-integration.js

# Test token savings demo
node examples/token-savings-demo.js
```

### 3. Test Python wrapper

```bash
cd /home/clawd/clawd/skills/memorylayer/python

# Install dependencies
pip install -r requirements.txt

# Run test
python memorylayer_skill.py
```

## Publishing to ClawdHub

### Option 1: Using ClawdHub CLI (Preferred)

```bash
cd /home/clawd/clawd/skills/memorylayer

# Verify ClawdHub CLI is installed
clawdhub --version

# Login to ClawdHub
clawdhub login

# Publish the skill
clawdhub publish

# Expected output:
# 📦 Publishing memorylayer skill...
# ✅ Skill published successfully
# 🔗 https://clawdhub.io/skills/memorylayer
```

### Option 2: Manual Publishing

If ClawdHub CLI is not available:

1. **Create archive:**
   ```bash
   cd /home/clawd/clawd/skills
   tar -czf memorylayer-1.0.0.tar.gz memorylayer/
   ```

2. **Upload to ClawdHub:**
   - Visit: https://clawdhub.io/publish
   - Login with your account
   - Upload `memorylayer-1.0.0.tar.gz`
   - Fill in metadata (should auto-populate from SKILL.md)
   - Click "Publish"

3. **Verify listing:**
   - Visit: https://clawdhub.io/skills/memorylayer
   - Check documentation renders correctly
   - Test installation command

## Post-Publishing

### Verify installation works

On a different machine or clean environment:

```bash
clawdbot skill install memorylayer
```

Expected flow:
1. Downloads skill
2. Installs dependencies (`npm install`)
3. Prompts for credentials (or reads from env vars)
4. Tests connection
5. Shows success message with quick start

### Update documentation

1. Add ClawdHub badge to README.md
2. Update homepage with "Install" button
3. Announce in Discord/community

### Monitor usage

```bash
clawdhub stats memorylayer
```

Shows:
- Total installs
- Active users
- Issues reported
- Star ratings

## Versioning

When releasing updates:

1. **Update version in package.json:**
   ```json
   {
     "version": "1.1.0"
   }
   ```

2. **Document changes in CHANGELOG.md:**
   ```markdown
   ## [1.1.0] - 2026-02-04
   ### Added
   - New feature X
   - Support for Y
   
   ### Fixed
   - Bug in Z
   ```

3. **Publish update:**
   ```bash
   clawdhub publish --bump minor
   ```

## Support

After publishing, users may have questions. Be ready to:

1. **Monitor issues:**
   - ClawdHub issues page
   - GitHub if linked
   - Discord community channel

2. **Update documentation:**
   - Fix typos
   - Add FAQ section
   - Add troubleshooting guide

3. **Release patches:**
   - Bug fixes: bump patch (1.0.1)
   - New features: bump minor (1.1.0)
   - Breaking changes: bump major (2.0.0)

## Marketing

Once published, promote the skill:

1. **QuantechCo channels:**
   - Company blog post
   - Twitter/X announcement
   - Discord announcement

2. **OpenClaw community:**
   - Forum post
   - Show & Tell channel
   - Demo video

3. **Documentation:**
   - Add to MemoryLayer homepage
   - Link from dashboard
   - Include in email onboarding

## Metrics to Track

- **Installs:** Total downloads
- **Active users:** Users who actually use it
- **Retention:** 7-day, 30-day retention
- **Feedback:** Star ratings, reviews
- **Issues:** Bug reports, feature requests

## Next Steps

1. ✅ Complete local testing with real credentials
2. ✅ Verify all examples work
3. ✅ Check ClawdHub CLI availability
4. 📦 Publish to ClawdHub
5. 📢 Announce to community
6. 📊 Monitor adoption

---

**Ready to publish?** Run: `clawdhub publish` from this directory.

**Need help?** Contact support@quantech.co or visit the ClawdHub docs.
