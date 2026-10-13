# 08 Fulfilment warehouse Picking and dispatch

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

A fulfilment company stores goods for several business clients and dispatches them on request.
A coordinator allocates stock, pickers collect it from warehouse locations, and a packing worker confirms dispatch.
The same product description may occur in stock belonging to different clients, so availability must be interpreted
for the correct owner.

## Scenario

1. Start with recorded stock by client and location, and a fulfilment request with item quantities.
2. Allocate eligible stock to the request.
3. Create and complete picking tasks, recording any difference between expected and found quantities.
4. Group picked items into packages and prepare a dispatch.
5. Confirm the dispatch and update the request's completed and outstanding quantities.

The final result should connect each dispatched quantity to a request and the correct client's stock.

## Complex cases

- Concurrent requests attempt to allocate the same available quantity.
- A picker finds fewer usable items than expected.
- A request is dispatched in several parts or cancelled after allocation.
- A dispatch confirmation is repeated, or similarly labelled goods belong to another client.

## Scope

Use one warehouse, several clients, simple storage locations, and a stated stock-allocation policy.
Initial receipt of stock can be supplied as opening data. Include allocation, picking, packages, and dispatch.
Exclude storefronts, purchasing, carrier integrations, optimised picking routes, and automated replenishment.

## Sources and assumptions

Use [Odoo's batch-picking documentation](https://www.odoo.com/documentation/17.0/applications/inventory_and_mrp/inventory/shipping_receiving/picking_methods/batch.html)
to research the relationship between picking work and individual delivery packages.

Decide whether stock is tracked by quantity, lot, or serial number; when allocation reduces availability;
and when dispatch changes physical stock. Specify how short picks, client ownership, split dispatch,
and cancellation are handled. Batch optimisation itself is outside the required scenario.
