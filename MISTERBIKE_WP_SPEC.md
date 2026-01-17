# MisterBike WordPress Implementation Specification
## Modern MTB Enthusiast Website - Copilot Ready

---

## 1. TECH STACK

```
WordPress: 6.4+
PHP: 8.2+
Theme: Kadence (Free + Starter Templates)
Page Builder: Kadence Blocks Pro
CSS Framework: Tailwind CSS via Tailwind CDN + custom CSS
Icons: Lucide Icons (lightweight, modern)
Fonts: Google Fonts (self-hosted for GDPR/performance)
```

### Required Plugins (Minimal Stack)

| Plugin | Purpose | Priority |
|--------|---------|----------|
| Kadence Blocks | Page builder, design system | Required |
| Advanced Custom Fields PRO | Custom fields for trails/gear | Required |
| Custom Post Type UI | Trail, Gear, Event CPTs | Required |
| FacetWP | Advanced filtering for trails | Required |
| WP Rocket | Performance/caching | Required |
| RankMath SEO | SEO optimization | Required |
| Perfmatters | Performance optimization | Required |
| WPForms Lite | Contact, trail submission | Required |
| Site Reviews | User ratings system | Required |
| The Events Calendar | MTB events | Optional |
| BuddyPress | Community features | Phase 2 |

---

## 2. DESIGN SYSTEM

### 2.1 Color Palette

```css
:root {
  /* Primary - Forest/Trail inspired */
  --color-primary-50: #f0fdf4;
  --color-primary-100: #dcfce7;
  --color-primary-200: #bbf7d0;
  --color-primary-300: #86efac;
  --color-primary-400: #4ade80;
  --color-primary-500: #22c55e;
  --color-primary-600: #16a34a;
  --color-primary-700: #15803d;
  --color-primary-800: #166534;
  --color-primary-900: #14532d;

  /* Accent - Energy/Action orange */
  --color-accent-400: #fb923c;
  --color-accent-500: #f97316;
  --color-accent-600: #ea580c;

  /* Neutral - Slate (dark theme base) */
  --color-neutral-50: #f8fafc;
  --color-neutral-100: #f1f5f9;
  --color-neutral-200: #e2e8f0;
  --color-neutral-300: #cbd5e1;
  --color-neutral-400: #94a3b8;
  --color-neutral-500: #64748b;
  --color-neutral-600: #475569;
  --color-neutral-700: #334155;
  --color-neutral-800: #1e293b;
  --color-neutral-900: #0f172a;
  --color-neutral-950: #020617;

  /* Semantic */
  --color-success: #22c55e;
  --color-warning: #eab308;
  --color-error: #ef4444;
  --color-info: #3b82f6;

  /* Trail Difficulty Colors */
  --trail-green: #22c55e;    /* Easy */
  --trail-blue: #3b82f6;     /* Intermediate */
  --trail-black: #1e293b;    /* Advanced */
  --trail-double-black: #000000; /* Expert */
  --trail-orange: #f97316;   /* Extreme/Pro */
}
```

### 2.2 Typography

```css
:root {
  /* Font Families */
  --font-display: 'Plus Jakarta Sans', sans-serif;  /* Headings - modern, geometric */
  --font-body: 'Inter', sans-serif;                  /* Body - highly legible */
  --font-mono: 'JetBrains Mono', monospace;         /* Stats, specs */

  /* Font Sizes - Fluid Typography */
  --text-xs: clamp(0.75rem, 0.7rem + 0.25vw, 0.875rem);
  --text-sm: clamp(0.875rem, 0.8rem + 0.35vw, 1rem);
  --text-base: clamp(1rem, 0.9rem + 0.5vw, 1.125rem);
  --text-lg: clamp(1.125rem, 1rem + 0.6vw, 1.25rem);
  --text-xl: clamp(1.25rem, 1.1rem + 0.75vw, 1.5rem);
  --text-2xl: clamp(1.5rem, 1.2rem + 1.5vw, 2rem);
  --text-3xl: clamp(1.875rem, 1.5rem + 1.875vw, 2.5rem);
  --text-4xl: clamp(2.25rem, 1.75rem + 2.5vw, 3.5rem);
  --text-5xl: clamp(3rem, 2rem + 5vw, 5rem);

  /* Line Heights */
  --leading-none: 1;
  --leading-tight: 1.25;
  --leading-snug: 1.375;
  --leading-normal: 1.5;
  --leading-relaxed: 1.625;

  /* Letter Spacing */
  --tracking-tighter: -0.05em;
  --tracking-tight: -0.025em;
  --tracking-normal: 0;
  --tracking-wide: 0.025em;
}

/* Heading Styles */
h1, .h1 {
  font-family: var(--font-display);
  font-size: var(--text-5xl);
  font-weight: 800;
  line-height: var(--leading-none);
  letter-spacing: var(--tracking-tighter);
}

h2, .h2 {
  font-family: var(--font-display);
  font-size: var(--text-4xl);
  font-weight: 700;
  line-height: var(--leading-tight);
  letter-spacing: var(--tracking-tight);
}

h3, .h3 {
  font-family: var(--font-display);
  font-size: var(--text-2xl);
  font-weight: 600;
  line-height: var(--leading-snug);
}
```

### 2.3 Spacing System

```css
:root {
  --space-1: 0.25rem;   /* 4px */
  --space-2: 0.5rem;    /* 8px */
  --space-3: 0.75rem;   /* 12px */
  --space-4: 1rem;      /* 16px */
  --space-5: 1.25rem;   /* 20px */
  --space-6: 1.5rem;    /* 24px */
  --space-8: 2rem;      /* 32px */
  --space-10: 2.5rem;   /* 40px */
  --space-12: 3rem;     /* 48px */
  --space-16: 4rem;     /* 64px */
  --space-20: 5rem;     /* 80px */
  --space-24: 6rem;     /* 96px */
  --space-32: 8rem;     /* 128px */

  /* Section Spacing */
  --section-padding-y: clamp(4rem, 8vw, 8rem);
  --container-padding-x: clamp(1rem, 5vw, 2rem);
  --container-max-width: 1280px;
}
```

### 2.4 Shadows & Effects

```css
:root {
  /* Shadows */
  --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
  --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
  --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);
  --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
  --shadow-2xl: 0 25px 50px -12px rgb(0 0 0 / 0.25);
  --shadow-inner: inset 0 2px 4px 0 rgb(0 0 0 / 0.05);

  /* Glow effect for dark theme */
  --glow-primary: 0 0 20px rgb(34 197 94 / 0.3);
  --glow-accent: 0 0 20px rgb(249 115 22 / 0.3);

  /* Border Radius */
  --radius-sm: 0.25rem;
  --radius-md: 0.5rem;
  --radius-lg: 0.75rem;
  --radius-xl: 1rem;
  --radius-2xl: 1.5rem;
  --radius-full: 9999px;

  /* Transitions */
  --transition-fast: 150ms cubic-bezier(0.4, 0, 0.2, 1);
  --transition-base: 200ms cubic-bezier(0.4, 0, 0.2, 1);
  --transition-slow: 300ms cubic-bezier(0.4, 0, 0.2, 1);
  --transition-bounce: 500ms cubic-bezier(0.68, -0.55, 0.265, 1.55);
}
```

### 2.5 Breakpoints

```css
/* Mobile First Breakpoints */
--bp-sm: 640px;   /* Small tablets */
--bp-md: 768px;   /* Tablets */
--bp-lg: 1024px;  /* Laptops */
--bp-xl: 1280px;  /* Desktops */
--bp-2xl: 1536px; /* Large screens */

/* Usage */
@media (min-width: 640px) { /* sm */ }
@media (min-width: 768px) { /* md */ }
@media (min-width: 1024px) { /* lg */ }
@media (min-width: 1280px) { /* xl */ }
```

---

## 3. CUSTOM POST TYPES

### 3.1 Trail CPT

