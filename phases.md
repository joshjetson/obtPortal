# OBT Portal - Development Phases

## Instructions

### Philosophy

**The backend is complete.** You should rarely need to modify `UniversalController`, `UniversalDataService`, or `UrlMappings`. All new features are built by:

1. Creating GSP views/templates in `/grails-app/views/`
2. Declaring what data you need via URL parameters
3. Using HTMX for dynamic interactions

The frontend tells the backend what it needs. The backend is generic and serves any view with any data.

---

### Rendering

**Full page** (browser navigation, links):
```
/universal/show?view=/fpr/projects&data[projects]=list:Project&data[user]=currentUser
```

**Fragment** (HTMX request, partial update):
```
/universal/show?template=/fpr/projectInfo&data[project]=get:Project:projectId
```

| Parameter | Use |
|-----------|-----|
| `view` | Full page GSP (non-HTMX) |
| `template` | Fragment GSP (HTMX only) |

---

### Data Instructions

Use `data[key]=instruction` to populate the model:

| Instruction | Example | Model Result |
|-------------|---------|--------------|
| `currentUser` | `data[user]=currentUser` | Logged-in User object |
| `list:Domain` | `data[projects]=list:Project` | All Project records |
| `get:Domain:param` | `data[project]=get:Project:projectId` | Single record by param |
| `count:Domain` | `data[total]=count:Expense` | Integer count |
| `service:method` | `data[stats]=service:getStats` | Custom service method |

---

### CRUD Operations

**Create:**
```gsp
<form hx-post="/universal/save"
      hx-vals='{"domainName": "Expense", "template": "/expenses/list", "data[expenses]": "list:Expense"}'>
    <input name="amount" type="number"/>
    <input name="description" type="text"/>
    <button type="submit">Save</button>
</form>
```

**Update:**
```gsp
<form hx-post="/universal/update/${expense.id}"
      hx-vals='{"domainName": "Expense", "template": "/expenses/detail", "data[expense]": "get:Expense:id"}'>
    <input name="amount" value="${expense.amount}"/>
    <button type="submit">Update</button>
</form>
```

**Delete:**
```gsp
<button hx-delete="/universal/delete/${expense.id}"
        hx-vals='{"domainName": "Expense"}'
        hx-target="#expense-row-${expense.id}"
        hx-swap="outerHTML">
    Delete
</button>
```

---

### Example: Adding a New Feature

**Task:** Add an expenses list page for FPR users.

**Step 1:** Create the view `/views/fpr/expenses.gsp`
```gsp
<!doctype html>
<html>
<head>
    <meta name="layout" content="dashboard"/>
    <title>My Expenses</title>
</head>
<body>
    <h1>My Expenses</h1>
    <g:each in="${expenses}" var="expense">
        <div>${expense.description} - \$${expense.amount}</div>
    </g:each>
</body>
</html>
```

**Step 2:** Link to it (no backend changes needed)
```gsp
<a href="/universal/show?view=/fpr/expenses&data[expenses]=list:Expense">
    View Expenses
</a>
```

**Done.** No controller changes. No UrlMappings changes. The backend already handles it.

---

### Example: HTMX Fragment Update

**Task:** Load project details when dropdown changes.

```gsp
<select name="projectId"
        hx-get="/universal/show"
        hx-target="#project-details"
        hx-include="[name='projectId']"
        hx-vals='{"template": "/fpr/projectInfo", "data[project]": "get:Project:projectId"}'>
    <option value="">Select...</option>
    <g:each in="${projects}" var="p">
        <option value="${p.id}">${p.title}</option>
    </g:each>
</select>

<div id="project-details">
    <!-- Fragment loads here -->
</div>
```

---

### When to Modify Backend

Rarely. Only if you need:

1. **Filtered queries** (e.g., expenses by status) → Add method to `UniversalDataService`, call via `service:methodName`
2. **Complex business logic** → Add method to `UniversalDataService`
3. **New domain relationships** → Add to domain classes

You should **never** need to modify `UniversalController` or `UrlMappings` for new features.

---

## Phase 1: Foundation (Complete)

### 1.1 Project Setup
- [x] Create Grails 6.2.3 app (`grails create-app`)
- [x] Database setup (H2 for dev, PostgreSQL for prod)
- [x] HTMX + Tailwind assets (npm-based build process)
- [x] Main layout with PWA meta tags and loading indicator

