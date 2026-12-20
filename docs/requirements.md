# RetailOps — Software Requirements Specification

| Document | Baseline | Date | Repository milestone |
|---|---|---|---|
| RETAILOPS-SRS-001 | 1.4 | December 20, 2026 | Version I — PostgreSQL Inventory Foundation |

RetailOps is an inventory and operations system for one retailer with multiple stores. Store teams need to know what they can sell, where to find each batch, who authorized a transfer, and how a delivery difference was settled. This specification defines the target application. **Version I** is the first database milestone.

**Version I evidence.** Twelve PostgreSQL migrations define the product catalog, stores and locations, employees and accounts, inventory balances, batches, operation headers and movement lines. In a manual replenishment test, one bottle moved from the backstore to the sales floor. Location counts changed from 20/20 to 19/21 and the practice batch changed from 5/0 to 4/1. A rollback restored the 20/20 location balances. The test used SQL statements inside a transaction. Automated posting, permissions, approvals, dashboards and date alerts are subsequent implementation work.

[Project overview](../README.md) · [SQL migrations](../database/) · [Inventory rules](#12-inventory-management) · [Acceptance criteria](#19-acceptance-criteria) · [Release decisions](#20-release-decisions)

---

## 1. Introduction

### 1.1 Purpose

This specification defines observable behavior, access boundaries and acceptance criteria for RetailOps. Functional requirements use FR identifiers, quality and platform requirements use NFR identifiers, and the use cases and acceptance scenarios retain stable IDs across revisions.

### 1.2 Operating context

Staff record deliveries, sales and stock movements at a store. Managers reconcile exceptions and authorize stock corrections. Central Operations oversees transfers across stores, while HR manages employment information. A dated product can have multiple batches at one location, and a batch can be split across locations. These distinctions determine how stock is counted and who may act on it.

### 1.3 System Scope

RetailOps will support **one retail company operating multiple stores**.

The system will provide centralized management of company operations while restricting users' access according to their roles and store assignments.

The system will support:

1. Store management
2. Supplier management
3. Product management
4. Employee management
5. User account management
6. Role-based access control
7. Supplier deliveries
8. Store-to-store inventory transfers
9. Multi-level transfer approvals
10. Shipment receiving
11. Delivery discrepancy reporting
12. Inventory tracking
13. Inventory adjustments
14. Operational dashboards
15. Audit logging
16. Sales-floor and backstore stock tracking, shelf replenishment, and recording units sold
17. Batch tracking, expiration and best-before alerts, shelf inspections and authorized removals
18. First-expired, first-out (FEFO) replenishment recommendations

The initial application will be accessible through a web browser on desktop and mobile devices.

### 1.4 Out-of-Scope Features

The following features are not required for the target application:

- Native Android applications
- Native iOS applications
- Payroll processing
- Employee scheduling
- Customer-facing e-commerce
- Online payment processing
- Advanced financial accounting
- Artificial intelligence
- Demand forecasting
- Multi-company SaaS functionality
- Integration with external enterprise systems

---

## 2. Software Platform and Technology Requirements

### 2.1 Application Type

RetailOps shall be developed as a full-stack web application.

It shall have three principal components:

1. Frontend application
2. Backend application
3. Relational database

The frontend shall communicate with the backend through HTTP-based APIs.

The backend shall manage business logic, authorization, validation, and database operations.

### 2.2 Implementation baseline

PostgreSQL and versioned SQL migrations underpin Version I. The following selections guide implementation of the web application.

| Component | Technology |
|---|---|
| Frontend | React |
| Frontend Language | TypeScript |
| Build Tool | Vite |
| Styling | Tailwind CSS |
| UI Components | shadcn/ui |
| Backend | ASP.NET Core Web API |
| Backend Language | C# |
| ORM | Entity Framework Core |
| Database | PostgreSQL |
| Authentication | ASP.NET Core Identity |
| Backend Testing | xUnit |
| Browser Testing | Playwright |
| Version Control | Git |
| Repository Hosting | GitHub |
| Continuous Integration | GitHub Actions |
| Development Environment | VS Code or compatible IDE |
| Containerization | Docker is optional for local development |

The project shall not require paid software or hosting services for local development.

### 2.3 Platform Requirements

**NFR-001:** The application shall be accessible through modern desktop web browsers.

**NFR-002:** The application shall provide a responsive interface for smartphones and tablets.

**NFR-003:** The application shall support common desktop and mobile screen sizes.

**NFR-004:** The interface shall use consistent navigation, forms, buttons, tables, and feedback messages.

**NFR-005:** Progressive Web App installation and offline operation are outside the target release.

**NFR-006:** Native mobile applications are not required for the target application.

---

## 3. Organizational Structure and User Roles

### 3.1 Organizational Model

RetailOps will support one company with multiple store locations.

Each store shall have its own inventory records and authorized personnel.

Certain employees, such as HR staff and Central Operations Administrators, may operate at the company level without belonging to a specific store.

### 3.2 User Roles

#### ROLE-001: System Administrator

The System Administrator is responsible for technical administration of the application.

Responsibilities include:

- Creating and disabling user accounts
- Managing authentication and access configuration
- Assigning permitted roles
- Managing technical system settings
- Monitoring system operation

System Administrators shall not automatically have access to confidential HR information or permission to perform business approvals.

#### ROLE-002: Central Operations Administrator

The Central Operations Administrator is responsible for company-wide operational oversight.

Responsibilities include:

- Monitoring operations across multiple stores
- Reviewing store-to-store transfer requests
- Providing mandatory central approval for store transfers
- Viewing company-wide inventory and transfer information
- Reviewing operational discrepancies

This is a business role, distinct from the technical System Administrator.

#### ROLE-003: Human Resources Staff

HR personnel are responsible for managing employee information.

Responsibilities include:

- Registering employees
- Updating employee records
- Managing employment status
- Recording employee start and end dates
- Managing salary information
- Managing employee store assignments

HR personnel may be assigned to a central department rather than a physical store.

#### ROLE-004: Store Manager

Store Managers are responsible for managing authorized store operations.

Responsibilities include:

- Managing permitted store inventory
- Managing products and suppliers where authorized
- Creating store transfer requests
- Approving transfers involving their assigned stores
- Overseeing shipment receiving
- Reviewing delivery discrepancies
- Approving inventory adjustments
- Viewing store-level operational reports
- Reviewing date alerts, authorizing stock removals and resolving count differences

Managers shall not automatically have access to confidential employee salary records.

#### ROLE-005: Store Employee

Store Employees are responsible for routine operational activities.

Responsibilities may include:

- Viewing authorized inventory information
- Receiving supplier deliveries
- Receiving store transfers
- Reporting delivery discrepancies
- Viewing assigned operational tasks
- Recording batch details, inspecting dated stock and reporting physical removals
- Updating permitted personal information

Employees shall not have unrestricted access to administrative or confidential HR records.

### 3.3 Role-Based Access Control

**FR-001:** Users shall authenticate before accessing protected resources.

**FR-002:** The system shall enforce role-based access control.

**FR-003:** Access to store-specific information shall depend on the user's authorized store assignments.

**FR-004:** A user may have multiple roles, subject to separation-of-duties restrictions.

**FR-005:** The system shall prevent unauthorized access to confidential information.

**FR-006:** The backend shall independently validate permissions for protected operations.

**FR-007:** Users shall be able to log out securely.

**FR-008:** Authorized administrators shall be able to create, disable, and manage user accounts.

**FR-009:** Users shall be able to update permitted account information.

---

## 4. Store Management Requirements

### 4.1 Description

RetailOps shall maintain records for the company's physical store locations.

Each store shall have a unique identifier.

### 4.2 Functional Requirements

**FR-010:** Authorized users shall be able to create a new store.

**FR-011:** Each store shall have a unique Store ID.

**FR-012:** Store records shall include a name, location or address, and operational status.

**FR-013:** Authorized users shall be able to update store information.

**FR-014:** Authorized users shall be able to view store records.

**FR-015:** Stores with historical transactions shall be deactivated rather than permanently deleted.

**FR-016:** Each store shall maintain its own inventory quantities.

### 4.3 Store data

Store:

- StoreID — Primary Key
- StoreName
- Address
- City
- ProvinceOrState
- Country
- Status
- CreatedAt

The Version I migration defines the physical store columns and constraints.

---

## 5. Supplier Management Requirements

### 5.1 Description

RetailOps shall maintain information about external suppliers providing products to the company.

### 5.2 Functional Requirements

**FR-017:** Authorized users shall be able to register suppliers.

**FR-018:** Each supplier shall have a unique Supplier ID.

**FR-019:** Supplier records shall contain a name, location, and available contact information.

**FR-020:** Authorized users shall be able to update supplier information.

**FR-021:** Authorized users shall be able to view supplier shipment history.

**FR-022:** Suppliers with historical shipments shall be deactivated rather than permanently deleted.

**FR-023:** Supplier shipment history shall be derived from shipment records rather than stored as a repeated list in the Supplier entity.

### 5.3 Supplier data

Supplier:

- SupplierID — Primary Key
- SupplierName
- Address
- ContactEmail
- ContactPhone
- Status
- CreatedAt

---

## 6. Product Management Requirements

### 6.1 Description

RetailOps shall maintain a centralized product catalog.

The same product may be stocked at multiple stores, but inventory quantities shall be maintained separately for each store.

### 6.2 Functional Requirements

**FR-024:** Authorized users shall be able to register products.

**FR-025:** Each product shall have a unique Product ID.

**FR-026:** Each product shall have a unique Stock Keeping Unit (SKU).

**FR-027:** Product records shall include a name, category, and unit of measurement.

**FR-028:** Product records may include a description and unit price.

**FR-029:** Authorized users shall be able to update product information.

**FR-030:** The system shall prevent duplicate SKUs.

**FR-031:** Products referenced by historical transactions shall be discontinued or archived rather than permanently deleted.

For dated goods, authorized catalog staff shall enable batch tracking before the first receipt. A SKU can have several printed dates simultaneously. Each date belongs to a batch. Ordinary undated products can use location balances directly. See Section 12.4.

### 6.3 Product data

Product:

- ProductID — Primary Key
- SKU — Unique
- ProductName
- Description
- CategoryID
- UnitOfMeasurement
- UnitPrice
- Status
- CreatedAt

Each product references one category in the product catalog. Version I permits a missing unit of measure during setup. FR-027 requires a unit of measure for a completed product record.

---

## 7. Employee Management Requirements

### 7.1 Description

RetailOps shall maintain employee information and organizational assignments.

The system shall distinguish employee records from application user accounts.

An employee may exist in the HR database without necessarily having an active application account.

### 7.2 Functional Requirements

**FR-032:** Authorized HR personnel shall be able to register employees.

**FR-033:** Each employee shall have a unique Employee ID.

**FR-034:** Employee records shall contain the employee's name, employment status, and employment start date.

**FR-035:** Employee records shall support an optional employment end date.

**FR-036:** Employee records may contain date of birth and salary where required for legitimate HR purposes.

**FR-037:** Authorized HR personnel shall be able to update employee records.

**FR-038:** The system shall support employees who are not assigned to a particular store.

**FR-039:** The system shall support changing an employee's store assignment.

**FR-040:** The system shall preserve relevant employment history.

**FR-041:** Confidential HR information shall be restricted to authorized users.

### 7.3 Employee data

Employee:

- EmployeeID — Primary Key
- FirstName
- LastName
- EmploymentStartDate
- EmploymentEndDate — Nullable
- EmploymentStatus
- CreatedAt

#### Employment and confidentiality

Optional date of birth and salary belong to a separate employee-confidential record, keyed by employee ID. Store assignments and their effective dates belong to the assignment history.

A `StoreID` value of `0` shall not be used to represent central HR employees.

A central employee may have zero store assignments.

Employee age shall not be stored directly because it changes over time.

---

## 8. Supplier Shipment Management

### 8.1 Description

RetailOps shall support shipments originating from external suppliers and delivered to company stores.

Supplier shipments shall be modeled separately from internal store transfers.

### 8.2 Functional Requirements

**FR-042:** Authorized users shall be able to create supplier shipment records.

**FR-043:** Each supplier shipment shall have a unique identifier.

**FR-044:** Each supplier shipment shall reference a valid supplier and destination store.

**FR-045:** A shipment shall contain one or more shipment items.

**FR-046:** Each shipment item shall identify a product and expected quantity.

**FR-047:** The system shall track shipment status.

**FR-048:** Authorized receiving personnel shall be able to record received quantities.

**FR-049:** The system shall record the receiving user and timestamp.

**FR-050:** The system shall distinguish expected, received, damaged, and accepted quantities.

**FR-051:** Accepted quantities shall update the destination store's inventory through an authorized receiving operation.

**FR-052:** The system shall prevent duplicate receipt processing.

**FR-053:** Finalized shipment records shall not be modified without an authorized correction workflow.

**FR-129:** A supplier shipment shall support multiple receiving events. Each event records its own quantities, receiving user, and time. Authorized receiving personnel may post accepted goods without a separate shipment approval round.

**FR-130:** An authorized manager shall be able to finalize an otherwise eligible shipment while discrepancies on other shipments remain open, including shipments at the same store from the same supplier. Finalization shall evaluate the selected shipment’s own receiving and reconciliation conditions.

For tracked products, staff shall split each accepted receipt line by batch and destination location. A shipment may contain several batches of the same SKU. The allocations must sum to the accepted quantity. Record missing or unreadable labels for review and hold the affected units outside available inventory until staff verify the dates. Other valid lines may proceed.

### 8.3 Supplier shipment lifecycle

| Current state | Event and condition | Result |
|---|---|---|
| Draft | Staff confirm the supplier, destination and expected lines. | Created |
| Created | Shipment leaves the supplier. | Dispatched |
| Dispatched or Partially Received | Staff record a receiving event and expect a further delivery. | Partially Received |
| Dispatched or Partially Received | Staff record that physical receiving is complete, including any shortage or damaged items. | Received |
| Received | An authorized manager verifies every expected line is reconciled and all cases for this shipment are resolved. | Closed |
| Draft or Created | An authorized user cancels before dispatch or receipt. | Cancelled |

Each receiving event posts accepted quantities once. A delivery can enter Received with open cases. A confirmed short delivery can close when the shortage has a documented resolution. Historical corrections to a closed shipment reference the original record.

---

## 9. Store-to-Store Transfer Management

### 9.1 Description

RetailOps shall support transferring products between stores belonging to the same company.

A transfer shall have:

- Sending store
- Receiving store
- Transfer identifier
- Requested products
- Requested quantities
- Dispatched quantities
- Accepted quantities
- Transfer status
- Requesting user
- Approval history
- Dispatch information
- Receiving information
- Discrepancy records where applicable

### 9.2 Transfer Requirements

**FR-054:** Authorized users shall be able to create store transfer requests.

**FR-055:** Each transfer shall have a unique identifier.

**FR-056:** Each transfer shall identify a sending store and receiving store.

**FR-057:** The sending and receiving stores shall not be identical.

**FR-058:** Each transfer shall contain one or more products.

**FR-059:** Each transfer item shall specify a positive requested quantity.

**FR-060:** The system shall validate the existence and operational status of both stores.

**FR-061:** The system shall prevent dispatching more inventory than is available.

**FR-062:** The system shall record actual dispatched quantities.

**FR-063:** The system shall record actual accepted quantities.

**FR-064:** Dispatched inventory shall be deducted from the sending store's available stock.

**FR-065:** Dispatched stock shall be tracked as in transit until receipt or resolution.

**FR-066:** Accepted inventory shall be added to the receiving store's available stock.

**FR-067:** Missing or damaged products shall be recorded as discrepancies.

**FR-068:** The system shall prevent duplicate dispatch and receipt operations.

**FR-069:** The system shall maintain an auditable history of transfer-related inventory movements.

**FR-070:** Transfers shall only be accessible to users with appropriate company-wide or store-specific authorization.

---

## 10. Store Transfer Approval Workflow

### 10.1 Confirmed Design Decision

Every store-to-store transfer shall require three independent approvals:

1. Sending-Store Manager
2. Receiving-Store Manager
3. Central Operations Administrator

All three approvals are mandatory.

The approvals may occur in any order.

The system shall prohibit dispatch until all three approvals have been recorded and validated.

### 10.2 Approval Requirements

**FR-071:** Every submitted transfer shall require approval from an authorized sending-store manager.

**FR-072:** Every submitted transfer shall require approval from an authorized receiving-store manager.

**FR-073:** Every submitted transfer shall require approval from a Central Operations Administrator.

**FR-074:** Approvals shall be independent and may occur in any order.

**FR-075:** The system shall prohibit dispatch until all three required approvals have been granted.

**FR-076:** Each approval decision shall record the approver, responsibility, decision, timestamp, and optional comments.

**FR-077:** Any rejection shall terminate the current approval round and prohibit dispatch.

**FR-078:** Rejections shall require a reason.

**FR-079:** Only appropriately authorized users shall be permitted to approve a transfer.

**FR-080:** Three distinct user accounts shall satisfy the three approval responsibilities.

**FR-081:** The requesting user shall not approve their own transfer.

**FR-082:** Each approval shall apply to a specific revision of the transfer.

**FR-083:** Changes to transfer source, destination, products, or requested quantities shall invalidate previous approvals.

**FR-084:** A revised transfer shall require a new approval round.

**FR-085:** Previous approval decisions shall remain in the audit history.

**FR-086:** The system shall prevent duplicate decisions for the same approval responsibility and revision.

**FR-087:** Authorized approvers shall be able to view requests awaiting their decisions.

**FR-088:** The system shall prevent conflicting approval and revision operations caused by concurrent requests.

**FR-089:** An authorized user shall be able to cancel an eligible transfer before dispatch.

**FR-090:** Cancellation shall invalidate pending approvals.

For dated transfers, dispatch shall record the actual batch quantities drawn from each source location against the approved product lines. Receiving staff shall match the batches and allocate accepted units to destination locations. Preserve label dates through transit. A mismatch requires a discrepancy record. The receiving store shall assess each accepted batch against its own local date.

### 10.3 Approval Workflow

1. An authorized user creates a transfer draft.
2. The user submits the transfer for approval.
3. RetailOps creates three pending approval responsibilities.
4. The Sending-Store Manager reviews the request.
5. The Receiving-Store Manager reviews the request.
6. The Central Operations Administrator reviews the request.
7. Steps 4–6 may occur in any order.
8. If any approver rejects, the current approval round is rejected.
9. If all three approve, the transfer becomes approved.
10. The sending store may dispatch the approved transfer.
11. The receiving store records accepted quantities.
12. RetailOps updates inventory and records discrepancies where applicable.
13. The transfer is completed or remains pending discrepancy resolution.

### 10.4 Transfer Statuses

| Current state | Event and condition | Result |
|---|---|---|
| Draft | Requester submits a valid revision. | Pending Approval |
| Pending Approval | A distinct eligible approver records a decision. | Pending Approval until the third approval, then Approved. Any rejection ends the round as Rejected. |
| Pending Approval, Approved or Rejected | Requester submits a material revision before dispatch. | Pending Approval with a new round |
| Draft, Pending Approval, Approved or Rejected | Authorized user cancels before dispatch. | Cancelled |
| Approved | Sending staff post a valid dispatch. | In Transit |
| In Transit | Destination records its receipt. | Completed if reconciled, otherwise Discrepancy Pending |
| Discrepancy Pending | The last case is resolved and every dispatched unit is accounted for. | Closed |

Completed and Closed are terminal outcomes. Completed indicates receipt reconciled directly. Closed indicates completion after discrepancy resolution. Unshipped approved quantities remain visible as unfulfilled and never enter the in-transit balance.

### 10.5 Approval Security Rules

The following rules are mandatory:

- An approver must hold the correct role.
- Store manager approvals must correspond to the correct store.
- The same user cannot satisfy multiple approval responsibilities for one transfer.
- The requester cannot approve their own transfer.
- Authorization shall be validated by the backend.
- Old approvals shall not authorize revised transfers.
- Approval and dispatch operations shall be protected against concurrency conflicts.

---

## 11. Delivery Discrepancy Management

### 11.1 Description

RetailOps shall allow employees to report differences between expected and received products.

Discrepancies may occur during supplier deliveries or store transfers.

### 11.2 Functional Requirements

**FR-091:** Authorized employees shall be able to report delivery discrepancies.

**FR-092:** Supported discrepancy categories shall include missing, damaged, excess, and incorrect products.

**FR-093:** Each discrepancy shall reference the relevant shipment or transfer item.

**FR-094:** Each discrepancy shall record its category, affected quantity, reporting user, and timestamp.

**FR-095:** Users shall be able to provide explanatory notes.

**FR-096:** Authorized managers shall be able to review and resolve discrepancies.

**FR-097:** Discrepancy history shall be preserved.

**FR-098:** Reporting a discrepancy shall not automatically create an unauthorized inventory adjustment.

**FR-099:** Unresolved transfer differences shall remain traceable until reconciliation.

---

### 11.3 Independent discrepancy cases

**FR-131:** A shipment or transfer shall support multiple open discrepancies, including distinct discrepancies on one item. Each case shall have a stable identifier and shall be independently reportable, reviewable, and resolvable.

**FR-132:** Resolving one discrepancy shall preserve the state, quantities, and history of every other case. A manager shall record the action taken, reason, account, and time for each resolution. Each case shall have at most one final resolution.

**FR-133:** Receiving personnel shall be able to post accepted quantities on an affected delivery while its cases remain open. Final reconciliation and closure of the affected shipment or transfer require all of its own cases to be resolved and outstanding quantities accounted for.

**FR-134:** The dashboard shall allow authorized users to identify each open case, the affected shipment or transfer, item, category, and quantity within their permitted stores.

**FR-135:** An authorized resolution may accept recovered units, confirm a return, or write off confirmed loss. Excess and incorrect goods shall be recorded for review. A stock correction shall identify the actual product and shall post only the effect authorized by the resolution. The same units shall be counted once across receiving and resolution.

---

## 12. Inventory Management

### 12.1 Description

RetailOps shall track inventory separately for each store.

The system shall distinguish available inventory from products currently in transit.

### 12.2 Functional Requirements

**FR-100:** The system shall maintain product inventory records for each store.

**FR-101:** Each inventory balance shall reference a valid product and a stock location belonging to a specific store.

**FR-102:** The system shall update inventory following authorized supplier receipts.

**FR-103:** The system shall deduct dispatched quantities from the sending store's available inventory.

**FR-104:** The system shall track dispatched but unresolved transfer quantities.

**FR-105:** The system shall increase receiving-store inventory by accepted quantities.

**FR-106:** The system shall prevent normal inventory operations from producing negative available quantities.

**FR-107:** Authorized managers shall be able to approve inventory adjustments.

**FR-108:** Each inventory adjustment shall record a reason, responsible user, quantity, and timestamp.

**FR-109:** The system shall preserve an inventory transaction history.

**FR-110:** Inventory-changing operations shall be atomic where required.

**FR-111:** Concurrent operations shall not silently overwrite inventory changes.

**FR-112:** The system shall prevent duplicate processing of inventory-changing requests.

**FR-136:** For each store and SKU, users with access to that store shall be able to see the recorded sales-floor quantity, backstore quantity and their sum. Available stock excludes expected deliveries, unresolved in-transit units and active holds.

**FR-137:** Ordering stock shall record expected units. Only accepted receipts shall increase available stock, at the location where staff record the goods as placed.

**FR-138:** Authorized staff shall be able to move units between the backstore and sales floor. The system shall debit the source and credit the destination together, preserving the store total.

**FR-139:** Authorized staff shall be able to record a sale with the store, product quantities, actor, time and sale identifier. A completed sale shall deduct the quantities sold from that store’s sales floor exactly once.

**FR-140:** The backstore list shall show every SKU with a positive backstore balance at the selected store and its quantity. A zero balance shall remove the SKU from that list.

**FR-141:** The system shall reject a sale or movement that exceeds the source location’s available quantity. Physical count corrections shall use the authorized adjustment workflow for the affected location. Location updates shall be atomic, auditable and safe to retry.

### 12.3 Inventory Example

Assume Store A has 100 units of Product X.

Store A dispatches 50 units to Store B.

Store B accepts 48 units and reports 2 missing.

Expected results:

- Store A available inventory decreases by 50.
- Store B available inventory increases by 48.
- Two units remain associated with an unresolved transfer discrepancy.
- The system records dispatch and receipt transactions.
- The discrepancy must be resolved through an authorized process.

### 12.4 Batch tracking and date alerts

A batch is a group of units of one product with a common lot identifier, label type and printed date. A store can carry several batches of the same SKU on the same shelf. The same batch can occupy several locations.

**FR-142:** RetailOps shall support product-level opt-in to batch tracking. Assign existing stock to verified batches before enabling tracking on a stocked product. Prevent disabling tracking while a batch has outstanding stock or unresolved movements.

**FR-143:** Each tracked batch shall retain its product, batch number, label type (`expiration` or `best_before`) and printed calendar date. Show the original label type to staff. Apply the company’s handling policy for that type.

**FR-144:** At receiving, authorized staff shall capture or verify batch details before posting accepted stock. Reuse a matching batch on later receipts. Flag conflicting dates or types under the same product and batch number for review. Preserve prior records when correcting a label.

**FR-145:** RetailOps shall track nonnegative quantities by batch and stock location. For a tracked SKU, the sum of its batch quantities at a location must equal the inventory balance there after each committed operation.

**FR-146:** Evaluate positive batch balances at least daily using each store’s local calendar date, on service startup after downtime, and after relevant receipts, movements, count corrections or policy changes. Use the current alert level even if a previous threshold was missed.

**FR-147:** Notify authorized store staff and managers in the application when a batch enters a warning window, reaches the printed date or passes it. Show SKU, product, batch number, label type, printed date, days remaining or overdue, location and current recorded quantity.

**FR-148:** Central Operations Administrators shall be able to configure warning thresholds. Store strictly descending positive whole-day values. Audit changes and apply them to existing stock on the next evaluation.

**FR-149:** Staff shall be able to acknowledge an alert and record a physical inspection, including the user, time, observed quantity, outcome and notes. Acknowledgement alone leaves the stock count intact. See Section 12.6 for follow-up.

**FR-150:** When staff physically remove units, record their batch, source, quantity, reason, employee and time. Require manager authorization to post the final deduction from recorded on-hand stock. A hold immediately reduces sellable quantity. Post the authorized deduction once and preserve the link to the inspection. A move to another available location follows FR-138.

**FR-151:** For replenishment, recommend eligible backstore batches in earliest printed-date order, breaking ties by batch ID. Show recommended quantities and record the actual batches moved. Exclude stock held for review or removal and batches at or past their printed date while disposition is pending.

**FR-152:** Maintain at most one current alert for a batch at a location. Repeated evaluations at the same level shall avoid duplicate notifications. Escalation shall update the alert, preserve earlier activity and notify staff again. Close the current alert when the balance reaches zero, subject to the estimated-count rule in Section 12.7.

**FR-153:** Retain batch allocations, date corrections, movements, alert transitions, inspections, authorizations and outcomes for audit. Record corrections as linked entries so the original actions remain traceable.

### 12.5 Default alert thresholds

Calculate days remaining as the printed date minus the store’s current calendar date. The following are configurable starting values for advance warnings. The date-reached and overdue boundaries stay fixed.

| Days remaining | Dashboard label | Staff action |
|---|---|---|
| More than 30 | Normal | Follow routine stock rotation. |
| 15–30 | Upcoming | Review the shelf and backstore rotation plan. |
| 8–14 | Warning | Prioritize the batch for inspection. |
| 1–7 | Urgent | Check physical quantities and printed labels promptly. |
| 0 | Date reached | Inspect today and follow the policy for the label type. |
| Below 0 | Overdue | Prompt immediate review and record the required action. |

For example, on December 11, 2026, batch B001 with a best-before date of December 15 has four days remaining. If 20 units are on the sales floor and 30 are in the backstore, the store sees two urgent location checks. A later batch of the same SKU with a January 20, 2027 date has 40 days remaining and is outside the warning window.

### 12.6 Inspection and removal workflow

1. An authorized employee opens a store alert and matches the batch number and date on the physical items.
2. The employee records the physical count and the action taken under store policy. Outcomes include verified stock, stock pulled for review, corrected label, count discrepancy and confirmed removal.
3. Staff isolate pulled units from sale and replenishment. Track the pending action and quantity until a manager records the disposition. Prevent any sale, replenishment or dispatch from consuming held quantities. Show held quantities separately from sellable stock.
4. A manager records release, authorized removal or a count correction. A release requires a recorded policy decision. A release restores eligibility according to the recorded label policy. An unresolved date check continues to exclude the batch from FEFO recommendations. A removal reduces recorded stock once. The system shall prevent counting the same units as both held and removed.
5. A partial removal leaves the remaining quantity visible. A completed inspection records who checked the batch and when. Continue to show positive dated balances at their current level, with a fresh notification at the next escalation. Preserve follow-up tasks until resolved.

### 12.7 Recorded quantities and batch accuracy

Capture the actual batch for each receipt, physical movement, transfer and removal. For a sale with a known batch, use the recorded batch. For a sale captured only by SKU, allocate eligible sales-floor stock in FEFO order, splitting the sale across batches as necessary. Flag these allocations and affected counts as estimates. If the estimated balance reaches zero, retain a physical verification task for any outstanding date check until staff confirm the count. A count correction requires the authorized adjustment process and must preserve the store total when it only reallocates stock between batches.

For the initial whole-unit model, each location balance records accepted units still physically accounted for there. Sellable units equal that balance less active holds. Inventory screens shall label both quantities when they differ. Releasing a hold or confirming removal must clear its affected held quantity in the same transaction. A date alert by itself never deducts inventory.

---

## 13. Dashboard and Reporting

### 13.1 Functional Requirements

**FR-113:** The system shall provide a dashboard appropriate to each user's role.

**FR-114:** Authorized users shall be able to view store inventory summaries.

**FR-115:** Authorized users shall be able to view pending supplier shipments.

**FR-116:** Authorized users shall be able to view pending store transfers.

**FR-117:** Authorized approvers shall be able to view transfers awaiting their approval.

**FR-118:** Managers shall be able to view unresolved discrepancies for authorized stores.

**FR-119:** Central Operations Administrators shall be able to view company-wide operational summaries.

**FR-120:** Users shall be able to search and filter permitted records.

**FR-121:** Large datasets shall support pagination or another efficient loading mechanism.

### 13.2 Dated stock dashboard

Display a store-specific list of date checks, with overdue and date-reached items first. Support filters by SKU, batch, location, date type, alert level and inspection status. Show open checks, estimated counts and holds distinctly. Provide a link from each alert to its inspection history. Central Operations may review cross-store summaries. Enforce store access on every detail request.

---

## 14. Audit Logging and Record Retention

### 14.1 Functional Requirements

**FR-122:** The system shall maintain audit records for important business operations.

**FR-123:** Audit records shall identify the user, action, affected record, and timestamp.

**FR-124:** Approval and rejection decisions shall be auditable.

**FR-125:** Inventory adjustments shall be auditable.

**FR-126:** Transfer revisions shall preserve previous approval history.

**FR-127:** Ordinary users shall not be able to modify audit records.

**FR-128:** Records with important historical relationships shall not be permanently deleted through ordinary CRUD operations.

### 14.2 Deletion Policy

The following general rules shall apply:

- Eligible drafts may be permanently deleted.
- Stores with historical activity shall be deactivated.
- Suppliers with shipment history shall be deactivated.
- Products referenced by transactions shall be archived or discontinued.
- Employee records shall follow appropriate retention and privacy rules.
- Completed shipments and transfers shall retain historical records.
- Corrections to inventory shall be recorded through authorized transactions.

---

## 15. Non-Functional Requirements

### 15.1 Security

**NFR-007:** Protected resources shall require authentication.

**NFR-008:** The backend shall check role, store scope and resource access on every protected endpoint.

**NFR-009:** Passwords shall not be stored in plaintext.

**NFR-010:** The system shall use established secure password-hashing mechanisms.

**NFR-011:** User input shall be validated on the server.

**NFR-012:** The application shall protect against common web security vulnerabilities.

**NFR-013:** Production deployment shall use HTTPS.

**NFR-014:** Secrets and credentials shall not be committed to GitHub.

**NFR-015:** Confidential HR information shall be restricted to authorized users.

### 15.2 Reliability and Data Integrity

**NFR-016:** The database shall enforce appropriate primary-key, foreign-key, uniqueness, and validation constraints.

**NFR-017:** Inventory-changing operations shall use database transactions where necessary.

**NFR-018:** Failed operations shall not leave inventory in an inconsistent state.

**NFR-019:** Concurrent updates shall be handled safely.

**NFR-020:** Duplicate requests shall not produce duplicate inventory movements.

### 15.3 Usability and Accessibility

**NFR-021:** The frontend shall provide clear and consistent navigation.

**NFR-022:** Forms shall provide meaningful validation feedback.

**NFR-023:** The interface shall provide loading and error states.

**NFR-024:** The application shall aim to meet WCAG 2.2 Level AA accessibility guidelines.

### 15.4 Performance

**NFR-025:** Under a defined reference dataset and test environment, the target shall be for at least 95% of ordinary read-only API requests to complete within 500 milliseconds, excluding network latency.

**NFR-026:** Large record lists shall support efficient retrieval.

**NFR-027:** The frontend shall avoid unnecessary loading of large datasets.

The portfolio reference test uses a local API and database with 10 stores, 1,000 products, 20,000 location balances and 100,000 movement lines. After one warm-up run, issue 1,000 requests divided equally between SKU lookups and paginated store stock lists with five concurrent clients. Measure server-side elapsed time, including database work, and report p95 for each endpoint. Record hardware, software versions, error count and dataset size with the result. This is a target workload for the API milestone.

### 15.5 Maintainability

**NFR-028:** Frontend, backend, and database responsibilities shall be separated.

**NFR-029:** Business logic shall be organized into maintainable and testable components.

**NFR-030:** APIs shall be documented.

**NFR-031:** Database schema changes shall use versioned migrations.

**NFR-032:** Critical business rules shall have automated tests.

**NFR-033:** Continuous integration shall run automated checks.

**NFR-034:** The project shall include development and installation documentation.

### 15.6 Cost and Deployment

**NFR-035:** The application shall be developable and executable locally without paid services.

**NFR-036:** The project shall use freely available development tools wherever practical.

**NFR-037:** Public portfolio deployment shall prioritize suitable free hosting options.

**NFR-038:** The system shall not depend on purchasing a custom domain.

**NFR-039:** Deployment instructions shall document environment configuration and service dependencies.

---

## 16. Logical Database Requirements

### 16.1 Core Entities

The following entities describe the target data model. Physical schema coverage for Version I is listed in Section 21.

| Entity | Purpose |
|---|---|
| Store | Store locations |
| Supplier | External suppliers |
| Product | Central product catalog |
| ProductCategory | Product classification |
| Employee | Employment records |
| UserAccount | Application identities |
| Role | User roles |
| UserRole | User-to-role assignments |
| StoreAssignment | Authorized employee/store relationships |
| SupplierShipment | External supplier deliveries |
| SupplierShipmentItem | Products in supplier deliveries |
| StoreTransfer | Internal transfers between stores |
| StoreTransferItem | Products in store transfers |
| TransferApprovalRound | Approval round for a transfer revision |
| TransferApproval | Individual approval responsibilities and decisions |
| Inventory | Recorded units by location and product. Deduct active holds to derive sellable units. |
| StockLocation | Sales floor or backstore within a store |
| Sale and SaleItem | Recorded sale and product quantities sold at the store |
| InventoryTransaction | Historical inventory movements |
| DeliveryDiscrepancy | Supplier delivery discrepancies |
| TransferDiscrepancy | Store transfer discrepancies |
| AuditLog | System audit history |

The following entities support the receiving, approval, inventory and inspection workflows.

| Additional entities | Responsibility |
|---|---|
| EmployeeConfidential, StoreRoleGrant | Restrict HR attributes and grant store-specific authority for an active assignment. |
| SupplierReceipt, SupplierReceiptItem | Record each receiving event and its quantities against expected shipment lines. |
| TransferRevision | Freeze the sending store, receiving store and requested lines on submission. Each round and dispatch reference the revision reviewed. |
| TransferDispatch, TransferDispatchItem | Record the approved revision, actual dispatched lines, actor and time. |
| TransferReceipt, TransferReceiptItem | Record the physical receipt and accepted quantities against dispatched lines. |
| DeliveryDiscrepancyResolution, TransferDiscrepancyResolution | Record zero or one final resolution per case. Each affected line can have many cases. |
| InventoryAdjustment, InventoryOperation | Record adjustment authorization and group ledger entries for one atomic, retry-safe posting. |
| Product tracking settings | Identify products requiring dated batches and control conversion of existing stock. |
| InventoryBatch | One product, batch number, printed date and label type per batch. |
| InventoryBatchLocation | One balance per batch and stock location, linked to the matching product inventory. |
| Batch allocation | Connect receipt, sale, transfer and adjustment lines to batches and quantities, with measured or estimated provenance. |
| ExpiryAlert and inspection history | Current date check by batch and location, severity changes, acknowledgement, counts and outcomes. |
| Stock hold | Units isolated pending disposition, linked to their inspection and location. |
| Alert policy | Company warning thresholds and store time zone used for evaluation. |

The inventory balance has one row per store location and product. An append-only ledger records signed quantity changes by product and affected stock location or in-transit transfer item. Dispatch, receipt, resolution, replenishment and sale each record their business event, ledger entries, balance effects and audit record in one transaction. Retrying the same event shall apply its effects once. Concurrent dispatches must recheck available stock before committing.

### 16.2 Important Relationships

- One company operates multiple stores.
- A store may have multiple employees.
- Employees may have organizational assignments outside physical stores.
- A supplier may send multiple shipments.
- A supplier shipment belongs to one supplier and one destination store.
- A supplier shipment contains multiple shipment items.
- A store transfer has one sending store and one receiving store.
- A store transfer contains one or more transfer items.
- Each submitted transfer revision requires three approval responsibilities.
- A product may be stocked at multiple stores.
- Inventory is tracked separately for each product and stock location within a store.
- Inventory changes are recorded through inventory transactions.
- Discrepancies reference the affected delivery or transfer items.

#### Batch and transaction integrity

- Enforce a unique product and batch-number pair. Use a stable internal batch ID. Record a locally assigned lot reference if a verified date is present and the package has no lot number.
- For a tracked item, validate that every allocated batch belongs to the same product. Enforce nonnegative balances and ensure held units never exceed recorded units.
- Each inventory operation groups signed ledger entries under a stable request identifier, actor, time, reason and source reference. Record a batch for every tracked entry. An internal move of five units creates entries of −5 at the source and +5 at the destination for that batch.
- Save the business event, allocation records, ledger entries, location totals, batch balances and audit event atomically. Reject insufficient eligible stock. A retry of an identical operation shall return its previous outcome. Reject conflicting reuse of its identifier.
- Record opening balances once when introducing the ledger for existing stock. Reconcile balances against movement history. Update the affected inventory timestamps whenever quantities change.
- Use stable alert identities, preserve completed inspections and support efficient lookup of positive balances by store, location and printed date.

### 16.3 Database Design Principles

The database design shall follow relational modeling principles.

Schema reviews shall cover:

- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)
- Primary keys
- Foreign keys
- Unique constraints
- Check constraints
- Referential integrity
- Transaction isolation
- Concurrency control
- Indexing
- Auditability

