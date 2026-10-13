# 11 Equipment service Warranty repair

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

A service business repairs identifiable customer devices. An intake worker records the reported problem,
a technician diagnoses and repairs it, and an inspector confirms the outcome.
The business needs a repair history that connects the device, approved work, consumed parts, and return to the customer.

## Scenario

1. Start with a device, a customer, and the reported fault.
2. Record the diagnosis and a coverage decision using a simple stated warranty assumption.
3. Agree the repair work and allocate necessary parts.
4. Record completed work, actual parts consumption, and the final quality check.
5. Return the device with a resolved outcome, or record why repair could not be completed.

Completion should leave an understandable history of what was authorised, performed, and checked.

## Complex cases

- A fault is outside the assumed coverage, or the customer declines the proposed work.
- A required part is unavailable or an approved substitute is used.
- Two technicians attempt to consume the last available spare part.
- A repaired device fails the final check or returns with the same reported fault.

## Scope

Use one workshop and a limited device category. Include intake, diagnosis, approval, work records, parts,
inspection, and return. Initial parts stock can be supplied. Exclude consumer-law interpretation, purchasing,
manufacturer integration, payment collection, and detailed technician scheduling.

## Sources and assumptions

Use [Odoo's repair-order documentation](https://www.odoo.com/documentation/master/applications/inventory_and_mrp/repairs/repair_orders.html)
to explore recorded repair work, parts, and coverage. A published intake form can help distinguish the customer's
reported fault from the technician's diagnosis.

Define the simplified coverage rule, who approves additional work, how substitutions are recorded, and whether
a repeat visit is a new case or a reopened one. Decide when parts move from allocated to consumed.
Present these as project assumptions rather than legal warranty advice.