### 1.2 Spring Security Setup
- [x] Generate domains via `s2-quickstart com.obtPortal User Role`
- [x] Add `spring-security-core:6.0.0` to build.gradle
- [x] Add `async:5.0.0` plugin (required dependency)
- [x] Configure `resources.groovy` with BCryptPasswordEncoder
- [x] Configure `application.groovy` with security rules
- [x] Use `InterceptUrlMap` security config type
- [x] All routes require authentication except `/login/**`, `/logout/**`, `/assets/**`

### 1.3 Controllers & Services
- [x] `UniversalDataService` - generic CRUD operations
- [x] `UniversalController` - declarative rendering endpoint
- [x] `LoginController` - auth handoff
- [x] `UserManagementController` - admin user management
- [x] `BootstrapService` - user/role seeding with proper password encoding

### 1.4 Bootstrap Data
- [x] Roles: `ROLE_ADMIN`, `ROLE_USER`, `ROLE_PSS`, `ROLE_FPR`
- [x] Default users:
  - `admin` / `admin123` (ROLE_ADMIN, ROLE_USER)
  - `pss` / `pss123` (ROLE_USER, ROLE_PSS)
  - `fpr` / `fpr123` (ROLE_USER, ROLE_FPR)

### 1.5 Frontend Infrastructure (Complete)
- [x] npm-based Tailwind build process
- [x] HTMX setup with loading indicator
- [x] PWA-ready layouts (main.gsp, login.gsp)
- [x] Touch-friendly sizing (44px min targets)

---

## User Roles & Navigation

### Three User Types
1. **Admin** - System administration
2. **Project Support Specialist (PSS)** - FCBH staff, reviews submitted reports
3. **Field Partner Representative (FPR)** - Submits expenses, prayer requests, impact stories

### Role-Based Left Navigation

**FPR Navigation:**
- Dashboard
- Projects
- My Account

**PSS Navigation:** (TBD)

**Admin Navigation:** (TBD)

---

## Phase 2: Core Domains (Complete)

### 2.1 Domains Created

- [x] **Organization** - `name`
- [x] **Project** - `title`, `organization`, `startDate`, `fieldPartnerRep`
- [x] **ProjectYear** - `project`, `yearNumber`, `startDate`, `endDate`, `totalFunding`
  - Includes calculated fields: `getTotalSpent()`, `getRemainingBalance()`, `getPercentSpent()`
- [x] **Expense** - `project`, `projectYear`, `amount`, `description`, `dateSubmitted`, `submittedBy`, `status`
- [x] **PrayerRequest** - `project`, `request`, `dateSubmitted`, `submittedBy`
- [x] **ImpactStory** - `project`, `title`, `story`, `dateSubmitted`, `submittedBy`
- [x] **ExpenseStatus** enum - `PENDING`, `APPROVED`, `REJECTED`

### 2.2 Bootstrap Test Data
- 2 Organizations (Bible Translation Partners, Global Scripture Access)
- 2 Projects with ProjectYears assigned to FPR user
- Sample expenses (approved + pending)
- Sample prayer requests
- Sample impact stories

---

## Phase 3: FPR Dashboard

### 3.1 Dashboard Layout

```
┌─────────────────────────────────────────────────────────┐
│ Hello <FPR Name>, review the project:                   │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ [Project Dropdown ▼]                                │ │
│ └─────────────────────────────────────────────────────┘ │
├─────────────────────────────────────────────────────────┤
│                                                         │
│              <Project Title>                            │
│            <Organization Name>                          │
│                                                         │
│     Year 1 Funds Spent [ⓘ tooltip: dates]              │
│                                                         │
│    ◀─────────────────────────────────────────────▶     │
│                                                         │
│              ┌─────────────┐                            │
│             ╱               ╲                           │
│            │      45%       │    (Donut Chart)         │
│             ╲               ╱                           │
│              └─────────────┘                            │
│                                                         │
│     ● $754 spent of $1690 total funding (clickable)    │
│     ● $937 remaining balance (clickable)               │
│                                                         │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────┐       │
│  │   Report    │ │   Request   │ │    Share    │       │
│  │   Expense   │ │   Prayer    │ │  Good News  │       │
│  └─────────────┘ └─────────────┘ └─────────────┘       │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

### 3.2 Dashboard Components

- [ ] Project selector dropdown (shows FPR's assigned projects)
- [ ] Project info header (title, organization)
- [ ] Year indicator with info tooltip (shows exact dates)
- [ ] Donut pie chart (funds spent vs remaining)
  - Percentage in center
  - Legend below with clickable amounts
- [ ] Year navigation arrows (left/right to scroll through years)
- [ ] Three action buttons:
  - Report Expense → expense form
  - Request Prayer → prayer form
  - Share Good News → impact story form

### 3.3 Views to Create

```
views/universal/
├── fpr/
│   ├── dashboard.gsp           # FPR dashboard shell
│   ├── _projectSelector.gsp    # Project dropdown fragment
│   ├── _projectInfo.gsp        # Project info + donut chart fragment
│   └── _actionButtons.gsp      # Three action buttons fragment
├── expenses/
│   ├── _list.gsp               # Expense ledger list
│   ├── _form.gsp               # Report expense form
│   └── _detail.gsp             # Single expense detail
├── prayers/
│   ├── _list.gsp               # Prayer requests list
│   └── _form.gsp               # Request prayer form
├── stories/
│   ├── _list.gsp               # Impact stories list
│   └── _form.gsp               # Share good news form
└── projects/
    ├── _list.gsp               # Projects list (ledger view)
    └── _detail.gsp             # Full project detail/ledger
