# 06 Equipment rental Reservation through return

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

A small business rents professional lighting or construction equipment to organisations.
A rental coordinator promises availability, warehouse staff hand over specific assets, and a technician checks
returned equipment. One request may contain several items, while each physical asset has its own availability
and condition history.

## Scenario

1. Start with a customer's requested items and rental interval.
2. Check availability and confirm the reservation for the selected assets.
3. Record which assets were actually handed over and their initial condition.
4. Accept returns and record the returned quantity, time, and inspection result.
5. Close the rental when all items have a resolved return outcome.

The business should be able to explain availability for a proposed interval and identify overdue or unresolved returns.

## Complex cases

- Two coordinators reserve the same asset for overlapping intervals.
- Only part of a set is returned, or a return is late.
- An inspection identifies damage, making an asset unavailable for the next reservation.
- A confirmed reservation is cancelled or needs a replacement asset.

## Scope

Include reservations, allocation of individual assets, handover, return, and a simple inspection record.
Choose one equipment category and location. Exclude payment gateways, dynamic pricing, insurance claims,
delivery routing, and a complete maintenance-management subsystem.

## Sources and assumptions

Use [Odoo's rental pickup and return documentation](https://www.odoo.com/documentation/19.0/applications/sales/rental/rental_orders/pickup_return.html)
to explore how a rental order relates to handover and return. A rental company's published terms or sample
handover form can help identify the information participants need.

Define interval boundaries, any turnaround time between rentals, whether substitutions are allowed,
and when a damaged asset becomes available again. Decide which steps reserve availability and which merely
record a request. These decisions should follow the team's scenario, not the source product's schema.
