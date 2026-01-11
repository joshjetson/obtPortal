# OBT Portal

**Oral Bible Translation Project Management System**

A web application for Faith Comes By Hearing (FCBH) to manage oral Bible translation projects, track expenses, collect prayer requests, and share impact stories from field partners worldwide.

---

## Table of Contents

- [Overview](#overview)
- [User Roles](#user-roles)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Architecture](#architecture)
- [Test Users](#test-users)
- [Commands](#commands)

---

## Overview

OBT Portal enables FCBH to coordinate with Field Partner Representatives (FPRs) managing oral Bible translation projects across the globe. The system provides:

- **Project Tracking** - Monitor translation projects by year with funding and expense tracking
- **Expense Management** - FPRs submit expenses, PSS staff review and approve
- **Prayer Requests** - Field partners share prayer needs with supporting staff
- **Impact Stories** - Capture and share testimonials from the field

---

## User Roles

| Role | Description |
|------|-------------|
| **Admin** | System administration, user management |
| **PSS** | Project Support Specialist - FCBH staff who review submissions |
| **FPR** | Field Partner Representative - Submit expenses, prayers, stories |

---

## Tech Stack

| Layer | Technology |
|-------|------------|
| Backend | Grails 6.2.3, Spring Security Core 6.0.0 |
| Frontend | GSP, HTMX, Tailwind CSS |
| Database | H2 (dev), PostgreSQL (prod) |
| Build | Gradle, npm |

---

## Getting Started

### Prerequisites

- Java 11+
- Node.js 16+

### Setup

```bash
# Install frontend dependencies
npm install

# Build Tailwind CSS
npm run build:css

# Run the application
./gradlew bootRun
```

The application will be available at `http://localhost:8080`

---

## Project Structure

```
grails-app/
├── controllers/
│   └── com/obtPortal/
│       ├── UniversalController.groovy   # Single rendering endpoint
│       ├── LoginController.groovy       # Authentication
│       └── UserManagementController.groovy
├── domain/
│   └── com/obtPortal/
│       ├── User.groovy
│       ├── Role.groovy
│       ├── Organization.groovy
│       ├── Project.groovy
│       ├── ProjectYear.groovy
│       ├── Expense.groovy
│       ├── PrayerRequest.groovy
│       └── ImpactStory.groovy
├── services/
│   └── com/obtPortal/
│       ├── UniversalDataService.groovy  # Generic CRUD operations
│       └── BootstrapService.groovy      # Seed data
├── views/
│   ├── layouts/                         # Page layouts
│   ├── components/                      # Reusable GSP components
│   ├── fpr/                             # FPR role views
│   ├── pss/                             # PSS role views
│   └── admin/                           # Admin role views
└── conf/
    ├── application.yml                  # App configuration
    └── application.groovy               # Security configuration
```

---

## Architecture

### Declarative Rendering

The backend is **frontend-agnostic**. A single controller (`UniversalController`) handles all rendering. The frontend declares what data it needs via URL parameters.

**Request a full page:**
```
/universal/show?view=/fpr/dashboard&data[user]=currentUser
```

**Request a fragment (HTMX):**
```
/universal/show?template=/fpr/projectInfo&data[project]=get:Project:projectId
```

### Data Instructions

| Instruction | Example | Result |
|-------------|---------|--------|
| `currentUser` | `data[user]=currentUser` | Logged-in user |
| `list:Domain` | `data[projects]=list:Project` | All records |
| `get:Domain:param` | `data[project]=get:Project:projectId` | Single record |
| `count:Domain` | `data[total]=count:Expense` | Count |
| `service:method` | `data[stats]=service:getStats` | Custom method |

### Adding Features

New features require **no backend changes**. Simply:

1. Create a GSP view/template in `/views/`
2. Link to it with the appropriate data parameters

```gsp
<a href="/universal/show?view=/fpr/expenses&data[expenses]=list:Expense">
    View Expenses
</a>
```

---

## Test Users

| Username | Password | Role |
|----------|----------|------|
| admin | admin123 | Admin |
| pss | pss123 | PSS |
| fpr | fpr123 | FPR |
| john | john123 | FPR |
| sarah | sarah123 | FPR |

---

## Commands

```bash
# Start application
./gradlew bootRun

# Build Tailwind CSS
npm run build:css

# Build Tailwind CSS (watch mode)
npm run build:css -- --watch

# Run tests
./gradlew test
```

---