```

---

## Phase 4: PSS Features

- [ ] PSS Dashboard
- [ ] Review submitted expenses
- [ ] Approve/reject workflow
- [ ] View prayer requests
- [ ] View impact stories

---

## Phase 5: Admin Features

- [ ] User management
- [ ] Project management
- [ ] Organization management
- [ ] Role assignment

---

## Phase 6: Polish

- [ ] PWA manifest and service worker
- [ ] Offline support
- [ ] Push notifications
- [ ] Performance optimization

---

## Frontend Component Architecture

### PWA Compatibility
**All views must be mobile and desktop compatible.** This is a Progressive Web App - every component, view, and layout must be responsive and touch-friendly. Design mobile-first, then scale up to desktop.

### Reusable Component Philosophy
Components should be **reusable across different views** - similar to React/Angular component patterns. The backend sends data, the frontend renders it using composable, declarative components. A component should not be tied to a specific page or domain.

### Component Library (`/views/components/`)

**Layout Components:**
- `_card.gsp` - Main card wrapper (white bg, shadow, rounded)
- `_pageHeader.gsp` - Page title + subtitle
- `_sectionHeader.gsp` - Section title within a page

**Navigation Components:**
- `_leftNav.gsp` - Role-based left sidebar navigation
- `_breadcrumb.gsp` - Breadcrumb trail

**Form Components:**
- `_input.gsp` - Text input with label
- `_select.gsp` - Dropdown select with label
- `_textarea.gsp` - Textarea with label
- `_button.gsp` - Action button (primary, secondary, danger variants)
- `_formActions.gsp` - Form submit/cancel button row

**Data Display Components:**
- `_donutChart.gsp` - Donut pie chart (reusable for any percentage display)
- `_legend.gsp` - Chart legend with clickable items
- `_tooltip.gsp` - Info tooltip on hover
- `_badge.gsp` - Status badge (pending, approved, rejected)
- `_emptyState.gsp` - "No data" placeholder

**List Components:**
- `_listItem.gsp` - Single list row (clickable)
- `_listHeader.gsp` - List column headers

**Feedback Components:**
- `_toast.gsp` - Success/error toast notification
- `_loadingSpinner.gsp` - Loading indicator
- `_modal.gsp` - Modal dialog wrapper

### Component Usage Pattern

Components receive data via GSP model and render declaratively:

```gsp
<!-- Using card component -->
<g:render template="/components/card" model="[title: 'Project Info', subtitle: org.name]">
    <g:render template="/components/donutChart" model="[
        percentage: percentSpent,
        spent: totalSpent,
        total: totalFunding,
        remaining: remainingBalance
    ]"/>
</g:render>

<!-- Using button component -->
<g:render template="/components/button" model="[
    label: 'Report Expense',
    variant: 'primary',
    hxGet: '/universal/render?template=expenses/form',
    hxTarget: '#content'
]"/>
```

### Mobile-First Breakpoints
- **Mobile:** < 640px (default styles)
- **Tablet:** sm: 640px+
- **Desktop:** lg: 1024px+

---

## Commands Reference

```bash
# Start development
./gradlew bootRun

# Build Tailwind CSS (watch mode)
npm run build:css

# Build Tailwind CSS (production)
npm run build:css:prod

# Run tests
./gradlew test
```