```php
// Register via CPT UI or functions.php

// CPT: trail
// Slug: /trails/
// Supports: title, editor, thumbnail, excerpt, comments, revisions
// Taxonomies: trail_difficulty, trail_features, trail_region

// ACF Field Group: Trail Details
[
  {
    "name": "trail_stats",
    "type": "group",
    "fields": [
      {"name": "distance_km", "type": "number", "step": 0.1},
      {"name": "elevation_gain_m", "type": "number"},
      {"name": "elevation_loss_m", "type": "number"},
      {"name": "highest_point_m", "type": "number"},
      {"name": "estimated_time_min", "type": "number"}
    ]
  },
  {
    "name": "trail_location",
    "type": "group",
    "fields": [
      {"name": "coordinates", "type": "google_map"},
      {"name": "trailhead_address", "type": "text"},
      {"name": "parking_info", "type": "textarea"},
      {"name": "region", "type": "taxonomy", "taxonomy": "trail_region"}
    ]
  },
  {
    "name": "trail_conditions",
    "type": "group",
    "fields": [
      {"name": "current_status", "type": "select", "choices": ["open", "caution", "closed"]},
      {"name": "last_updated", "type": "date_time_picker"},
      {"name": "condition_notes", "type": "textarea"},
      {"name": "surface_type", "type": "checkbox", "choices": ["rock", "roots", "dirt", "gravel", "mud"]}
    ]
  },
  {
    "name": "trail_media",
    "type": "group",
    "fields": [
      {"name": "gallery", "type": "gallery"},
      {"name": "gpx_file", "type": "file", "mime_types": "gpx"},
      {"name": "video_url", "type": "url"},
      {"name": "elevation_profile_image", "type": "image"}
    ]
  },
  {
    "name": "trail_features",
    "type": "taxonomy",
    "taxonomy": "trail_features",
    "field_type": "checkbox"
  }
]

// Taxonomy: trail_difficulty
// Terms: green-easy, blue-intermediate, black-advanced, double-black-expert, orange-extreme

// Taxonomy: trail_features
// Terms: jumps, drops, rock-gardens, berms, flow, technical, climbing, downhill, scenic, family-friendly

// Taxonomy: trail_region
// Terms: (Dynamic based on location)
```

### 3.2 Gear CPT

```php
// CPT: gear
// Slug: /gear/
// Supports: title, editor, thumbnail, excerpt, comments
// Taxonomies: gear_category, gear_brand

// ACF Field Group: Gear Details
[
  {
    "name": "gear_info",
    "type": "group",
    "fields": [
      {"name": "brand", "type": "taxonomy", "taxonomy": "gear_brand"},
      {"name": "model_year", "type": "number"},
      {"name": "price_eur", "type": "number"},
      {"name": "msrp_url", "type": "url"},
      {"name": "weight_grams", "type": "number"}
    ]
  },
  {
    "name": "gear_specs",
    "type": "repeater",
    "sub_fields": [
      {"name": "spec_name", "type": "text"},
      {"name": "spec_value", "type": "text"}
    ]
  },
  {
    "name": "gear_rating",
    "type": "group",
    "fields": [
      {"name": "overall_score", "type": "range", "min": 1, "max": 10, "step": 0.5},
      {"name": "pros", "type": "repeater", "sub_fields": [{"name": "pro", "type": "text"}]},
      {"name": "cons", "type": "repeater", "sub_fields": [{"name": "con", "type": "text"}]},
      {"name": "verdict", "type": "textarea"}
    ]
  },
  {
    "name": "gear_gallery",
    "type": "gallery"
  }
]

// Taxonomy: gear_category
// Terms: full-suspension-bikes, hardtail-bikes, e-mtb, forks, shocks, wheels, tires, handlebars, stems, saddles, pedals, helmets, protection, clothing, tools

// Taxonomy: gear_brand
// Terms: (Dynamic - Trek, Specialized, Santa Cruz, Fox, RockShox, Shimano, SRAM, etc.)
```

### 3.3 Event CPT (via The Events Calendar or custom)

```php
// Use The Events Calendar plugin for events
// Customize styling to match design system
```

---

## 4. PAGE TEMPLATES & COMPONENTS

### 4.1 Header Component

```html
<!-- Sticky header with backdrop blur -->
<header class="site-header">
  <div class="header-inner">
    <!-- Logo -->
    <a href="/" class="logo">
      <svg class="logo-icon"><!-- MTB icon --></svg>
      <span class="logo-text">MisterBike</span>
    </a>

    <!-- Desktop Navigation -->
    <nav class="main-nav">
      <a href="/trails" class="nav-link">Trails</a>
      <a href="/gear" class="nav-link">Gear</a>
      <a href="/events" class="nav-link">Events</a>
      <a href="/community" class="nav-link">Community</a>
      <a href="/blog" class="nav-link">Blog</a>
    </nav>

    <!-- Actions -->
    <div class="header-actions">
      <button class="search-toggle" aria-label="Search">
        <svg><!-- Search icon --></svg>
      </button>
      <a href="/submit-trail" class="btn btn-primary btn-sm">
        <svg><!-- Plus icon --></svg>
        Add Trail
      </a>
    </div>

    <!-- Mobile Menu Toggle -->
    <button class="mobile-menu-toggle" aria-label="Menu">
      <span class="hamburger"></span>
    </button>
  </div>
</header>

<style>
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 100;
  background: rgba(15, 23, 42, 0.8);
  backdrop-filter: blur(12px);
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  transition: var(--transition-base);
}

.site-header.scrolled {
  background: rgba(15, 23, 42, 0.95);
}

.header-inner {
  max-width: var(--container-max-width);
  margin: 0 auto;
  padding: var(--space-4) var(--container-padding-x);
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-8);
}

.logo {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  text-decoration: none;
}

.logo-icon {
  width: 40px;
  height: 40px;
  color: var(--color-primary-500);
}

.logo-text {
  font-family: var(--font-display);
  font-size: var(--text-xl);
  font-weight: 800;
  color: var(--color-neutral-50);
  letter-spacing: var(--tracking-tight);
}

.main-nav {
  display: none;
  gap: var(--space-1);
}

@media (min-width: 1024px) {
  .main-nav {
    display: flex;
  }
}

.nav-link {
  padding: var(--space-2) var(--space-4);
  font-family: var(--font-body);
  font-size: var(--text-sm);
  font-weight: 500;
  color: var(--color-neutral-300);
  text-decoration: none;
  border-radius: var(--radius-md);
  transition: var(--transition-fast);
}

.nav-link:hover,
.nav-link.active {
  color: var(--color-neutral-50);
  background: rgba(255, 255, 255, 0.1);
}

.header-actions {
  display: flex;
  align-items: center;
  gap: var(--space-3);
}

.search-toggle {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: transparent;
  border: none;
  color: var(--color-neutral-400);
  cursor: pointer;
  border-radius: var(--radius-md);
  transition: var(--transition-fast);
}

.search-toggle:hover {
  color: var(--color-neutral-50);
  background: rgba(255, 255, 255, 0.1);
}

.btn {
  display: inline-flex;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-2) var(--space-4);
  font-family: var(--font-body);
  font-size: var(--text-sm);
  font-weight: 600;
  text-decoration: none;
  border-radius: var(--radius-md);
  border: none;
  cursor: pointer;
  transition: var(--transition-base);
}

.btn-primary {
  background: var(--color-primary-600);
  color: white;
}

.btn-primary:hover {
  background: var(--color-primary-500);
  box-shadow: var(--glow-primary);
}

.btn-sm {
  padding: var(--space-2) var(--space-3);
  font-size: var(--text-xs);
}

.mobile-menu-toggle {
  display: flex;
  width: 40px;
  height: 40px;
  align-items: center;
  justify-content: center;
  background: transparent;
  border: none;
  cursor: pointer;
}

@media (min-width: 1024px) {
  .mobile-menu-toggle {
    display: none;
  }
}

.hamburger {
  width: 24px;
  height: 2px;
  background: var(--color-neutral-300);
  position: relative;
}

.hamburger::before,
.hamburger::after {
  content: '';
  position: absolute;
  width: 24px;
  height: 2px;
  background: var(--color-neutral-300);
  left: 0;
}

.hamburger::before { top: -8px; }
.hamburger::after { bottom: -8px; }
</style>
```

### 4.2 Homepage Hero

