# 10 Business procurement Receipt and invoice matching

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

A company orders supplies from business vendors. A buyer manages the approved order, receiving staff record what
arrived, and an accounts-payable reviewer checks the supplier's invoice. They need to reconcile ordered,
accepted, and billed quantities before marking an invoice as ready for payment.

## Scenario

1. Start with an approved purchase order and its line items.
2. Record one or more deliveries and the quantities accepted or rejected.
3. Register the supplier invoice and its line items.
4. Match invoice quantities to eligible receipts and the relevant order lines.
5. Record approval for payment or an exception requiring investigation.

The outcome should explain which evidence supports approval and which quantities remain unmatched.

## Complex cases

- A delivery is partial, contains damaged goods, or differs from the order.
- An invoice has a quantity or price discrepancy.
- Two reviewers allocate the same remaining receipt quantity to different invoices.
- A repeated invoice reference or an amended invoice risks being processed twice.

## Scope

Use one purchasing company, a small supplier set, one currency, and simple quantities.
Include orders, accepted receipts, invoice matching, and the approval outcome. Exclude tenders, bank transfers,
tax calculations, exchange rates, full accounting, and automatic fraud detection.

## Sources and assumptions

Read [Odoo's bill-control and three-way-matching documentation](https://www.odoo.com/documentation/18.0/applications/inventory_and_mrp/purchase/manage_deals/control_bills.html)
to distinguish a purchase order, a receipt, and a supplier bill.

Choose the allowable discrepancy rule, whether partial invoice approval is supported, and how rejected goods
affect matching. State how invoice identity is determined for each supplier and what happens after a correction.
Approval is a recorded decision in this scenario; it does not execute a payment.
