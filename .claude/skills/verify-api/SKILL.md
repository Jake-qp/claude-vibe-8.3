---
name: verify-api
description: Verify external APIs before using them
triggers:
  - External API integration
  - Third-party services
generates: SCRATCHPAD entries
---

# Verify API Skill

Verify external APIs before use.

## When This Skill Activates

- Before using any external API
- Before installing API SDK
- When "API changed" errors occur

## Use Documentation MCP Tools (Priority)

**If documentation MCP tools are available (Context7, etc.):**

1. **Query for current API documentation BEFORE implementing**
2. **Do NOT rely on training data** for external API signatures
3. **Verify exact method names, parameters, and return types**
4. **Check for version-specific differences**

```
Example MCP query: "Stripe API create customer endpoint parameters"
```

**If MCP tools are NOT available:**

1. Search official documentation via web
2. Confirm with user for any uncertainty
3. Note assumptions in SCRATCHPAD
4. Prefer official docs over blog posts or tutorials

**Priority order:**
1. MCP documentation tools (most current)
2. Official API documentation website
3. SDK source code / TypeScript definitions
4. Confirm with user

**Never:** Trust training data alone for external API details. APIs change frequently.

## Verification Process

### Step 1: Find Official Documentation
- Go to official docs (not Stack Overflow)
- Find current API version
- Check deprecation notices

### Step 2: Verify Endpoint Exists
```
Endpoint: [URL]
Method: [HTTP method]
Auth: [Auth method]
Source: [Link to documentation]
Verified: [date]
```

### Step 3: Test Minimal Call
```bash
# Test with curl or fetch before implementing
curl -X GET "https://api.example.com/v1/resource" \
  -H "Authorization: Bearer $TOKEN"
```

### Step 4: Document in SCRATCHPAD

```markdown
## API Verification: [Service Name]
- Docs: [url]
- Version: [version]
- Verified: [date]
- Notes: [any quirks]
```

## Common Mistakes to Avoid

- ❌ Trusting Claude's training data for API details
- ❌ Using outdated examples from blogs
- ❌ Assuming v1 and v2 are compatible
- ❌ Skipping auth verification

## Exit Criteria

- [ ] Official docs found and reviewed
- [ ] Endpoint tested with real call
- [ ] Auth method verified
- [ ] Documented in SCRATCHPAD