```html
<section class="hero">
  <div class="hero-background">
    <video autoplay muted loop playsinline class="hero-video">
      <source src="/assets/hero-mtb.mp4" type="video/mp4">
    </video>
    <div class="hero-overlay"></div>
  </div>

  <div class="hero-content">
    <span class="hero-badge">
      <svg><!-- Mountain icon --></svg>
      Over 2,500+ trails mapped
    </span>

    <h1 class="hero-title">
      Find Your Next
      <span class="text-gradient">Adventure</span>
    </h1>

    <p class="hero-description">
      Discover epic mountain bike trails, honest gear reviews, and connect
      with riders who share your passion for dirt.
    </p>

    <!-- Search Box -->
    <div class="hero-search">
      <div class="search-box">
        <svg class="search-icon"><!-- Location icon --></svg>
        <input
          type="text"
          placeholder="Search trails near you..."
          class="search-input"
        >
        <button class="search-btn">
          <svg><!-- Search icon --></svg>
          Search
        </button>
      </div>

      <div class="quick-filters">
        <button class="filter-chip active">All Trails</button>
        <button class="filter-chip">Beginner</button>
        <button class="filter-chip">Flow</button>
        <button class="filter-chip">Technical</button>
        <button class="filter-chip">Downhill</button>
      </div>
    </div>

    <!-- Stats -->
    <div class="hero-stats">
      <div class="stat">
        <span class="stat-value">2,547</span>
        <span class="stat-label">Trails</span>
      </div>
      <div class="stat">
        <span class="stat-value">12.4k</span>
        <span class="stat-label">Riders</span>
      </div>
      <div class="stat">
        <span class="stat-value">847</span>
        <span class="stat-label">Gear Reviews</span>
      </div>
    </div>
  </div>

  <!-- Scroll indicator -->
  <div class="scroll-indicator">
    <svg><!-- Chevron down animated --></svg>
  </div>
</section>

<style>
.hero {
  position: relative;
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}

.hero-background {
  position: absolute;
  inset: 0;
  z-index: -1;
}

.hero-video {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.hero-overlay {
  position: absolute;
  inset: 0;
  background: linear-gradient(
    to bottom,
    rgba(15, 23, 42, 0.7) 0%,
    rgba(15, 23, 42, 0.85) 50%,
    rgba(15, 23, 42, 1) 100%
  );
}

.hero-content {
  max-width: 800px;
  padding: var(--space-20) var(--container-padding-x);
  text-align: center;
}

.hero-badge {
  display: inline-flex;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-2) var(--space-4);
  background: rgba(34, 197, 94, 0.1);
  border: 1px solid rgba(34, 197, 94, 0.3);
  border-radius: var(--radius-full);
  font-size: var(--text-sm);
  font-weight: 500;
  color: var(--color-primary-400);
  margin-bottom: var(--space-6);
}

.hero-title {
  font-family: var(--font-display);
  font-size: var(--text-5xl);
  font-weight: 800;
  color: var(--color-neutral-50);
  line-height: var(--leading-none);
  margin-bottom: var(--space-6);
}

.text-gradient {
  background: linear-gradient(135deg, var(--color-primary-400), var(--color-accent-400));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.hero-description {
  font-size: var(--text-lg);
  color: var(--color-neutral-400);
  line-height: var(--leading-relaxed);
  margin-bottom: var(--space-10);
  max-width: 600px;
  margin-left: auto;
  margin-right: auto;
}

.hero-search {
  margin-bottom: var(--space-12);
}

.search-box {
  display: flex;
  align-items: center;
  background: var(--color-neutral-800);
  border: 1px solid var(--color-neutral-700);
  border-radius: var(--radius-xl);
  padding: var(--space-2);
  max-width: 600px;
  margin: 0 auto var(--space-4);
  transition: var(--transition-base);
}

.search-box:focus-within {
  border-color: var(--color-primary-500);
  box-shadow: 0 0 0 3px rgba(34, 197, 94, 0.1);
}

.search-icon {
  width: 24px;
  height: 24px;
  margin-left: var(--space-4);
  color: var(--color-neutral-500);
}

.search-input {
  flex: 1;
  padding: var(--space-3) var(--space-4);
  background: transparent;
  border: none;
  font-size: var(--text-base);
  color: var(--color-neutral-100);
  outline: none;
}

.search-input::placeholder {
  color: var(--color-neutral-500);
}

.search-btn {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-3) var(--space-6);
  background: var(--color-primary-600);
  color: white;
  border: none;
  border-radius: var(--radius-lg);
  font-weight: 600;
  cursor: pointer;
  transition: var(--transition-base);
}

.search-btn:hover {
  background: var(--color-primary-500);
}

.quick-filters {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: var(--space-2);
}

.filter-chip {
  padding: var(--space-2) var(--space-4);
  background: transparent;
  border: 1px solid var(--color-neutral-700);
  border-radius: var(--radius-full);
  font-size: var(--text-sm);
  font-weight: 500;
  color: var(--color-neutral-400);
  cursor: pointer;
  transition: var(--transition-fast);
}

.filter-chip:hover {
  border-color: var(--color-neutral-500);
  color: var(--color-neutral-200);
}

.filter-chip.active {
  background: var(--color-primary-600);
  border-color: var(--color-primary-600);
  color: white;
}

.hero-stats {
  display: flex;
  justify-content: center;
  gap: var(--space-12);
}

.stat {
  text-align: center;
}

.stat-value {
  display: block;
  font-family: var(--font-display);
  font-size: var(--text-3xl);
  font-weight: 700;
  color: var(--color-neutral-50);
}

.stat-label {
  font-size: var(--text-sm);
  color: var(--color-neutral-500);
}

.scroll-indicator {
  position: absolute;
  bottom: var(--space-8);
  left: 50%;
  transform: translateX(-50%);
  animation: bounce 2s infinite;
}

@keyframes bounce {
  0%, 100% { transform: translateX(-50%) translateY(0); }
  50% { transform: translateX(-50%) translateY(10px); }
}
</style>
```

### 4.3 Trail Card Component

