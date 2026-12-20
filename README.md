# RetailOps

RetailOps is a PostgreSQL-based retail operations project for managing store inventory, tracking shipments, resolving discrepancies, and monitoring product expiration and best-before dates.

## Version I — PostgreSQL Inventory Foundation

Version I answers two questions for store staff: how many units of a product are on the sales floor and in the backstore, and which batches are present at each location?

Twelve SQL migrations define the database foundation:

- **Products and locations.** Each product has a unique SKU and belongs to a category. Each stock location belongs to a store and identifies its sales floor or backstore.
- **Inventory balances.** RetailOps records the total quantity of each product at each location. For dated stock, it also records the batch number, the type of date on the label, and how many units of that batch are at each location.
- **Movement history.** An inventory operation records who performed a movement and when. Its transaction lines record the product, location, quantity gained or lost, and batch when applicable.
- **Employees and accounts.** The schema stores employee records, keeps confidential employee details in a separate table, and links inventory operations to user accounts.

## Verified example

In a local PostgreSQL test, Winnipeg Central held 40 bottles of dish soap (`SOAP-500`). Five of the bottles in the backstore belonged to one practice batch. Moving one bottle from that batch to the sales floor produced the following results:

| Location | Total bottles before | Total bottles after | Bottles from the batch before | Bottles from the batch after |
|---|---:|---:|---:|---:|
| Backstore | 20 | 19 | 5 | 4 |
| Sales floor | 20 | 21 | 0 | 1 |
| **Store total** | **40** | **40** | **5** | **5** |

Two transaction lines recorded the movement under the same operation ID: −1 in the backstore and +1 on the sales floor. After rolling back the practice transaction, a query confirmed that each location again held 20 bottles.

## Repository contents

- [Database migrations](database/) — SQL files that build the schema. Apply migrations 001 through 012 in numerical order to an empty PostgreSQL database.
- [Software requirements specification](docs/requirements.md) — the overall system scope, business rules, and planned features.

## Next milestone

Implement `post_replenishment` so a single database call records a backstore-to-floor movement and updates the product and batch balances together. If the requested quantity exceeds the available stock for the product or the selected batch, the function should reject the move before posting it.
