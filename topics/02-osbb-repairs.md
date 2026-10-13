# 02 ОСББ Repair request and acceptance

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

Residents report faults in shared building facilities. A manager coordinates inspection and work, a contractor
performs it, and an authorised person accepts the result. The association needs to distinguish reported problems,
agreed tasks, completed work, and accepted work, and to identify requests that are still unresolved.

## Scenario

1. Start when a resident reports a fault concerning a shared location or asset.
2. Record an inspection and the work needed to address it.
3. Agree a bounded work order, its tasks, and the responsible contractor.
4. Record completed tasks and the contractor's evidence.
5. Accept the work, or return it for correction, and record the request's resulting state.

Completion means that the agreed work has an acceptance outcome and its connection to the original request is clear.

## Complex cases

- Several residents report the same fault; decide whether reports are linked or treated separately.
- Part of the work fails inspection while other tasks are accepted.
- A contractor is replaced after work has started.
- Two managers make conflicting assignments, or one closes the request while another records a failed inspection.

## Scope

Include one request-to-acceptance process with task details and responsibility history. Simple cost estimates may
support the process. Exclude a contractor marketplace, procurement law, payment processing, full budgets,
and a separate inventory system for repair materials.

## Sources and assumptions

Use [Kyiv city resources for ОСББ](https://kyivcity.gov.ua/budynok_ta_komunalni_posluhy/osbb/) for the management
context. Find a public maintenance request or work-acceptance form to identify the information each participant needs.

Specify who may approve or accept work, whether one request can have several work orders, how partial acceptance
works, and when a closed request can be reopened. Treat your chosen authorisation and approval rules as
explicit modelling assumptions.
