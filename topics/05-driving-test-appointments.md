# 05 Сервісний центр МВС Driving test appointment

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

Candidates book a test at a service centre. A scheduler manages available sessions, and an examiner records
attendance and an outcome. The centre needs to distinguish available capacity, active reservations, cancellations,
and completed attempts, with enough history to explain changes.

## Scenario

1. Start with published sessions for one test category and their available resources or capacity.
2. Receive a candidate's booking request and check the scenario's eligibility rules.
3. Confirm a place and record the reservation.
4. Record attendance and the test outcome, or a cancellation or absence.
5. Show the candidate's attempt history and the centre's resulting schedule.

A reschedule, if included, must preserve the relationship between the old and new reservation.

## Complex cases

- Two candidates try to reserve the final available place.
- A candidate has an active reservation that conflicts with a new request.
- Cancellation and attendance recording happen at nearly the same time.
- The centre cancels a session, or a candidate requests a reschedule after the allowed cutoff.

## Scope

Choose one test category and a small set of centres or resources. Eligibility can be a documented checklist.
Exclude exam questions, automated test delivery, licence production, and a complete implementation of all
booking quotas and eligibility rules. Real notifications and identity verification are unnecessary.

## Sources and assumptions

Start with [МВС guidance on test bookings](https://hsc.gov.ua/2026/06/23/zapis-na-ispiti-v-servisnih-tsentrah-mvs-shho-varto-znati-pro-obmezhennya-v-sistemi-e-zapisu/)
to identify the distinction between a service booking and an exam attempt.

Decide session capacity, reservation duration, cancellation and rescheduling rules, and how absent candidates
are represented. Investigate any real restriction you choose to include and cite it; otherwise label your
simplification. Explain which participant is allowed to change each part of the schedule.