### 16.4 Confirmed Data Modeling Decisions

1. Supplier deliveries and store transfers shall be modeled as separate business entities.
2. A common inventory transaction mechanism shall track stock movements.
3. Transfer approvals shall be stored separately from transfer records.
4. Approval history shall be revision-aware.
5. Employee age shall not be stored as a continuously updated field.
6. Supplier shipment history shall be derived through relationships.
7. Store ID `0` shall not represent central employees.
8. Historical business records shall be preserved where required.
9. Fictional data shall be used for development and demonstrations.

---

## 17. Use-Case Catalogue

| ID | Use Case | Primary Actor |
|---|---|---|
| UC-001 | Authenticate User | All users |
| UC-002 | Create Store | System Administrator |
| UC-003 | Register Supplier | Authorized Manager |
| UC-004 | Register Product | Authorized Manager |
| UC-005 | Register Employee | HR |
| UC-006 | Update Employee Information | HR |
| UC-007 | Create Supplier Shipment | Authorized Manager |
| UC-008 | Receive Supplier Shipment | Authorized Store Personnel |
| UC-009 | Report Delivery Discrepancy | Authorized Store Personnel |
| UC-010 | Resolve Delivery Discrepancy | Store Manager |
| UC-011 | View Store Inventory | Authorized User |
| UC-012 | Approve Inventory Adjustment | Store Manager |
| UC-013 | Deactivate Product or Supplier | Authorized User |
| UC-014 | View Operational Dashboard | Authorized User |
| UC-015 | Manage User Roles | System Administrator |
| UC-016 | Create Store Transfer | Authorized User |
| UC-017 | Dispatch Store Transfer | Authorized Sending-Store Personnel |
| UC-018 | Receive Store Transfer | Authorized Receiving-Store Personnel |
| UC-019 | Submit Transfer for Approval | Authorized Requester |
| UC-020 | Approve Store Transfer | Authorized Approver |
| UC-021 | Reject Store Transfer | Authorized Approver |
| UC-022 | Revise Transfer Request | Authorized Requester |
| UC-023 | Move Stock Between Shelf and Backstore | Authorized Store Personnel |
| UC-024 | Record Units Sold | Authorized Store Personnel |
| UC-025 | View Backstore Stock by SKU | Authorized Store Personnel |
| UC-026 | Record or verify batches during receiving | Authorized receiving employee |
| UC-027 | Replenish the shelf using FEFO suggestions | Store Employee |
| UC-028 | Review and acknowledge a date alert | Store Employee or Store Manager |
| UC-029 | Inspect a batch and record stock pulled for review | Store Employee or Store Manager |
| UC-030 | Authorize removal, release or count correction | Store Manager |
| UC-031 | Configure advance warning thresholds | Central Operations Administrator |