```html
<article class="trail-card">
  <a href="/trails/trail-slug" class="trail-card-link">
    <!-- Image -->
    <div class="trail-card-image">
      <img src="/trail-image.jpg" alt="Trail Name" loading="lazy">
      <div class="trail-card-badges">
        <span class="difficulty-badge difficulty-blue">Intermediate</span>
        <span class="condition-badge condition-open">Open</span>
      </div>
      <button class="favorite-btn" aria-label="Save trail">
        <svg><!-- Heart icon --></svg>
      </button>
    </div>

    <!-- Content -->
    <div class="trail-card-content">
      <div class="trail-card-header">
        <h3 class="trail-card-title">Epic Mountain Trail</h3>
        <div class="trail-card-rating">
          <svg class="star-icon"><!-- Star --></svg>
          <span>4.8</span>
          <span class="rating-count">(124)</span>
        </div>
      </div>

      <p class="trail-card-location">
        <svg><!-- Map pin --></svg>
        Whistler, BC
      </p>

      <!-- Stats -->
      <div class="trail-card-stats">
        <div class="stat-item">
          <svg><!-- Route icon --></svg>
          <span>12.5 km</span>
        </div>
        <div class="stat-item">
          <svg><!-- Mountain icon --></svg>
          <span>↑ 450m</span>
        </div>
        <div class="stat-item">
          <svg><!-- Clock icon --></svg>
          <span>~2h</span>
        </div>
      </div>

      <!-- Features -->
      <div class="trail-card-features">
        <span class="feature-tag">Flow</span>
        <span class="feature-tag">Berms</span>
        <span class="feature-tag">Jumps</span>
      </div>
    </div>
  </a>
</article>

<style>
.trail-card {
  background: var(--color-neutral-800);
  border-radius: var(--radius-xl);
  overflow: hidden;
  border: 1px solid var(--color-neutral-700);
  transition: var(--transition-base);
}

.trail-card:hover {
  border-color: var(--color-neutral-600);
  transform: translateY(-4px);
  box-shadow: var(--shadow-xl);
}

.trail-card-link {
  text-decoration: none;
  color: inherit;
  display: block;
}

.trail-card-image {
  position: relative;
  aspect-ratio: 16 / 10;
  overflow: hidden;
}

.trail-card-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: var(--transition-slow);
}

.trail-card:hover .trail-card-image img {
  transform: scale(1.05);
}

.trail-card-badges {
  position: absolute;
  top: var(--space-3);
  left: var(--space-3);
  display: flex;
  gap: var(--space-2);
}

.difficulty-badge {
  padding: var(--space-1) var(--space-3);
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.05em;
}

.difficulty-green { background: var(--trail-green); color: white; }
.difficulty-blue { background: var(--trail-blue); color: white; }
.difficulty-black { background: var(--trail-black); color: white; }
.difficulty-double-black { background: var(--trail-double-black); color: white; }
.difficulty-orange { background: var(--trail-orange); color: white; }

.condition-badge {
  padding: var(--space-1) var(--space-3);
  border-radius: var(--radius-full);
  font-size: var(--text-xs);
  font-weight: 600;
}

.condition-open { background: rgba(34, 197, 94, 0.2); color: var(--color-success); }
.condition-caution { background: rgba(234, 179, 8, 0.2); color: var(--color-warning); }
.condition-closed { background: rgba(239, 68, 68, 0.2); color: var(--color-error); }

.favorite-btn {
  position: absolute;
  top: var(--space-3);
  right: var(--space-3);
  width: 36px;
  height: 36px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(0, 0, 0, 0.5);
  backdrop-filter: blur(4px);
  border: none;
  border-radius: var(--radius-full);
  color: white;
  cursor: pointer;
  transition: var(--transition-fast);
}

.favorite-btn:hover {
  background: var(--color-primary-600);
  transform: scale(1.1);
}

.favorite-btn.active {
  background: var(--color-error);
}

.trail-card-content {
  padding: var(--space-5);
}

.trail-card-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: var(--space-2);
}

.trail-card-title {
  font-family: var(--font-display);
  font-size: var(--text-lg);
  font-weight: 600;
  color: var(--color-neutral-50);
  margin: 0;
}

.trail-card-rating {
  display: flex;
  align-items: center;
  gap: var(--space-1);
  font-size: var(--text-sm);
  font-weight: 600;
  color: var(--color-accent-400);
}

.star-icon {
  width: 16px;
  height: 16px;
  fill: currentColor;
}

.rating-count {
  color: var(--color-neutral-500);
  font-weight: 400;
}

.trail-card-location {
  display: flex;
  align-items: center;
  gap: var(--space-1);
  font-size: var(--text-sm);
  color: var(--color-neutral-400);
  margin-bottom: var(--space-4);
}

.trail-card-location svg {
  width: 14px;
  height: 14px;
}

.trail-card-stats {
  display: flex;
  gap: var(--space-4);
  padding: var(--space-3) 0;
  border-top: 1px solid var(--color-neutral-700);
  border-bottom: 1px solid var(--color-neutral-700);
  margin-bottom: var(--space-4);
}

.stat-item {
  display: flex;
  align-items: center;
  gap: var(--space-1);
  font-size: var(--text-sm);
  color: var(--color-neutral-300);
}

.stat-item svg {
  width: 16px;
  height: 16px;
  color: var(--color-neutral-500);
}

.trail-card-features {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-2);
}

.feature-tag {
  padding: var(--space-1) var(--space-2);
  background: var(--color-neutral-700);
  border-radius: var(--radius-sm);
  font-size: var(--text-xs);
  color: var(--color-neutral-300);
}
</style>
```

### 4.4 Gear Review Card

```html
<article class="gear-card">
  <a href="/gear/product-slug" class="gear-card-link">
    <div class="gear-card-image">
      <img src="/gear-image.jpg" alt="Product Name" loading="lazy">
      <span class="gear-score">9.2</span>
    </div>

    <div class="gear-card-content">
      <span class="gear-category">Full Suspension</span>
      <h3 class="gear-title">Santa Cruz Megatower</h3>
      <p class="gear-brand">Santa Cruz • 2024</p>

      <div class="gear-highlights">
        <div class="highlight positive">
          <svg><!-- Check icon --></svg>
          Incredible descending
        </div>
        <div class="highlight positive">
          <svg><!-- Check icon --></svg>
          Plush suspension
        </div>
        <div class="highlight negative">
          <svg><!-- X icon --></svg>
          Heavy
        </div>
      </div>

      <div class="gear-footer">
        <span class="gear-price">€6,499</span>
        <span class="read-more">Read Review →</span>
      </div>
    </div>
  </a>
</article>

<style>
.gear-card {
  background: var(--color-neutral-800);
  border-radius: var(--radius-xl);
  overflow: hidden;
  border: 1px solid var(--color-neutral-700);
  transition: var(--transition-base);
}

.gear-card:hover {
  border-color: var(--color-neutral-600);
  transform: translateY(-2px);
}

.gear-card-link {
  display: flex;
  flex-direction: column;
  text-decoration: none;
  color: inherit;
}

@media (min-width: 768px) {
  .gear-card-link {
    flex-direction: row;
  }
}

.gear-card-image {
  position: relative;
  aspect-ratio: 4 / 3;
  background: var(--color-neutral-900);
  flex-shrink: 0;
}

@media (min-width: 768px) {
  .gear-card-image {
    width: 280px;
    aspect-ratio: auto;
  }
}

.gear-card-image img {
  width: 100%;
  height: 100%;
  object-fit: contain;
  padding: var(--space-4);
}

.gear-score {
  position: absolute;
  top: var(--space-3);
  right: var(--space-3);
  width: 48px;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--color-primary-600);
  border-radius: var(--radius-full);
  font-family: var(--font-display);
  font-size: var(--text-lg);
  font-weight: 700;
  color: white;
}

.gear-card-content {
  flex: 1;
  padding: var(--space-5);
  display: flex;
  flex-direction: column;
}

.gear-category {
  font-size: var(--text-xs);
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.1em;
  color: var(--color-primary-400);
  margin-bottom: var(--space-2);
}

.gear-title {
  font-family: var(--font-display);
  font-size: var(--text-xl);
  font-weight: 600;
  color: var(--color-neutral-50);
  margin: 0 0 var(--space-1);
}

.gear-brand {
  font-size: var(--text-sm);
  color: var(--color-neutral-400);
  margin-bottom: var(--space-4);
}

.gear-highlights {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
  margin-bottom: var(--space-4);
  flex: 1;
}

.highlight {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  font-size: var(--text-sm);
}

.highlight svg {
  width: 16px;
  height: 16px;
  flex-shrink: 0;
}

.highlight.positive {
  color: var(--color-success);
}

.highlight.negative {
  color: var(--color-neutral-400);
}

.gear-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: var(--space-4);
  border-top: 1px solid var(--color-neutral-700);
}

.gear-price {
  font-family: var(--font-display);
  font-size: var(--text-xl);
  font-weight: 700;
  color: var(--color-neutral-50);
}

.read-more {
  font-size: var(--text-sm);
  font-weight: 600;
  color: var(--color-primary-400);
  transition: var(--transition-fast);
}

.gear-card:hover .read-more {
  color: var(--color-primary-300);
}
</style>
```

### 4.5 Section Component (Reusable)

```html
<section class="section">
  <div class="container">
    <header class="section-header">
      <div class="section-header-content">
        <span class="section-eyebrow">Featured</span>
        <h2 class="section-title">Trending Trails</h2>
        <p class="section-description">
          The most popular trails this week, as voted by our community.
        </p>
      </div>
      <a href="/trails" class="section-link">
        View all trails
        <svg><!-- Arrow right --></svg>
      </a>
    </header>

    <!-- Content grid -->
    <div class="grid grid-cols-3">
      <!-- Trail cards -->
    </div>
  </div>
</section>

<style>
.section {
  padding: var(--section-padding-y) 0;
}

.container {
  max-width: var(--container-max-width);
  margin: 0 auto;
  padding: 0 var(--container-padding-x);
}

.section-header {
  display: flex;
  flex-direction: column;
  gap: var(--space-4);
  margin-bottom: var(--space-10);
}

@media (min-width: 768px) {
  .section-header {
    flex-direction: row;
    justify-content: space-between;
    align-items: flex-end;
  }
}

.section-eyebrow {
  display: inline-flex;
  align-items: center;
  gap: var(--space-2);
  font-size: var(--text-sm);
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.1em;
  color: var(--color-primary-400);
}

.section-eyebrow::before {
  content: '';
  width: 12px;
  height: 2px;
  background: var(--color-primary-500);
}

.section-title {
  font-family: var(--font-display);
  font-size: var(--text-3xl);
  font-weight: 700;
  color: var(--color-neutral-50);
  margin: var(--space-2) 0;
}

.section-description {
  font-size: var(--text-base);
  color: var(--color-neutral-400);
  max-width: 500px;
}

.section-link {
  display: inline-flex;
  align-items: center;
  gap: var(--space-2);
  font-size: var(--text-sm);
  font-weight: 600;
  color: var(--color-primary-400);
  text-decoration: none;
  transition: var(--transition-fast);
}

.section-link:hover {
  color: var(--color-primary-300);
  gap: var(--space-3);
}

.section-link svg {
  width: 16px;
  height: 16px;
  transition: var(--transition-fast);
}

/* Grid System */
.grid {
  display: grid;
  gap: var(--space-6);
}

.grid-cols-2 {
  grid-template-columns: 1fr;
}

.grid-cols-3 {
  grid-template-columns: 1fr;
}

.grid-cols-4 {
  grid-template-columns: 1fr;
}

@media (min-width: 640px) {
  .grid-cols-2,
  .grid-cols-3,
  .grid-cols-4 {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (min-width: 1024px) {
  .grid-cols-3 {
    grid-template-columns: repeat(3, 1fr);
  }

  .grid-cols-4 {
    grid-template-columns: repeat(4, 1fr);
  }
}
</style>
```

