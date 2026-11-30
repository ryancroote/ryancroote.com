+++
title = "Exchange Rate Oracle"
description = "Reliable crypto and fiat exchange rates for decentralized exchange and governance calculations."
weight = 2

[extra]
summary = "An on-chain source of crypto and fiat exchange rates that other parts of the Internet Computer can trust."
role = "Software Engineer, DFINITY"
+++

## The problem

Decentralized exchange operations and governance calculations on the Internet Computer needed exchange rates they could depend on.

## What I built

I designed and developed an oracle for cryptocurrency and fiat exchange rates, along with an end-to-end testing framework for the oracle and the HTTP adapter it relies on.

## What came of it

Along the way I tracked down consensus failures caused by nondeterministic serialization — a critical reliability issue — and fixed them.