---

## 18. Detailed Transfer Approval Use Cases

### UC-019: Submit Transfer for Approval

**Primary Actor:** Authorized Requester

**Preconditions:**

- The requester is authenticated.
- The requester has permission to create the transfer.
- Both stores exist and are active.
- The source and destination stores are different.
- At least one valid product is included.
- All requested quantities are positive.

**Main Success Scenario:**

1. The requester creates a transfer draft.
2. The requester selects source and destination stores.
3. The requester adds products and quantities.
4. The requester submits the transfer.
5. RetailOps validates the request.
6. RetailOps creates a new transfer revision.
7. RetailOps creates three pending approval responsibilities.
8. RetailOps changes the transfer status to Pending Approval.
9. The three approvers may review the request independently.

**Postconditions:**

- A submitted transfer exists.
- The three approval responsibilities are pending.
- Inventory has not yet been deducted.

### UC-020: Approve Store Transfer

**Primary Actor:** Authorized Approver

**Preconditions:**

- The transfer is pending approval.
- The approver has the correct role and store authorization.
- The approver has not already decided on the assigned responsibility.
- The approver is not the requester.

**Main Success Scenario:**

1. The approver opens a pending transfer.
2. RetailOps displays the transfer details and current revision.
3. The approver reviews the request.
4. The approver selects Approve.
5. RetailOps validates authorization and transfer state.
6. RetailOps records the approval.
7. RetailOps evaluates the remaining approvals.
8. If approvals remain pending, the transfer stays Pending Approval.
9. If all three are approved, the transfer becomes Approved.

