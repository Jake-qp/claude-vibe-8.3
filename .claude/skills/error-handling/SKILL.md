---
name: error-handling
description: Systematic error handling patterns
triggers:
  - Any feature implementation
  - After happy path works
  - "add error handling"
generates: null
---

# Error Handling Skill

Handle errors gracefully. Users should never see stack traces.

## When This Skill Activates

- After happy path implementation
- When adding try/catch blocks
- Before marking feature complete

## Error Categories

| Category | HTTP Status | User Message | Logging |
|----------|-------------|--------------|---------|
| Validation | 400 | Field-specific errors | Info |
| Authentication | 401 | "Please log in" | Warning |
| Authorization | 403 | "Access denied" | Warning |
| Not Found | 404 | "Not found" | Info |
| Rate Limit | 429 | "Too many requests" | Warning |
| Server Error | 500 | "Something went wrong" | Error |

## Error Response Pattern

```typescript
interface ErrorResponse {
  error: string;           // User-friendly message
  code: string;            // Machine-readable code
  details?: FieldError[];  // For validation errors
  requestId?: string;      // For debugging
}

export function handleError(error: unknown): Response {
  console.error('Error:', error);
  
  if (error instanceof ValidationError) {
    return Response.json({
      error: 'Please check your input',
      code: 'VALIDATION_ERROR',
      details: error.fields,
    }, { status: 400 });
  }
  
  if (error instanceof AuthError) {
    return Response.json({
      error: 'Please log in again',
      code: 'UNAUTHORIZED',
    }, { status: 401 });
  }
  
  return Response.json({
    error: 'Something went wrong. Please try again.',
    code: 'SERVER_ERROR',
    requestId: generateRequestId(),
  }, { status: 500 });
}
```

## Frontend Error Handling

```typescript
// Error boundary for React
class ErrorBoundary extends React.Component {
  state = { hasError: false };
  
  static getDerivedStateFromError(error) {
    return { hasError: true };
  }
  
  componentDidCatch(error, info) {
    // Log to error tracking
    console.error(error, info);
  }
  
  render() {
    if (this.state.hasError) {
      return <ErrorFallback onRetry={() => this.setState({ hasError: false })} />;
    }
    return this.props.children;
  }
}
```

## User-Facing Error Message Quality

Every error message the user might see must:

1. **Say what went wrong** (in plain language)
2. **Say what they can do about it** (actionable next step)
3. **NOT show technical details** (no stack traces, error codes alone, or jargon)

### Bad vs Good Error Messages

| ❌ Bad | ✅ Good |
|--------|---------|
| "Error: ECONNREFUSED" | "Couldn't connect to the server. Check your internet and try again." |
| "Something went wrong" | "Couldn't save your project. Your changes are still here—try saving again." |
| "500 Internal Server Error" | "We're having trouble right now. Please try again in a few minutes." |
| "ValidationError: name required" | "Please enter a project name." |
| "TypeError: Cannot read property 'id' of undefined" | "Something unexpected happened. Please refresh and try again." |
| "Network request failed" | "No internet connection. Please check your connection and try again." |

### Error Message Template

```
[What happened] + [What to do about it]
```

Examples:
- "Couldn't load your projects. **Tap to retry.**"
- "That email is already registered. **Try logging in instead.**"
- "Your session expired. **Please log in again.**"
- "File too large (max 10MB). **Choose a smaller file.**"

### Preserve User Work

When an error occurs during save/submit:
- **Don't clear the form**
- **Don't lose their input**
- Let them retry without re-entering data

## Exit Criteria

- [ ] All API calls have try/catch
- [ ] Error responses follow standard format
- [ ] User never sees stack traces
- [ ] Retry logic for transient failures