### 4.6 Trail Detail Page Hero

```html
<section class="trail-hero">
  <!-- Gallery -->
  <div class="trail-gallery">
    <div class="gallery-main">
      <img src="/trail-main.jpg" alt="Trail Name">
    </div>
    <div class="gallery-grid">
      <img src="/trail-2.jpg" alt="">
      <img src="/trail-3.jpg" alt="">
      <img src="/trail-4.jpg" alt="">
      <button class="view-all-photos">
        <svg><!-- Image icon --></svg>
        View all 24 photos
      </button>
    </div>
  </div>

  <!-- Info Panel -->
  <div class="trail-info-panel">
    <div class="trail-info-header">
      <div>
        <span class="difficulty-badge difficulty-blue">Intermediate</span>
        <h1 class="trail-name">Epic Mountain Trail</h1>
        <p class="trail-location">
          <svg><!-- Map pin --></svg>
          Whistler, British Columbia, Canada
        </p>
      </div>

      <div class="trail-actions">
        <button class="btn btn-outline">
          <svg><!-- Heart --></svg>
          Save
        </button>
        <button class="btn btn-outline">
          <svg><!-- Share --></svg>
          Share
        </button>
        <button class="btn btn-primary">
          <svg><!-- Navigation --></svg>
          Navigate
        </button>
      </div>
    </div>

    <!-- Quick Stats -->
    <div class="trail-quick-stats">
      <div class="quick-stat">
        <svg><!-- Route --></svg>
        <div>
          <span class="stat-value">12.5 km</span>
          <span class="stat-label">Distance</span>
        </div>
      </div>
      <div class="quick-stat">
        <svg><!-- TrendingUp --></svg>
        <div>
          <span class="stat-value">450 m</span>
          <span class="stat-label">Elevation Gain</span>
        </div>
      </div>
      <div class="quick-stat">
        <svg><!-- TrendingDown --></svg>
        <div>
          <span class="stat-value">520 m</span>
          <span class="stat-label">Elevation Loss</span>
        </div>
      </div>
      <div class="quick-stat">
        <svg><!-- Clock --></svg>
        <div>
          <span class="stat-value">1.5 - 2.5 h</span>
          <span class="stat-label">Est. Time</span>
        </div>
      </div>
      <div class="quick-stat">
        <svg><!-- Mountain --></svg>
        <div>
          <span class="stat-value">1,847 m</span>
          <span class="stat-label">Highest Point</span>
        </div>
      </div>
    </div>

    <!-- Condition Alert -->
    <div class="condition-alert condition-open">
      <div class="alert-content">
        <svg><!-- Check circle --></svg>
        <div>
          <strong>Trail is OPEN</strong>
          <span>Conditions: Dry, some loose rocks on upper section</span>
        </div>
      </div>
      <span class="alert-date">Updated 2 hours ago</span>
    </div>

    <!-- Rating Summary -->
    <div class="rating-summary">
      <div class="rating-big">
        <span class="rating-value">4.8</span>
        <div class="rating-stars">★★★★★</div>
        <span class="rating-count">Based on 124 reviews</span>
      </div>
      <div class="rating-bars">
        <div class="rating-bar"><span>5</span><div class="bar"><div style="width: 78%"></div></div><span>78%</span></div>
        <div class="rating-bar"><span>4</span><div class="bar"><div style="width: 15%"></div></div><span>15%</span></div>
        <div class="rating-bar"><span>3</span><div class="bar"><div style="width: 5%"></div></div><span>5%</span></div>
        <div class="rating-bar"><span>2</span><div class="bar"><div style="width: 1%"></div></div><span>1%</span></div>
        <div class="rating-bar"><span>1</span><div class="bar"><div style="width: 1%"></div></div><span>1%</span></div>
      </div>
    </div>
  </div>
</section>

<style>
.trail-hero {
  background: var(--color-neutral-900);
  padding-top: 80px; /* Header height */
}

.trail-gallery {
  display: grid;
  gap: var(--space-2);
  max-height: 500px;
  overflow: hidden;
}

@media (min-width: 768px) {
  .trail-gallery {
    grid-template-columns: 2fr 1fr;
  }
}

.gallery-main {
  position: relative;
  overflow: hidden;
}

.gallery-main img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.gallery-grid {
  display: none;
  grid-template-rows: repeat(2, 1fr);
  gap: var(--space-2);
}

@media (min-width: 768px) {
  .gallery-grid {
    display: grid;
  }
}

.gallery-grid img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.gallery-grid > :last-child {
  position: relative;
}

.view-all-photos {
  position: absolute;
  bottom: var(--space-4);
  right: var(--space-4);
  display: flex;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-2) var(--space-4);
  background: rgba(0, 0, 0, 0.7);
  backdrop-filter: blur(4px);
  border: 1px solid rgba(255, 255, 255, 0.2);
  border-radius: var(--radius-md);
  font-size: var(--text-sm);
  font-weight: 500;
  color: white;
  cursor: pointer;
  transition: var(--transition-fast);
}

.view-all-photos:hover {
  background: rgba(0, 0, 0, 0.9);
}

.trail-info-panel {
  max-width: var(--container-max-width);
  margin: 0 auto;
  padding: var(--space-8) var(--container-padding-x);
}

.trail-info-header {
  display: flex;
  flex-direction: column;
  gap: var(--space-4);
  margin-bottom: var(--space-8);
}

@media (min-width: 768px) {
  .trail-info-header {
    flex-direction: row;
    justify-content: space-between;
    align-items: flex-start;
  }
}

.trail-name {
  font-family: var(--font-display);
  font-size: var(--text-4xl);
  font-weight: 800;
  color: var(--color-neutral-50);
  margin: var(--space-2) 0;
}

.trail-location {
  display: flex;
  align-items: center;
  gap: var(--space-2);
  font-size: var(--text-base);
  color: var(--color-neutral-400);
}

.trail-actions {
  display: flex;
  gap: var(--space-3);
  flex-wrap: wrap;
}

.btn-outline {
  background: transparent;
  border: 1px solid var(--color-neutral-600);
  color: var(--color-neutral-300);
}

.btn-outline:hover {
  border-color: var(--color-neutral-400);
  color: var(--color-neutral-50);
}

.trail-quick-stats {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: var(--space-4);
  padding: var(--space-6);
  background: var(--color-neutral-800);
  border-radius: var(--radius-xl);
  margin-bottom: var(--space-6);
}

@media (min-width: 768px) {
  .trail-quick-stats {
    grid-template-columns: repeat(5, 1fr);
  }
}

.quick-stat {
  display: flex;
  align-items: center;
  gap: var(--space-3);
}

.quick-stat svg {
  width: 24px;
  height: 24px;
  color: var(--color-primary-500);
}

.quick-stat .stat-value {
  display: block;
  font-family: var(--font-display);
  font-size: var(--text-lg);
  font-weight: 600;
  color: var(--color-neutral-50);
}

.quick-stat .stat-label {
  display: block;
  font-size: var(--text-xs);
  color: var(--color-neutral-500);
}

.condition-alert {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: var(--space-4) var(--space-5);
  border-radius: var(--radius-lg);
  margin-bottom: var(--space-6);
}

.condition-alert.condition-open {
  background: rgba(34, 197, 94, 0.1);
  border: 1px solid rgba(34, 197, 94, 0.3);
}

.condition-alert.condition-caution {
  background: rgba(234, 179, 8, 0.1);
  border: 1px solid rgba(234, 179, 8, 0.3);
}

.condition-alert.condition-closed {
  background: rgba(239, 68, 68, 0.1);
  border: 1px solid rgba(239, 68, 68, 0.3);
}

.alert-content {
  display: flex;
  align-items: center;
  gap: var(--space-3);
}

.alert-content svg {
  width: 24px;
  height: 24px;
  color: var(--color-success);
}

.alert-content strong {
  display: block;
  color: var(--color-neutral-50);
}

.alert-content span {
  font-size: var(--text-sm);
  color: var(--color-neutral-400);
}

.alert-date {
  font-size: var(--text-xs);
  color: var(--color-neutral-500);
}

.rating-summary {
  display: grid;
  gap: var(--space-6);
  padding: var(--space-6);
  background: var(--color-neutral-800);
  border-radius: var(--radius-xl);
}

@media (min-width: 768px) {
  .rating-summary {
    grid-template-columns: auto 1fr;
  }
}

.rating-big {
  text-align: center;
  padding-right: var(--space-8);
  border-right: 1px solid var(--color-neutral-700);
}

.rating-value {
  font-family: var(--font-display);
  font-size: var(--text-5xl);
  font-weight: 800;
  color: var(--color-neutral-50);
}

.rating-stars {
  color: var(--color-accent-400);
  font-size: var(--text-xl);
}

.rating-count {
  font-size: var(--text-sm);
  color: var(--color-neutral-500);
}

.rating-bars {
  display: flex;
  flex-direction: column;
  justify-content: center;
  gap: var(--space-2);
}

.rating-bar {
  display: flex;
  align-items: center;
  gap: var(--space-3);
  font-size: var(--text-sm);
  color: var(--color-neutral-400);
}

.rating-bar .bar {
  flex: 1;
  height: 8px;
  background: var(--color-neutral-700);
  border-radius: var(--radius-full);
  overflow: hidden;
}

.rating-bar .bar > div {
  height: 100%;
  background: var(--color-accent-500);
  border-radius: var(--radius-full);
}
</style>
```

