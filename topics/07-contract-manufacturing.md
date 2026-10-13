# 07 Contract manufacturing Production order completion

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

A small manufacturer produces batches of custom products, such as signage or furniture components.
A coordinator agrees the specification, a workshop operator records material use and output, and an inspector
accepts completed units. The business needs to explain what was produced, which specification was used,
and what remains unfinished.

## Scenario

1. Start with an accepted customer order and a fixed component specification for its batch.
2. Create the production order and allocate the material needed for the planned quantity.
3. Record production progress and actual material consumption.
4. Inspect the output and distinguish accepted units from rejected or unfinished units.
5. Complete the production order, recording accepted output and any unresolved balance.

Changes to a later product specification should not rewrite the meaning of an already completed batch.

## Complex cases

- Two production orders compete for the same remaining material stock.
- A batch is only partly completed, or some output fails inspection.
- Actual material consumption differs from the planned amount.
- The specification changes after material allocation or production has begun.

## Scope

Use one production process, one workshop, and simple quantities or units. Include order-specific specifications,
material allocation, consumption, output, and inspection. Exclude machinery control, automated scheduling,
multi-level production planning, supplier procurement, and full cost accounting.

## Sources and assumptions

Read [Odoo's manufacturing-order and work-order overview](https://www.odoo.com/documentation/master/applications/inventory_and_mrp/manufacturing/basic_setup/manufacturing_work_orders.html)
to distinguish the requested output, required components, and recorded work.

State when the specification is fixed, how unused material is released, whether rejected output is scrapped
or reworked, and whether partial completion is permitted. Choose a simple rule for units and material substitutions.
Explain which observations are recorded facts and which quantities are derived.