**Alternative Scenarios:**

- The approver lacks authorization.
- The approver has already submitted a decision.
- The transfer has been revised.
- The transfer has been rejected or cancelled.
- A concurrent operation changes the transfer state.

**Postconditions:**

- A valid approval decision is recorded.
- The transfer becomes Approved only when all three required approvals are valid.

### UC-021: Reject Store Transfer

**Primary Actor:** Authorized Approver

**Main Success Scenario:**

1. The approver opens a pending transfer.
2. The approver selects Reject.
3. RetailOps requires a rejection reason.
4. RetailOps validates the approver's authorization.
5. RetailOps records the rejection.
6. RetailOps changes the transfer status to Rejected.
7. Remaining pending approval responsibilities are closed.
8. Dispatch is prohibited.

**Postconditions:**

- The transfer is rejected.
- The rejection and previous decisions are preserved.
- Resubmission requires a new revision and approval round.

### UC-022: Revise Transfer Request

**Primary Actor:** Authorized Requester

**Preconditions:**

- The transfer has not been dispatched.
- The requester is authorized to revise it.
- The transfer is in a state that permits revision.

**Main Success Scenario:**

1. The requester opens the transfer.
2. The requester changes products, quantities, source, or destination.
3. RetailOps validates the revised information.
4. RetailOps increments the transfer revision.
5. Previous approvals are retained as history but invalidated.
6. RetailOps creates three new pending approval responsibilities.
7. The transfer returns to Pending Approval.

