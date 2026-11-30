+++
title = "Credit Ledger"
description = "A consistent, idempotent credit accounting system for subscriptions, daily grants and on-demand purchases."
weight = 3

[extra]
summary = "Credit accounting that keeps every balance correct, no matter how many ways credits come in."
role = "Staff Software Engineer, Caffeine"
built_with = "Stripe"
+++

## The problem

Credits came from several places at once — subscriptions, daily grants and one-off purchases — and every transaction needed to stay correct.

## What I built

I architected a multi-balance credit accounting system with prioritized consumption, optimistic concurrency control and idempotency to protect transaction integrity.

I also integrated Stripe subscriptions, with idempotent credit grants and subscription lifecycle management.
