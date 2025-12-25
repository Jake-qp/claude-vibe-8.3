---
name: frontend
description: Frontend development patterns
triggers:
  - React/Vue/Angular work
  - State management
  - Data fetching
generates: null
---

# Frontend Skill

Build solid frontend applications.

## When This Skill Activates

- Component development
- State management decisions
- Data fetching implementation

## Component Patterns

### Component Structure
```typescript
// Component file
export function MyComponent({ prop1, prop2 }: Props) {
  // 1. Hooks at top
  const [state, setState] = useState();
  const router = useRouter();
  
  // 2. Derived values
  const computed = useMemo(() => ..., [dep]);
  
  // 3. Effects
  useEffect(() => { ... }, [dep]);
  
  // 4. Handlers
  const handleClick = () => { ... };
  
  // 5. Early returns for loading/error
  if (loading) return <Loading />;
  if (error) return <Error error={error} />;
  
  // 6. Main render
  return ( ... );
}
```

### State Management

| Complexity | Solution |
|------------|----------|
| Local | useState |
| Shared (small) | Context |
| Complex | Zustand/Redux |
| Server | React Query/SWR |

### State Architecture Guidelines

**Where should state live?**

```
Ask: "Who needs this state?"

Only this component → useState
This component + children → useState + props
Siblings or cousins → Lift to common parent OR Context
Many unrelated components → Global store (Zustand/Redux)
Comes from server → React Query/SWR (not useState)
```

**Avoid these patterns:**

| ❌ Problem | ✅ Solution |
|------------|-------------|
| useState for server data | Use React Query/SWR with caching |
| Props passed 3+ levels deep | Use Context or global store |
| Multiple useState for related data | Combine into one object or useReducer |
| Duplicated state (same data in 2 places) | Single source of truth |
| useEffect to sync state | Derive it instead (useMemo) |

**Simple state architecture for most apps:**

```
┌─────────────────────────────────────────────────┐
│  Server State (React Query / SWR)               │
│  - API data, cached and synced automatically    │
├─────────────────────────────────────────────────┤
│  Global UI State (Zustand / Context)            │
│  - Theme, sidebar open, current user            │
├─────────────────────────────────────────────────┤
│  Local Component State (useState)               │
│  - Form inputs, open/closed, hover states       │
└─────────────────────────────────────────────────┘
```

**React Query example (recommended for server data):**

```typescript
// Define the query once
function useProjects() {
  return useQuery({
    queryKey: ['projects'],
    queryFn: () => fetch('/api/projects').then(r => r.json()),
  });
}

// Use anywhere - automatically cached and shared
function ProjectList() {
  const { data: projects, isLoading, error } = useProjects();
  if (isLoading) return <Skeleton />;
  if (error) return <Error message={error.message} />;
  return <List items={projects} />;
}
```

**Zustand example (recommended for global UI state):**

```typescript
// Create store
const useStore = create((set) => ({
  sidebarOpen: false,
  toggleSidebar: () => set((s) => ({ sidebarOpen: !s.sidebarOpen })),
}));

// Use anywhere
function Sidebar() {
  const { sidebarOpen, toggleSidebar } = useStore();
  return <aside className={sidebarOpen ? 'open' : 'closed'}>...</aside>;
}
```

### Data Fetching

```typescript
// Use React Query pattern
function useUsers() {
  return useQuery({
    queryKey: ['users'],
    queryFn: () => fetch('/api/users').then(r => r.json()),
  });
}
```

## Common Mistakes

- ❌ Fetching in useEffect without cleanup
- ❌ State in wrong place (prop drilling)
- ❌ Not handling loading/error states
- ❌ Inline object props (causes re-renders)

## Exit Criteria

- [ ] Components are focused (single responsibility)
- [ ] State is in right place
- [ ] Loading/error states handled
- [ ] No prop drilling >2 levels
