# Design Decisions

## ADR-001: Feature-First BLoC

The main flows use feature-first BLoC/Cubit state because it keeps product behavior easy to test and review. Widget-local state is only used for controllers and animation lifecycle.

## ADR-002: StateQueue Wishlist

Wishlist uses ABOUT YOU's `state_queue` and renders through `with_bloc`. Optimistic wishlist updates are a good fit for a queue because taps can happen quickly and order matters.

## ADR-003: Fixture-Backed Repositories

The app uses repository interfaces with fixture implementations. That keeps the demo easy to run while leaving a clear path to a REST or SCAYLE-shaped backend.

## ADR-004: Experiment Layer

The home feed has a small experiment service for `editorialFirst` vs `dropsFirst`, plus exposure, impression, and click logging. I added it because discovery surfaces are usually shaped by measured user behavior, not only by layout taste.

## ADR-005: Premium Commerce UI

The visual direction is restrained fashion commerce instead of a concept-only look. The app should feel usable: clear imagery, readable hierarchy, and motion that helps decisions instead of distracting from them.
