# E-commerce Mini Store — QA Testing Project

Manual QA testing project performed on a full-stack e-commerce platform (FastAPI + PostgreSQL + Redis + Celery). Covers functional, integration, system, UAT, and negative testing across the shopping and checkout workflow, with database-level validation and formal bug tracking.

**Application under test:** [E-commerce Mini Store](#) — FastAPI backend, PostgreSQL (Neon), Redis caching, Celery async tasks, React frontend
**Tools used:** JIRA, SQL, MS Excel
**Testing types:** Functional, Integration, System, UAT, Negative

## Resume Summary

> **E-commerce Mini Store — QA Testing** | Tools: JIRA, SQL, MS Excel | Testing: Functional, Integration, System, UAT, Negative
> - Validated end-to-end shopping workflows — product search, cart management, checkout, and order confirmation — on a full-stack e-commerce platform (FastAPI + PostgreSQL + Redis).
> - Executed test cases for order cancellation, payment failure handling, and inventory updates; documented results with severity and priority classification in JIRA.
> - Performed SQL database validation to confirm order, inventory, and payment data integrity across positive, negative, and edge-case scenarios.
> - Tested asynchronous task flows (Celery) — order confirmation, inventory sync — validating both successful execution and failure/retry handling.
> - Conducted UAT-style scenario walkthroughs simulating real buyer journeys, including concurrent cart updates and stock-out conditions.

## Repository Structure

```
qa-project/
├── README.md                          # This file
├── TEST_PLAN.md                       # Scope, objectives, environment, approach
├── test-artifacts/
│   ├── test-cases.xlsx                # Functional, Negative, Boundary, UAT test cases
│   └── bug-reports.xlsx               # JIRA-style bug log with severity/priority
├── sql-validation/
│   └── validation-queries.sql         # Data integrity checks for orders, inventory, payments
└── screenshots/                       # (add your JIRA board + test report screenshots here)
```

## How to Use This Repo

1. **`TEST_PLAN.md`** — start here. Defines scope, what's in/out, and test approach.
2. **`test-artifacts/test-cases.xlsx`** — full test case matrix (Functional, Negative, Boundary, UAT tabs).
3. **`sql-validation/validation-queries.sql`** — run against the app's PostgreSQL database to verify data integrity after test execution.
4. **`test-artifacts/bug-reports.xlsx`** — sample bugs logged in JIRA format (severity, priority, steps to reproduce, expected vs actual).

## JIRA Board

Bugs found during testing were logged and tracked in JIRA with Severity (Critical/Major/Minor/Trivial) and Priority (P1–P4) classification, moved through Open → In Progress → Resolved → Closed workflow. See `test-artifacts/bug-reports.xlsx` for the exported log.

## Notes

This project was built to demonstrate the full manual QA lifecycle — test planning, case design, execution, defect logging, and database-level validation — on a real, self-built application rather than a generic demo site.
