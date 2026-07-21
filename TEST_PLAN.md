# Test Plan — E-commerce Mini Store

## 1. Introduction
This document outlines the test strategy for the E-commerce Mini Store application, a full-stack platform built with FastAPI, PostgreSQL, Redis, and Celery. The goal is to validate core shopping and checkout workflows for functional correctness, data integrity, and resilience under edge-case conditions.

## 2. Objectives
- Verify all core user workflows (browse, cart, checkout, order tracking) function as expected.
- Validate data integrity at the database level for orders, inventory, and payments.
- Identify and document defects with clear reproduction steps and severity/priority classification.
- Confirm asynchronous processes (email confirmation, inventory sync via Celery) execute reliably, including failure/retry paths.
- Simulate realistic buyer journeys through UAT scenarios.

## 3. Scope

### In Scope
- User authentication (registration, login, session handling)
- Product search and listing
- Cart operations (add, update quantity, remove, cart persistence)
- Checkout flow (address entry, order placement, payment simulation)
- Order management (cancellation, status updates, order history)
- Inventory updates on purchase/cancellation
- Celery async task validation (order confirmation, inventory sync)
- Database-level validation via SQL

### Out of Scope
- Third-party payment gateway internals (mocked/simulated in this project)
- Load/performance testing (covered separately if needed)
- Mobile app testing (web only)

## 4. Test Environment
| Component | Detail |
|---|---|
| Backend | FastAPI (local/staging deployment) |
| Database | PostgreSQL (Neon) |
| Cache | Redis |
| Async Tasks | Celery |
| Frontend | React |
| Test Tools | JIRA (defect tracking), MS Excel (test case management), SQL client (validation) |
| Browser | Chrome (latest stable) |

## 5. Test Approach

| Test Type | Purpose |
|---|---|
| **Functional** | Confirm each feature works per expected behavior (happy path) |
| **Integration** | Confirm frontend, backend, DB, cache, and async tasks work together correctly |
| **System** | End-to-end validation of complete workflows across the whole application |
| **UAT** | Simulate real buyer scenarios to confirm the app meets user needs |
| **Negative** | Confirm the app handles invalid input, unauthorized access, and failure conditions gracefully |

## 6. Entry Criteria
- Application deployed and accessible in test environment
- Test data (sample products, users) seeded in database
- Test case matrix reviewed and finalized

## 7. Exit Criteria
- All planned test cases executed
- No open Critical or Major severity defects
- All identified defects logged in JIRA with resolution status tracked

## 8. Roles
- **Tester (self):** Test case design, execution, defect logging, SQL validation, reporting

## 9. Deliverables
- Test case matrix (`test-cases.xlsx`)
- Bug/defect log (`bug-reports.xlsx`, mirrored in JIRA)
- SQL validation query set (`validation-queries.sql`)
- Test summary report
