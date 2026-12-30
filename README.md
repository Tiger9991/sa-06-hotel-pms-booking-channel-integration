# Hotel Property Management System (PMS) & Channel Manager API Spec

> **Category:** System & Business Analysis (CBAP® / BPMN 2.0 / SQL / UAT)  
> **Summary:** Functional specification covering room inventory synchronization, overbooking prevention, folio settlement, housekeeping states, and OTA webhooks.

## Architecture & Process Flow (BPMN 2.0 / State Flow)

```mermaid
flowchart LR
  A["OTA Booking Webhook"] --> B["Inventory Availability Lock"]
  B --> C["Guest Reservation & Rate Plan"]
  C --> D["Check-In / Room Assignment / POS Folio"]
  D --> E["Night Audit & Check-Out Settlement"]
```

## Repository Structure
- `docs/BRD_FRD_Specification.md` — Business & functional requirements, stakeholder scope, NFRs, and acceptance criteria
- `docs/RTM_Traceability_Matrix.csv` — Requirement-to-UAT test case traceability matrix
- `sql/schema.sql` — Relational data model & integrity constraints

## Key Requirements Snapshot

| Req ID | Requirement | Priority | UAT Reference |
|---|---|---|---|
| `PMS-FR-01` | Synchronize room availability deltas to OTA channels within 15 seconds | High | `UAT-PM-01` |
| `PMS-FR-02` | Generate automated Night Audit balance report with zero unposted folio charges | Critical | `UAT-PM-04` |

---

**Author:** Mohamed Shams Marghany, CBAP®  
**Focus:** Senior System & Business Analyst | Software Project Manager | Solution Architect | BI & Data Engineering  
**Contact:** shamseye@gmail.com | [LinkedIn](https://www.linkedin.com/in/mohamed-shams-pm/)
