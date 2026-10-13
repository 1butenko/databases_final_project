# 01 ОСББ Contributions and payment allocation

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

A building association needs to track contributions assessed to premises and how incoming payments cover them.
A bookkeeper records operations, while a board member needs to understand outstanding balances.
The process should explain a balance for a selected premises and period, including partial payments and corrections.

## Scenario

1. Start with premises, responsible parties, and an agreed contribution rule for a reporting period.
2. Create assessments for that period and record their purpose and amount.
3. Register a synthetic payment with enough information to identify its payer and reference.
4. Allocate some or all of the payment to one or more assessments.
5. Produce a statement showing assessed, allocated, and outstanding amounts.

The process ends with a traceable allocation and a balance that can be explained from its underlying records.

## Complex cases

- A payment covers only part of an assessment or covers several periods; some money may remain unallocated.
- A payment is attributed to the wrong premises and needs correction while preserving an explanation of the change.
- Two workers process the same payment or try to allocate its remaining amount simultaneously.
- A change of responsible party raises the question of which historical assessments appear on whose statement.

## Scope

Include assessments, recorded payments, allocations, and corrections for one association. A simple contribution
rule is sufficient. Exclude bank integration, penalties, debt enforcement, tax reporting, and full accounting.
Historical records need only support the ownership or responsibility assumption your team selects.

## Sources and assumptions

Start with [Kyiv city guidance on ОСББ](https://kyivcity.gov.ua/budynok_ta_komunalni_posluhy/osbb/scho_take_osbb_i_yak_yogo_stvoriti/)
to identify the association's role and relevant participants. Seek a public contribution policy or anonymised
statement example to understand the information recorded.

Decide whether assessments belong to premises or particular people, how contributions are calculated,
whether advance payments are allowed, and how an allocation is corrected. State these as educational assumptions
unless a cited source supports them. Explain how you identify a repeated payment.
