# Performance Notes

Areas I would profile before calling this production-ready:

- Home feed fast scroll
- PLP masonry scroll
- PDP gallery transition
- Wishlist heart burst

What is already in the demo:

- Cached image loading on product cards and editorial sections.
- Stable card dimensions with aspect ratios and fixed rails.
- `RepaintBoundary` around product cards and image-heavy rails.
- Centralized motion constants in `Motion`.
- Intent-aware scrolling reduces storytelling density during fast feed scans.

Before final submission, capture a profile-mode DevTools timeline for Home and PLP and attach screenshots here.