**Postconditions:**

- The new transfer revision exists.
- All three approvals are required again.
- Previous approval history is preserved.

---

## 19. Acceptance Criteria

The target web application meets the functional baseline when the following scenarios pass. These are acceptance criteria. Section 21 identifies the manual evidence available for Version I.

| Acceptance coverage | Governing requirements | Evidence expected for the target application |
|---|---|---|
| Accounts, roles and store boundaries | FR-001–009, FR-032–041 | An assigned user can view their store. A request for another store or confidential salary data is denied without the relevant grant. |
| Shipment receipts and exceptions | FR-042–053, FR-091–099, FR-129–135 | Scenarios AC-D01–D05 tie case resolution to the affected line and demonstrate independent shipment closure. |
| Sales, replenishment and stock availability | FR-100–112, FR-136–141 | Scenarios AC-S01–S04 cover receipt, sale, retry, insufficient stock and backstore visibility. |
| Transfer approvals and dispatch | FR-054–090 | A revised request requires three fresh decisions from distinct eligible accounts before dispatch. |
| Dated stock | FR-142–153 | Scenarios AC-B01–B10 cover alert boundaries, held stock, FEFO, estimated quantities and concurrent removal. |

### Authentication and Security

- Users can authenticate securely.
- Role-based permissions are enforced.
- Store-specific access restrictions work correctly.
- Unauthorized users cannot access confidential HR information.

