# Yoga Design System - Component Blueprints

Component implementation blueprints adhering to [DESIGN.md](file:///C:/Users/YogaDharma/Documents/_PROJECT/_dev-config/DESIGN.md).

## TSX Components

### 1. Main Surface Card
```tsx
<div className="p-5 bg-card border border-border shadow-[0_28px_56px_-40px_rgba(0,0,0,0.9)] rounded-[24px]">
  <div className="flex items-center justify-between mb-4">
    <div className="flex items-center gap-2">
      <div className="p-1.5 bg-surface-inset rounded-[10px] text-muted-foreground">
        <Icon className="w-4 h-4" />
      </div>
      <h3 className="text-[15px] font-medium tracking-[-0.015em] text-foreground">Card Title</h3>
    </div>
  </div>
  {children}
</div>
```

### 2. Floating Pill Navigation Bar
```tsx
<nav className="flex items-center gap-2 p-2 bg-card border border-border shadow-[0_28px_56px_-40px_rgba(0,0,0,0.9)] rounded-full">
  <button className="flex items-center justify-center w-11 h-11 sm:w-12 sm:h-12 rounded-full text-primary-foreground bg-primary shadow-sm transition-all duration-300 active:scale-95">
    <Icon className="w-5 h-5" />
  </button>
  <button className="flex items-center justify-center w-11 h-11 sm:w-12 sm:h-12 rounded-full text-muted-foreground hover:text-foreground hover:bg-surface transition-all duration-300 active:scale-95">
    <Icon className="w-5 h-5" />
  </button>
</nav>
```

### 3. Metric KPI Card
```tsx
<div className="p-5 flex flex-col justify-between bg-card border border-border shadow-[0_28px_56px_-40px_rgba(0,0,0,0.9)] rounded-[24px]">
  <div className="flex items-center justify-between">
    <span className="text-[10px] font-medium uppercase tracking-[0.16em] text-muted-foreground">
      Label
    </span>
    <div className="p-1.5 bg-surface-inset rounded-[10px] text-muted-foreground">
      <Icon className="w-4 h-4" />
    </div>
  </div>
  <div className="text-[22px] font-medium tabular-nums tracking-[-0.03em] text-foreground my-1">
    1,420
  </div>
  <span className="text-[11px] text-muted-foreground">
    Subtext description
  </span>
</div>
```

### 4. Hero Display Figure / Timer
```tsx
<div className="text-[3.5rem] sm:text-[5rem] md:text-[8rem] font-bold leading-none tracking-tighter tabular-nums text-foreground drop-shadow">
  25:00
</div>
```

### 5. Semantic Icon Badges
```tsx
{/* Emerald (Positive / Success) */}
<div className="p-1.5 bg-emerald-bg rounded-[10px] text-emerald">
  <Icon className="w-4 h-4" />
</div>

{/* Amber (Warning / Active) */}
<div className="p-1.5 bg-amber-bg rounded-[10px] text-amber">
  <Icon className="w-4 h-4" />
</div>

{/* Crimson (Negative / Danger) */}
<div className="p-1.5 bg-crimson-bg rounded-[10px] text-crimson">
  <Icon className="w-4 h-4" />
</div>

{/* Blue (Info / Tag) */}
<div className="p-1.5 bg-blue-bg rounded-[10px] text-blue">
  <Icon className="w-4 h-4" />
</div>
```

### 6. Action Buttons
```tsx
{/* Primary CTA */}
<button className="h-12 px-6 rounded-[12px] bg-primary text-primary-foreground font-medium shadow-md hover:shadow active:scale-95 transition-all duration-300 cursor-pointer">
  Start Session
</button>

{/* Secondary / Outline Button */}
<button className="h-12 px-4 rounded-[12px] border-2 border-border bg-transparent text-foreground hover:bg-secondary hover:border-border/80 active:scale-95 transition-all duration-300 cursor-pointer">
  Settings
</button>
```

### 7. Search and Filter Bar
```tsx
<div className="flex items-center gap-2 px-4 h-11 bg-surface-inset rounded-full border-0">
  <SearchIcon className="w-4 h-4 text-muted-foreground shrink-0" />
  <input
    type="text"
    placeholder="Search..."
    className="w-full bg-transparent text-sm text-foreground placeholder:text-subtle-foreground focus:outline-none border-0"
  />
</div>
```
