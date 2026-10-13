# 04 Сервісний центр МВС Vehicle ownership transfer

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

A service-centre registrar processes a vehicle transfer involving a current owner and a proposed new owner.
The registrar needs to know which application and supporting records justify the resulting registration state.
The project should support a current-state lookup and a traceable history of completed changes.

## Scenario

1. Start with a registered vehicle, its current ownership state, and a transfer application.
2. Record the participants and the evidence submitted for review.
3. Check the application against a simplified, stated checklist.
4. Complete the accepted transfer and record the resulting registration and history.
5. Return a confirmation identifying the completed application and current state.

An incomplete or rejected application should not silently change the registered ownership state.

## Complex cases

- Required evidence is missing, corrected, or no longer valid under the team's assumptions.
- The applicant withdraws a request before completion.
- Two pending applications concern the same vehicle and are processed concurrently.
- A completion action is repeated after the first attempt has already succeeded.

## Scope

Cover one transfer type for an already registered vehicle. Model evidence as synthetic references and recorded
check results. Exclude imports, customs, searches of real registries, vehicle-finance arrangements, payment
processing, and document-printing infrastructure.

## Sources and assumptions

Use the [МВС vehicle re-registration guidance](https://www.hsc.gov.ua/index/poslugi/faq/poryadok-perereyestratsiyi-transportnogo-zasobu-infografika-video/)
to research the participants, submitted information, and service outcome. Cite the parts relevant to your chosen
transfer type rather than copying the entire procedure.

Specify whether your scenario permits co-ownership, which review outcomes are recorded, when a transfer becomes
effective, and which changes remain in history. If you simplify to one active owner, label that as a scenario
assumption rather than a universal legal rule.