---

## 5. MOBILE NAVIGATION (OFF-CANVAS)

```html
<div class="mobile-nav" data-state="closed">
  <div class="mobile-nav-backdrop"></div>
  <div class="mobile-nav-panel">
    <div class="mobile-nav-header">
      <a href="/" class="logo">
        <svg class="logo-icon"></svg>
        <span class="logo-text">MisterBike</span>
      </a>
      <button class="mobile-nav-close" aria-label="Close menu">
        <svg><!-- X icon --></svg>
      </button>
    </div>

    <nav class="mobile-nav-links">
      <a href="/trails" class="mobile-nav-link">
        <svg><!-- Map icon --></svg>
        Trails
      </a>
      <a href="/gear" class="mobile-nav-link">
        <svg><!-- Tool icon --></svg>
        Gear
      </a>
      <a href="/events" class="mobile-nav-link">
        <svg><!-- Calendar icon --></svg>
        Events
      </a>
      <a href="/community" class="mobile-nav-link">
        <svg><!-- Users icon --></svg>
        Community
      </a>
      <a href="/blog" class="mobile-nav-link">
        <svg><!-- FileText icon --></svg>
        Blog
      </a>
    </nav>

    <div class="mobile-nav-cta">
      <a href="/submit-trail" class="btn btn-primary btn-block">
        <svg><!-- Plus --></svg>
        Add a Trail
      </a>
    </div>

    <div class="mobile-nav-footer">
      <a href="/about">About</a>
      <a href="/contact">Contact</a>
      <a href="/privacy">Privacy</a>
    </div>
  </div>
</div>

<style>
.mobile-nav {
  position: fixed;
  inset: 0;
  z-index: 200;
  pointer-events: none;
}

.mobile-nav[data-state="open"] {
  pointer-events: auto;
}

.mobile-nav-backdrop {
  position: absolute;
  inset: 0;
  background: rgba(0, 0, 0, 0.5);
  opacity: 0;
  transition: opacity var(--transition-base);
}

.mobile-nav[data-state="open"] .mobile-nav-backdrop {
  opacity: 1;
}

.mobile-nav-panel {
  position: absolute;
  top: 0;
  right: 0;
  bottom: 0;
  width: 100%;
  max-width: 320px;
  background: var(--color-neutral-900);
  border-left: 1px solid var(--color-neutral-800);
  display: flex;
  flex-direction: column;
  transform: translateX(100%);
  transition: transform var(--transition-slow);
}

.mobile-nav[data-state="open"] .mobile-nav-panel {
  transform: translateX(0);
}

.mobile-nav-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: var(--space-4) var(--space-5);
  border-bottom: 1px solid var(--color-neutral-800);
}

.mobile-nav-close {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: transparent;
  border: none;
  color: var(--color-neutral-400);
  cursor: pointer;
}

.mobile-nav-links {
  flex: 1;
  padding: var(--space-4);
  overflow-y: auto;
}

.mobile-nav-link {
  display: flex;
  align-items: center;
  gap: var(--space-4);
  padding: var(--space-4);
  color: var(--color-neutral-200);
  text-decoration: none;
  font-size: var(--text-lg);
  font-weight: 500;
  border-radius: var(--radius-lg);
  transition: var(--transition-fast);
}

.mobile-nav-link:hover,
.mobile-nav-link.active {
  background: var(--color-neutral-800);
  color: var(--color-neutral-50);
}

.mobile-nav-link svg {
  width: 24px;
  height: 24px;
  color: var(--color-neutral-500);
}

.mobile-nav-cta {
  padding: var(--space-4) var(--space-5);
  border-top: 1px solid var(--color-neutral-800);
}

.btn-block {
  width: 100%;
  justify-content: center;
}

.mobile-nav-footer {
  display: flex;
  justify-content: center;
  gap: var(--space-6);
  padding: var(--space-4);
  border-top: 1px solid var(--color-neutral-800);
}

.mobile-nav-footer a {
  font-size: var(--text-sm);
  color: var(--color-neutral-500);
  text-decoration: none;
}

.mobile-nav-footer a:hover {
  color: var(--color-neutral-300);
}
</style>
```

---

## 6. FOOTER COMPONENT