### Core Management

- Authorized users can manage stores.
- Authorized users can manage suppliers.
- Authorized users can manage products.
- HR personnel can manage employee records.
- Administrators can manage user accounts and roles.

### Supplier Deliveries

- Supplier shipments can contain multiple products.
- Authorized users can record deliveries.
- Accepted quantities update store inventory.
- Delivery discrepancies can be reported.
- Duplicate receiving does not increase inventory incorrectly.

### Discrepancy acceptance scenarios

| ID | Given and when | Expected result |
|---|---|---|
| AC-D01 | Shipment A has open cases. An authorized manager finalizes eligible shipment B at the same store from the same supplier. | B closes. A’s case IDs, statuses, outstanding quantities and stock effects remain intact. |
| AC-D02 | A line expects 50 units. Staff receive 48, including 3 damaged units, and report 2 missing and 3 damaged. | Two open cases reference the same line. Accepted stock increases by 45. Reporting the cases makes no further stock entry. |
| AC-D03 | A manager resolves the 2 missing units as a confirmed loss from AC-D02. | Only the missing case closes. The damaged case stays open. The supplier shortage produces no deduction from the 45 accepted units. |
| AC-D04 | The manager posts a receipt on A with one case still open, then attempts final closure. | Accepted stock posts once. A remains open for reconciliation. A becomes eligible for final closure after its remaining case and all outstanding quantities are accounted for. |
| AC-D05 | A transfer dispatches 50 units and the destination accepts 48. A manager writes off the missing 2 and retries the resolution. | The destination gains 48. The unresolved transfer balance falls from 2 to 0 exactly once. The audit history identifies the manager and reason. |

