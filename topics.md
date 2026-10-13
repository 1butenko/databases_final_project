# Team Project Topic Catalogue

Choose one of these 12 starting scenarios, or propose your own. Agree the exact scope with your TA.
Within a practical group, each team needs a distinct scenario; domains may repeat. Other groups may reuse topics.

Each linked card is a separate file providing **context, a scenario, complex cases, scope, and sources with assumptions to resolve**.
Use it to prepare your own short topic proposal. Identify the user, starting conditions, final outcome, selected
difficult cases, boundaries, and evidence behind your choices. The cards do not prescribe tables or solutions.

The contexts and process steps in the cards are suggested educational scenarios. Linked institutional pages and product
documentation are research starting points, not specifications of the database you must build. Product documentation
illustrates business concepts; installing that product or reproducing its schema is unnecessary. Use synthetic data
and identify any simplification of real rules explicitly.

Choose at least two alternative or error cases and explain at least one concurrent-access case, as required by the
[project brief](README.md). A case can serve both purposes when justified. The examples in each card are a menu:
you do not have to implement every listed case. Extra features do not earn separate points.

## Choose a topic

| Topic | Short description |
| --- | --- |
| [01 ОСББ Contributions and payment allocation](topics/01-osbb-contributions.md) | Track assessed contributions, allocate incoming payments, and explain outstanding balances. |
| [02 ОСББ Repair request and acceptance](topics/02-osbb-repairs.md) | Follow a repair request from reporting a fault through contractor work, acceptance, and possible rework. |
| [03 ОСББ Meeting and decision record](topics/03-osbb-meetings.md) | Record an agenda, voting eligibility, votes, and traceable meeting decisions. |
| [04 Сервісний центр МВС Vehicle ownership transfer](topics/04-vehicle-transfer.md) | Process a vehicle ownership transfer while validating the application and preserving ownership history. |
| [05 Сервісний центр МВС Driving test appointment](topics/05-driving-test-appointments.md) | Manage driving test bookings, rescheduling, attendance, and outcomes within available capacity. |
| [06 Equipment rental Reservation through return](topics/06-equipment-rental.md) | Reserve equipment for a time interval, record handover, and inspect its condition on return. |
| [07 Contract manufacturing Production order completion](topics/07-contract-manufacturing.md) | Complete a production order from the agreed specification and material allocation through quality checks. |
| [08 Fulfilment warehouse Picking and dispatch](topics/08-warehouse-fulfilment.md) | Allocate client-owned stock, pick and pack items, and record dispatch from a fulfilment warehouse. |
| [09 Державний архів Archival evidence request](topics/09-archival-requests.md) | Process an archival evidence request from searching references through reviewing and issuing a response. |
| [10 Business procurement Receipt and invoice matching](topics/10-business-procurement.md) | Match purchase orders, accepted deliveries, and supplier invoices before approving payment. |
| [11 Equipment service Warranty repair](topics/11-warranty-repair.md) | Handle a warranty repair through diagnosis, coverage decisions, parts use, quality checks, and return. |
| [12 SaaS subscriptions Licence allocation](topics/12-saas-licences.md) | Allocate and reassign subscription seats while managing quantity changes and remaining capacity. |

## Preparing your topic proposal

Condense the chosen card into a proposal of roughly half a page in your own words:

- **Context:** name the user, their goal, other participants, and the information they need.
- **Scenario:** state the starting conditions, main steps, final outcome, and evidence of success.
- **Complex cases:** choose at least two alternatives or errors and identify a concurrency case; explain the rule at risk.
- **Scope:** state what you will implement, the scale you assume, and what you will leave outside the project.
- **Sources and assumptions:** give the sources and access dates, what each supports, and the decisions you simplify or assume.

For an original topic, use the same structure and show that it supports the common technical requirements.
Your TA agrees the scope, not a supplied table list. All teams retain responsibility for the model, constraints,
transaction boundaries, queries, and technical explanations.