```html
<footer class="site-footer">
  <div class="container">
    <!-- Main Footer -->
    <div class="footer-main">
      <div class="footer-brand">
        <a href="/" class="logo">
          <svg class="logo-icon"></svg>
          <span class="logo-text">MisterBike</span>
        </a>
        <p class="footer-tagline">
          Your ultimate resource for mountain bike trails, gear reviews,
          and connecting with fellow riders.
        </p>
        <div class="footer-social">
          <a href="#" aria-label="Instagram"><svg><!-- Instagram --></svg></a>
          <a href="#" aria-label="YouTube"><svg><!-- YouTube --></svg></a>
          <a href="#" aria-label="Strava"><svg><!-- Strava --></svg></a>
          <a href="#" aria-label="Twitter"><svg><!-- Twitter --></svg></a>
        </div>
      </div>

      <div class="footer-links">
        <div class="footer-column">
          <h4>Explore</h4>
          <a href="/trails">Trail Finder</a>
          <a href="/trails/map">Trail Map</a>
          <a href="/gear">Gear Reviews</a>
          <a href="/events">Events</a>
          <a href="/blog">Blog</a>
        </div>

        <div class="footer-column">
          <h4>Community</h4>
          <a href="/community">Forums</a>
          <a href="/submit-trail">Add a Trail</a>
          <a href="/submit-review">Write a Review</a>
          <a href="/report-condition">Report Conditions</a>
        </div>

        <div class="footer-column">
          <h4>Company</h4>
          <a href="/about">About Us</a>
          <a href="/contact">Contact</a>
          <a href="/advertise">Advertise</a>
          <a href="/careers">Careers</a>
        </div>

        <div class="footer-column">
          <h4>Legal</h4>
          <a href="/privacy">Privacy Policy</a>
          <a href="/terms">Terms of Service</a>
          <a href="/cookies">Cookie Policy</a>
        </div>
      </div>
    </div>

    <!-- Newsletter -->
    <div class="footer-newsletter">
      <div class="newsletter-content">
        <h3>Stay in the loop</h3>
        <p>Get weekly trail recommendations and gear deals.</p>
      </div>
      <form class="newsletter-form">
        <input type="email" placeholder="Enter your email" required>
        <button type="submit" class="btn btn-primary">Subscribe</button>
      </form>
    </div>

    <!-- Bottom -->
    <div class="footer-bottom">
      <p>© 2024 MisterBike. All rights reserved.</p>
      <p>Made with ❤️ for the MTB community</p>
    </div>
  </div>
</footer>

<style>
.site-footer {
  background: var(--color-neutral-900);
  border-top: 1px solid var(--color-neutral-800);
  padding: var(--space-16) 0 var(--space-8);
}

.footer-main {
  display: grid;
  gap: var(--space-12);
  margin-bottom: var(--space-12);
}

@media (min-width: 1024px) {
  .footer-main {
    grid-template-columns: 1fr 2fr;
  }
}

.footer-brand {
  max-width: 320px;
}

.footer-tagline {
  margin: var(--space-4) 0;
  font-size: var(--text-sm);
  color: var(--color-neutral-400);
  line-height: var(--leading-relaxed);
}

.footer-social {
  display: flex;
  gap: var(--space-3);
}

.footer-social a {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--color-neutral-800);
  border-radius: var(--radius-md);
  color: var(--color-neutral-400);
  transition: var(--transition-fast);
}

.footer-social a:hover {
  background: var(--color-primary-600);
  color: white;
}

.footer-social svg {
  width: 20px;
  height: 20px;
}

.footer-links {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: var(--space-8);
}

@media (min-width: 768px) {
  .footer-links {
    grid-template-columns: repeat(4, 1fr);
  }
}

.footer-column h4 {
  font-family: var(--font-display);
  font-size: var(--text-sm);
  font-weight: 600;
  color: var(--color-neutral-50);
  text-transform: uppercase;
  letter-spacing: 0.05em;
  margin-bottom: var(--space-4);
}

.footer-column a {
  display: block;
  font-size: var(--text-sm);
  color: var(--color-neutral-400);
  text-decoration: none;
  padding: var(--space-2) 0;
  transition: var(--transition-fast);
}

.footer-column a:hover {
  color: var(--color-neutral-50);
}

.footer-newsletter {
  display: flex;
  flex-direction: column;
  gap: var(--space-6);
  padding: var(--space-8);
  background: var(--color-neutral-800);
  border-radius: var(--radius-xl);
  margin-bottom: var(--space-12);
}

@media (min-width: 768px) {
  .footer-newsletter {
    flex-direction: row;
    justify-content: space-between;
    align-items: center;
  }
}

.newsletter-content h3 {
  font-family: var(--font-display);
  font-size: var(--text-xl);
  font-weight: 600;
  color: var(--color-neutral-50);
  margin-bottom: var(--space-1);
}

.newsletter-content p {
  font-size: var(--text-sm);
  color: var(--color-neutral-400);
}

.newsletter-form {
  display: flex;
  gap: var(--space-3);
  flex: 1;
  max-width: 400px;
}

.newsletter-form input {
  flex: 1;
  padding: var(--space-3) var(--space-4);
  background: var(--color-neutral-700);
  border: 1px solid var(--color-neutral-600);
  border-radius: var(--radius-md);
  font-size: var(--text-sm);
  color: var(--color-neutral-100);
  outline: none;
}

.newsletter-form input:focus {
  border-color: var(--color-primary-500);
}

.footer-bottom {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
  text-align: center;
  padding-top: var(--space-8);
  border-top: 1px solid var(--color-neutral-800);
  font-size: var(--text-sm);
  color: var(--color-neutral-500);
}

@media (min-width: 768px) {
  .footer-bottom {
    flex-direction: row;
    justify-content: space-between;
  }
}
</style>
```

---

## 7. JAVASCRIPT INTERACTIONS

```javascript
// main.js - Core interactions

// Header scroll effect
const header = document.querySelector('.site-header');
let lastScroll = 0;

window.addEventListener('scroll', () => {
  const currentScroll = window.pageYOffset;

  if (currentScroll > 50) {
    header.classList.add('scrolled');
  } else {
    header.classList.remove('scrolled');
  }

  lastScroll = currentScroll;
});

// Mobile navigation
const mobileNav = document.querySelector('.mobile-nav');
const mobileMenuToggle = document.querySelector('.mobile-menu-toggle');
const mobileNavClose = document.querySelector('.mobile-nav-close');
const mobileNavBackdrop = document.querySelector('.mobile-nav-backdrop');

function openMobileNav() {
  mobileNav.dataset.state = 'open';
  document.body.style.overflow = 'hidden';
}

function closeMobileNav() {
  mobileNav.dataset.state = 'closed';
  document.body.style.overflow = '';
}

mobileMenuToggle?.addEventListener('click', openMobileNav);
mobileNavClose?.addEventListener('click', closeMobileNav);
mobileNavBackdrop?.addEventListener('click', closeMobileNav);

// Escape key closes mobile nav
document.addEventListener('keydown', (e) => {
  if (e.key === 'Escape' && mobileNav?.dataset.state === 'open') {
    closeMobileNav();
  }
});

// Filter chips
const filterChips = document.querySelectorAll('.filter-chip');
filterChips.forEach(chip => {
  chip.addEventListener('click', () => {
    filterChips.forEach(c => c.classList.remove('active'));
    chip.classList.add('active');
  });
});

// Favorite button toggle
const favoriteButtons = document.querySelectorAll('.favorite-btn');
favoriteButtons.forEach(btn => {
  btn.addEventListener('click', (e) => {
    e.preventDefault();
    e.stopPropagation();
    btn.classList.toggle('active');
  });
});

// Intersection Observer for animations
const observerOptions = {
  threshold: 0.1,
  rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add('animate-in');
      observer.unobserve(entry.target);
    }
  });
}, observerOptions);

document.querySelectorAll('.animate-on-scroll').forEach(el => {
  observer.observe(el);
});

// Smooth scroll for anchor links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
  anchor.addEventListener('click', function (e) {
    e.preventDefault();
    const target = document.querySelector(this.getAttribute('href'));
    if (target) {
      target.scrollIntoView({
        behavior: 'smooth',
        block: 'start'
      });
    }
  });
});
```

---

## 8. KADENCE THEME CONFIGURATION

### 8.1 Kadence Customizer Settings

```json
{
  "global": {
    "typography": {
      "base_font": {
        "family": "Inter",
        "weight": "400"
      },
      "heading_font": {
        "family": "Plus Jakarta Sans",
        "weight": "700"
      }
    },
    "colors": {
      "palette": [
        "#22c55e",
        "#16a34a",
        "#f97316",
        "#0f172a",
        "#1e293b",
        "#334155",
        "#94a3b8",
        "#f8fafc",
        "#ffffff"
      ]
    },
    "content_width": 1280,
    "content_edge_spacing": "var(--container-padding-x)"
  },
  "header": {
    "sticky": true,
    "transparent": true,
    "transparent_background": "rgba(15, 23, 42, 0.8)"
  },
  "footer": {
    "background": "#0f172a"
  }
}
```

### 8.2 Required Child Theme Functions

