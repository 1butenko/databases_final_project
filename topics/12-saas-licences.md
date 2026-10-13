# 12 SaaS subscriptions Licence allocation

[Topic catalogue](../topics.md) · [Project brief and common requirements](../README.md)

## Context

A SaaS provider sells a business organisation a subscription with a limited number of user licences.
An organisation administrator assigns those seats, while an account manager records subscription changes.
The organisation needs to know who has access, which plan applies, and whether enough seats remain for another user.

## Scenario

1. Start with an organisation, a selected plan version, and a synthetic confirmation that its subscription is active.
2. Record the purchased seat quantity and the subscription's effective period.
3. Allocate seats to eligible organisation members.
4. Release or reassign seats as membership changes.
5. Process a quantity change under a stated rule and show the resulting allocation and remaining capacity.

The result should preserve the meaning of past allocations when the plan or subscribed quantity changes.

## Complex cases

- Two administrators allocate the final free seat at the same time.
- A downgrade requests fewer seats than are currently assigned.
- The same invitation or activation event is handled more than once.
- Subscription expiry or a membership change occurs during a seat assignment.

## Scope

Use one subscription per organisation at a time and a small plan catalogue, unless another bounded choice is agreed.
Include plan versions, subscription periods, membership, seat allocation, and their relevant history.
Use synthetic payment confirmations. Exclude payment integration, tax, prorated billing, authentication
infrastructure, and metered usage charging.

## Sources and assumptions

Start with [Stripe's recurring pricing models](https://docs.stripe.com/products-prices/pricing-models?__=)
to distinguish per-seat subscriptions from other pricing approaches. The business-process exercise concerns
allocation and access records; a Stripe integration is unnecessary.

Define whether pending invitations consume seats, when quantity changes take effect, what happens on expiry,
and how an over-allocated downgrade is resolved. Decide whether a plan change affects existing subscriptions
immediately or only at a later boundary. Identify which decisions are your team's assumptions.