### Shelf and backstore stock

| ID | Scenario | Expected result |
|---|---|---|
| AC-S01 | Starting from zero, order 50 bottles of SOAP-500, then receive and accept all 50 into the backstore. | Ordering leaves available stock at zero. Receiving shows 50 in the backstore list and zero on the floor. |
| AC-S02 | Move 20 bottles to the shelf and record a sale of 3. Retry the same sale. | Shelf 17, backstore 30, store total 47 after both the initial sale and the retry. |
| AC-S03 | With 17 on the shelf and 30 in the backstore, attempt a sale of 18. | The sale is rejected and both balances retain their prior values. |
| AC-S04 | Move the remaining 30 backstore bottles to the shelf. | Shelf 47, backstore zero. The SKU drops off this store’s backstore list. Other stores’ balances are unaffected. |

### Store Transfers

- Transfers can be requested between different stores.
- Each transfer requires three independent approvals.
- Approvals can occur in any order.
- Two approvals are insufficient for dispatch.
- Any rejection prevents dispatch.
- Approvers must have the correct authorization.
- The same account cannot satisfy multiple approval responsibilities.
- The requester cannot approve their own transfer.
- Changing transfer details requires renewed approvals.
- Dispatch deducts inventory from the sending store.
- Receipt adds accepted inventory to the receiving store.
- Missing or damaged items remain traceable.
- Duplicate dispatch and receipt operations are prevented.

### Batch tracking, expiry and best-before acceptance tests

Use fictional stock and a controllable store-local date. Each batch scenario starts with its stated quantities.

| ID | Scenario | Expected result |
|---|---|---|
| AC-B01 | Receive 50 units of B001 and 25 of B002 under one SKU. Move 20 B001 to the floor. | Floor 20, backstore 55, total 75. The backstore shows 30 B001 and 25 B002. |
| AC-B02 | Evaluate the default policy at 31, 30, 15, 14, 8, 7, 1, 0 and −1 days. | Levels are normal, upcoming, upcoming, warning, warning, urgent, urgent, date reached and overdue. Each label retains its type. |
| AC-B03 | Run the same check twice, acknowledge it, then advance to a higher level. | One current alert per location. A single new escalation notice appears. Acknowledgement preserves balances. |
| AC-B04 | Of 20 shelf units, pull 5 for review. Confirm removal twice with the same request ID. | During review, 15 are sellable and 5 held. After confirmation, 15 remain, zero are held and the ledger has one deduction of 5. |
| AC-B05 | Replenish 8 units from eligible lots with 3 earlier and 10 later units. | Recommend 3 from the earlier batch and 5 from the later one. The actual move preserves the store total. |
| AC-B06 | Record a SKU-only sale that exhausts an estimated batch with an open date check. | Flag the allocation as estimated and retain the physical check. A confirmed zero closes the alert. |
| AC-B07 | Transfer a dated batch between stores. Attempt to access the destination alert with a source-only account. | Batch identity and date follow the units. Destination alerts use local time and access is denied to the source-only user. |
| AC-B08 | Receive a tracked line with an unreadable date alongside an undated product. | Hold the affected units for verification. The undated product can be accepted without a batch. |
| AC-B09 | Restart after missing an entire warning window. Change thresholds and re-evaluate. | The current level appears for remaining stock. Policy edits are auditable and reruns avoid duplicate notices. |
| AC-B10 | Two users attempt to remove the same remaining units concurrently. | Only the valid quantity posts. Batch, location and ledger totals reconcile, with no negative stock. |