```php
<?php
// functions.php for Kadence child theme

// Enqueue custom fonts
function misterbike_fonts() {
    wp_enqueue_style(
        'misterbike-fonts',
        'https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Plus+Jakarta+Sans:wght@600;700;800&family=JetBrains+Mono:wght@400;500&display=swap',
        array(),
        null
    );
}
add_action('wp_enqueue_scripts', 'misterbike_fonts');

// Enqueue custom styles
function misterbike_styles() {
    wp_enqueue_style(
        'misterbike-custom',
        get_stylesheet_directory_uri() . '/assets/css/custom.css',
        array('kadence'),
        '1.0.0'
    );
}
add_action('wp_enqueue_scripts', 'misterbike_styles', 20);

// Enqueue custom scripts
function misterbike_scripts() {
    wp_enqueue_script(
        'misterbike-main',
        get_stylesheet_directory_uri() . '/assets/js/main.js',
        array(),
        '1.0.0',
        true
    );
}
add_action('wp_enqueue_scripts', 'misterbike_scripts');

// Register custom post types (or use CPT UI plugin)
function misterbike_register_cpts() {
    // Trail CPT
    register_post_type('trail', array(
        'labels' => array(
            'name' => 'Trails',
            'singular_name' => 'Trail',
        ),
        'public' => true,
        'has_archive' => true,
        'rewrite' => array('slug' => 'trails'),
        'supports' => array('title', 'editor', 'thumbnail', 'excerpt', 'comments', 'revisions'),
        'menu_icon' => 'dashicons-location-alt',
        'show_in_rest' => true,
    ));

    // Gear CPT
    register_post_type('gear', array(
        'labels' => array(
            'name' => 'Gear',
            'singular_name' => 'Gear',
        ),
        'public' => true,
        'has_archive' => true,
        'rewrite' => array('slug' => 'gear'),
        'supports' => array('title', 'editor', 'thumbnail', 'excerpt', 'comments'),
        'menu_icon' => 'dashicons-admin-tools',
        'show_in_rest' => true,
    ));
}
add_action('init', 'misterbike_register_cpts');

// Register taxonomies
function misterbike_register_taxonomies() {
    // Trail Difficulty
    register_taxonomy('trail_difficulty', 'trail', array(
        'labels' => array(
            'name' => 'Difficulty',
            'singular_name' => 'Difficulty',
        ),
        'hierarchical' => true,
        'show_in_rest' => true,
        'rewrite' => array('slug' => 'difficulty'),
    ));

    // Trail Features
    register_taxonomy('trail_features', 'trail', array(
        'labels' => array(
            'name' => 'Features',
            'singular_name' => 'Feature',
        ),
        'hierarchical' => false,
        'show_in_rest' => true,
        'rewrite' => array('slug' => 'features'),
    ));

    // Trail Region
    register_taxonomy('trail_region', 'trail', array(
        'labels' => array(
            'name' => 'Regions',
            'singular_name' => 'Region',
        ),
        'hierarchical' => true,
        'show_in_rest' => true,
        'rewrite' => array('slug' => 'region'),
    ));

    // Gear Category
    register_taxonomy('gear_category', 'gear', array(
        'labels' => array(
            'name' => 'Categories',
            'singular_name' => 'Category',
        ),
        'hierarchical' => true,
        'show_in_rest' => true,
        'rewrite' => array('slug' => 'gear-category'),
    ));

    // Gear Brand
    register_taxonomy('gear_brand', 'gear', array(
        'labels' => array(
            'name' => 'Brands',
            'singular_name' => 'Brand',
        ),
        'hierarchical' => false,
        'show_in_rest' => true,
        'rewrite' => array('slug' => 'brand'),
    ));
}
add_action('init', 'misterbike_register_taxonomies');

// Add Lucide Icons via CDN
function misterbike_add_lucide() {
    echo '<script src="https://unpkg.com/lucide@latest"></script>';
    echo '<script>lucide.createIcons();</script>';
}
add_action('wp_footer', 'misterbike_add_lucide');

// Custom image sizes
function misterbike_image_sizes() {
    add_image_size('trail-card', 600, 375, true);      // 16:10
    add_image_size('trail-hero', 1920, 800, true);
    add_image_size('gear-thumb', 400, 300, true);      // 4:3
    add_image_size('gear-gallery', 800, 600, true);
}
add_action('after_setup_theme', 'misterbike_image_sizes');
```

---

## 9. PERFORMANCE OPTIMIZATION

### 9.1 WP Rocket Settings

```
- Enable page caching
- Enable browser caching
- Enable GZIP compression
- Minify CSS files
- Combine CSS files (careful with Kadence)
- Minify JavaScript
- Defer JavaScript loading
- Lazy load images
- Lazy load iframes
- Add missing image dimensions
- Preload fonts (Plus Jakarta Sans, Inter)
- Enable CDN (if applicable)
- Database optimization (weekly)
```

### 9.2 Perfmatters Settings

```
- Disable emojis
- Disable embeds
- Disable XML-RPC
- Remove query strings
- Disable dashicons (for non-admins)
- Lazy load images
- Add missing image dimensions
- Preconnect: fonts.googleapis.com, fonts.gstatic.com
- DNS prefetch: maps.googleapis.com (if using maps)
```

### 9.3 Image Optimization

```
- Use WebP format with JPEG fallback
- Serve responsive images (srcset)
- Use ShortPixel or Imagify for compression
- Set up Cloudflare for CDN + image optimization
```

---

## 10. SEO STRUCTURE

### 10.1 RankMath Settings

```
Schema Types:
- Trails: LocalBusiness or Place schema
- Gear: Product schema with Review
- Blog: Article schema

Sitemap:
- Include trails, gear, events
- Exclude author archives
- Image sitemap enabled

Local SEO:
- Configure for multi-location (trail regions)
```

### 10.2 URL Structure

```
/                           → Homepage
/trails/                    → Trail archive
/trails/[trail-slug]/       → Single trail
/trails/region/[region]/    → Trails by region
/trails/difficulty/[level]/ → Trails by difficulty
/gear/                      → Gear archive
/gear/[product-slug]/       → Single gear review
/gear/category/[category]/  → Gear by category
/events/                    → Events calendar
/blog/                      → Blog archive
/blog/[post-slug]/          → Single blog post
```

---

## 11. IMPLEMENTATION CHECKLIST

### Phase 1: Foundation
- [ ] Install WordPress 6.4+
- [ ] Install Kadence theme + child theme
- [ ] Configure design system (colors, fonts, spacing)
- [ ] Set up custom CSS file with all variables
- [ ] Create header component
- [ ] Create footer component
- [ ] Create mobile navigation
- [ ] Build homepage hero section
- [ ] Install ACF Pro
- [ ] Install CPT UI
- [ ] Register Trail CPT + taxonomies
- [ ] Register Gear CPT + taxonomies
- [ ] Configure RankMath SEO
- [ ] Set up WP Rocket

### Phase 2: Trail System
- [ ] Create ACF field groups for trails
- [ ] Build trail card component
- [ ] Build trail archive page template
- [ ] Build trail single page template
- [ ] Implement trail filtering (FacetWP)
- [ ] Add trail map integration (Mapbox)
- [ ] Create trail submission form
- [ ] Add trail condition reporting

### Phase 3: Gear System
- [ ] Create ACF field groups for gear
- [ ] Build gear card component
- [ ] Build gear archive page template
- [ ] Build gear single page template
- [ ] Implement gear comparison tool
- [ ] Add user reviews (Site Reviews)

### Phase 4: Community & Content
- [ ] Install The Events Calendar
- [ ] Style events to match design
- [ ] Create blog templates
- [ ] Set up newsletter (Mailchimp/ConvertKit)
- [ ] Add social sharing

### Phase 5: Polish & Launch
- [ ] Performance optimization audit
- [ ] Mobile testing (all breakpoints)
- [ ] Accessibility audit (WCAG 2.1 AA)
- [ ] Cross-browser testing
- [ ] SEO audit
- [ ] Launch!

---

## 12. ASSETS NEEDED

### Images
- Hero video/image (MTB action shot, 1920x1080 minimum)
- Default trail placeholder (600x375)
- Default gear placeholder (400x300)
- Logo SVG (icon + wordmark)
- Favicon set (16x16, 32x32, 180x180, 512x512)
- Social share images (1200x630)

### Icons (Lucide)
```
map-pin, route, mountain, clock, trending-up, trending-down,
star, heart, share-2, navigation, search, menu, x,
chevron-down, chevron-right, arrow-right, plus,
check, check-circle, alert-triangle, x-circle,
image, calendar, users, file-text, tool, settings
```

### Fonts (Google Fonts - Self-hosted recommended)
- Plus Jakarta Sans: 600, 700, 800
- Inter: 400, 500, 600, 700
- JetBrains Mono: 400, 500

---

*This specification is designed to be fed directly to a development copilot for implementation. Each component includes complete HTML structure and CSS styling. The design follows modern best practices with mobile-first responsive design, accessibility considerations, and performance optimization.*
