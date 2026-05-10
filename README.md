# About Me

About Me is a small Flutter shopping app I built after my introductory conversation with ABOUT YOU.

I had roughly two weekend days to put this together, so I kept the idea focused: show a bit of how I think about product, code structure, UI details, and trade-offs without pretending this is a full production app.

The name is intended to be a small joke: this is my ABOUT YOU demo, so I called it About Me. I hope the intended pun lands. (I promise my jokes are usually better).

The app starts with a splash screen, then a short style quiz, and uses those choices to shape a shopping flow with a home feed, product listing, wishlist, profile, and product detail screen. It is not trying to copy the real ABOUT YOU app. It is more of a compact product slice that shows the kind of ownership I like taking when building something.

A short screen recording is included here: [docs/media/demo-about-me.mp4](docs/media/demo-about-me.mp4).

## Why This Maps To The Role

- **Discovery:** style quiz, personalised home feed, editorial sections, drops, creators, outfit-first shopping.
- **Consideration:** PLP, PDP, size and color decisions, confidence labels, wishlist, complete-the-look.
- **Engineering:** feature-first BLoC, fixture-backed repositories, typed feed sections, analytics boundaries, and ABOUT YOU's `state_queue` + `with_bloc` packages for wishlist.
- **Product thinking:** a small experiment layer changes feed ordering and logs exposure, impression, and click events.
- **Performance basics:** product cards and image-heavy sections use repaint boundaries, cached images, stable dimensions, and shared motion tokens.

## What It Is Not

This is not a full ABOUT YOU clone. It does not implement real authentication, cart, checkout, payment, ML personalisation, live video, or AR try-on. Those need real services, product decisions, and more time than a two-day demo.

I tried to keep the scope honest: enough app surface to review the architecture and UX direction, without pretending it is production.

## Architecture

Flow:

- Flutter UI talks to BLoC and Cubit classes.
- Wishlist state is owned by `StateQueue`.
- BLoC, Cubit, and `StateQueue` use repository interfaces.
- Repositories currently read fixture data shaped like commerce APIs.
- Feed behavior logs through `AnalyticsSink`.
- Profile includes a small debug switch for the feed experiment.

Core boundaries:

- `ProductRepository`, `FeedRepository`, `WishlistRepository`, `PreferencesRepository`
- `StyleQuizBloc`, `HomeFeedBloc`, `PlpBloc`, `PdpCubit`, `ProfileCubit`
- `WishlistQueue extends StateQueue<WishlistState>` rendered with `WithBloc`

## Run

```bash
flutter pub get
flutter run
```

Quality checks:

```bash
dart analyze
dart format lib test
flutter test
```

## Trade-Offs

- Fixtures are used instead of a backend so reviewers can run the app with no setup.
- `state_queue` is used for optimistic wishlist actions because it fits that problem well.
- Remote royalty-free images are used because this was built quickly. For a public demo, I would move the selected images into local assets or validate the URLs before release.
- I plan to submit this with a short screen recording from my local run, so the reviewers can see the intended visual result even if one remote image later disappears.

## What I Would Do With More Time

- Add CI with format, analyze, and tests on every pull request.
- Add golden tests for the splash, quiz, home feed, product cards, and wishlist states.
- Add an integration test for the quiz to home to PDP path.
- Capture profile-mode DevTools traces for feed scroll and PDP transition.
- Replace in-memory repositories with a thin API-backed data layer.
- Add real persistence for quiz preferences and wishlist state.
- Add accessibility passes for text scale, semantics, and reduced motion.
- Add image URL validation or local image fixtures so the demo is not dependent on third-party URLs.