### Quality and Delivery

- The application works in desktop and mobile browsers.
- Critical business rules have automated tests.
- Database constraints preserve data integrity.
- Important operations are auditable.
- The application can be executed locally without paid services.
- Setup instructions are documented.
- The project is maintained using Git and GitHub.

---

## 20. Release decisions

| Decision area | Baseline |
|---|---|
| OD-001 · Store assignments | Employees may hold concurrent assignments at different stores. Preserve dated assignment history and prevent overlapping periods for the same employee and store. |
| OD-002 · Product suppliers | Multiple suppliers may deliver the same product. Shipment lines provide the supply history. An approved vendor catalog is a future extension. |
| OD-003 · Supplier approval | Authorized personnel receive supplier shipments directly. The three-person approval workflow applies to store transfers. |
| OD-004 · Sales | Record sales for inventory deduction from the sales floor. The target application supports manual sale entry. Checkout integration and payment processing are outside the release. |
| OD-005 · Reservations | Approval authorizes dispatch. Stock stays available until dispatch, when the system checks and deducts actual quantities atomically. |
| OD-006 · Partial fulfillment | A store transfer permits one dispatch and one receipt. A dispatched line may be below its approved quantity and cannot exceed it. Supplier shipments support multiple receipts. |
| OD-007 · Discrepancies | Apply FR-130 through FR-135. Track each case independently. Use one final resolution per case. |
| OD-008 · Departments | Represent HR and Central Operations through company-wide roles. Department records are deferred. |
| OD-009 · Employment history | Maintain dated store assignments, one employment period per employee and optional restricted current salary. Salary history and multiple employment periods are deferred. |
| OD-010 · Hosting | Local execution is the supported portfolio deployment. Document how to start PostgreSQL, the API and the web client as each is delivered. A hosted demo is optional and must meet the zero-cost target. |
| OD-011 · Notifications | Provide in-app approval queues and store-specific date alerts. Email delivery is deferred. |
| OD-012 · Approver eligibility | Enforce FR-071 through FR-090 against the current revision and active store or company-wide grants. |
| OD-013 · Batch tracking | Track dated stock per batch and location. Use FEFO for replenishment and mark inferred sale allocations as estimates. |
| OD-014 · Date policy | Start with 30, 14 and 7 days of advance notice. At or after either label date, prompt inspection. Handle expiration and best-before as distinct label types. A manager records the policy-based disposition for held stock. An alert alone has no stock effect. |

---

## 21. Implementation status and verification

| Area | Evidence at Version I | Next acceptance check |
|---|---|---|
| Catalog, organization and employment | Migrations 001–006 define categories, products, employees, confidential employee details, stores and stock locations. | Verify restricted access and dated assignments when authorization is implemented. |
| Inventory and batches | Migrations 007–009 define balances per product and location, dated batches, and balances per batch and location. | Exercise tracked-SKU reconciliation across all batches under FR-145. |
| Movement history | Migrations 010–012 define operations, accounts and signed transaction lines. Foreign keys link a movement to its operation, inventory row and matching batch/product pair when supplied. | Exercise success, insufficient quantity, retry and concurrent requests through the posting function. |
| Supplier receiving and store transfers | Specified in Sections 8–11. | Exercise partial supplier receipts, independent discrepancies and revision-specific transfer approvals. |
| Alerts, inspections and sales | Specified in Sections 12–13. | Exercise the sales-floor and batch scenarios in Section 19, including estimated allocation and holds. |
| Web application and delivery | Platform, roles, API, accessibility, performance and local setup requirements are defined in Sections 2, 3 and 15. | Implement the API and UI, then run authorization, browser and performance tests. |

The manual movement test used a practice batch assigned to five existing bottles. It demonstrated movement and rollback with partial sample data. Full tracked-SKU reconciliation under FR-145 requires allocating **all** recorded units of a tracked product. Retry handling, concurrent submissions and role enforcement have separate acceptance criteria.

## 22. Repository layout

| Path | Contents |
|---|---|
| [README.md](../README.md) | Project overview and Version I demonstration |
| [database/](../database/) | Numbered PostgreSQL migrations, applied in ascending order |
| [docs/requirements.md](requirements.md) | This specification |

## 23. Confirmed Architectural and Business Decisions

These decisions apply across the functional requirements and acceptance criteria.

| ID | Decision |
|---|---|
| DEC-001 | RetailOps will support one company operating multiple stores. |
| DEC-002 | RetailOps will be a full-stack web application. |
| DEC-003 | The interface must support desktop and smartphone browsers. |
| DEC-004 | Development should be possible without paid services. |
| DEC-005 | The application will support System Administrator, Central Operations Administrator, HR, Store Manager, and Store Employee roles. |
| DEC-006 | Technical system administration and business operations administration will be separate responsibilities. |
| DEC-007 | The system will support supplier deliveries. |
| DEC-008 | The system will support store-to-store transfers. |
| DEC-009 | Supplier shipments and store transfers will be modeled as distinct business processes. |
| DEC-010 | Every store transfer requires three approvals. |
| DEC-011 | The three approvers are the sending-store manager, receiving-store manager, and Central Operations Administrator. |
| DEC-012 | The three approvals are independent and may occur in any order. |
| DEC-013 | Dispatch is prohibited until all three approvals have been granted. |
| DEC-014 | Rejected transfers cannot be dispatched. |
| DEC-015 | Material changes to a transfer require a new approval round. |
| DEC-016 | Previous approval decisions must remain auditable. |
| DEC-017 | Inventory must be tracked separately for each store. |
| DEC-018 | Products in transit must remain traceable. |
| DEC-019 | Inventory changes must be transactional and auditable. |
| DEC-020 | PostgreSQL is the relational database for RetailOps. |
| DEC-021 | The project will be developed incrementally with Git version control. |
| DEC-022 | Requirements and technical documentation will be maintained within the project repository. |
| DEC-023 | Track shelf and backstore balances separately and deduct recorded sales from the sales floor. |
| DEC-024 | Track dated products by batch across locations and transfers. |
| DEC-025 | Date alerts trigger staff review. Physical stock changes require a recorded operation. |

---

## 24. Revision History and Next Milestone

| Version | Date | Change |
|---|---|---|
| 1.0 | November 23, 2026 | Initial requirements baseline. |
| 1.1 | November 23, 2026 | Incorporated the database design review, independent discrepancy handling, shipment finalization rules and acceptance scenarios. |
| 1.2 | December 5, 2026 | Added shelf and backstore balances, location movements, backstore lookup and sale-driven deductions. Revised OD-004 and added AC-S01 through AC-S04. |
| 1.3 | December 11, 2026 | Added FR-142 to FR-153, batch allocations, FEFO, date alerts, inspections, holds, removals, UC-026 to UC-031 and AC-B01 to AC-B10. |
| 1.4 | December 20, 2026 | Prepared the requirements baseline for the Version I repository milestone. Defined shipment transitions, the local deployment baseline and a reference performance workload. Documented migration coverage and manual verification. |

The next database milestone is `post_replenishment`. It shall post a backstore-to-floor movement as one transaction, validate available source and batch quantities, update affected balances and return the recorded operation. Retrying an identical request shall return the original outcome. Conflicting reuse of its request key shall be rejected.
