# Changelog

All notable changes to `@yes2games/js` are documented here. This project follows
[Semantic Versioning](https://semver.org/).

## [0.1.1](https://github.com/yes2games/yes2sdk-js/compare/v0.1.2...v0.1.1) (2026-12-28)


### Features

* scaffold yes2sdk-js (types, runtime, mock, templates) ([96968e9](https://github.com/yes2games/yes2sdk-js/commit/96968e9622a84300d8f7e94e93679e369ec4437c))
* **templates:** mark the game canvas with data-yes2-canvas and add a debug handle ([0761002](https://github.com/yes2games/yes2sdk-js/commit/0761002c5c0044a7eb63aa39b2439cc87928ca00))


### Bug Fixes

* **ci:** parse npm pack JSON past prepare output on npm 10 ([4e862b0](https://github.com/yes2games/yes2sdk-js/commit/4e862b053cc2f95c9b2ab031b9939122815327d9))
* **lifecycle:** resume interrupted audio, also after a platform pause ([#14](https://github.com/yes2games/yes2sdk-js/issues/14)) ([91fe05c](https://github.com/yes2games/yes2sdk-js/commit/91fe05c902b2f4099751e05fc7508513c5ec5bf9))
* **package:** make declarations resolve under nodenext and check the tarball ([9fb6b8c](https://github.com/yes2games/yes2sdk-js/commit/9fb6b8cac70e7e36b5a91ac53440347c9d441404))
* **package:** publish as @yes2games/js ([36cd8de](https://github.com/yes2games/yes2sdk-js/commit/36cd8dedb0799c48d97370a765a284e4922a1cf1))
* **release:** start at 0.1.0 and keep breaking changes on minor before 1.0 ([be6175a](https://github.com/yes2games/yes2sdk-js/commit/be6175ad1c20e1696bc83ce69ba53439ab8f7769))
* **runtime:** report never-shown ads as noFill and stop engine helpers sticking muted ([d2213d0](https://github.com/yes2games/yes2sdk-js/commit/d2213d038225bdd36f323e0eeb85f70ad66228f4))


### Documentation

* make the README the developer-site landing page ([2aae23e](https://github.com/yes2games/yes2sdk-js/commit/2aae23e7d89a55c43f9b9adb8fbee76740b5c5fb))

## [0.1.2](https://github.com/yes2games/yes2sdk-js/compare/v0.1.1...v0.1.2) (2026-12-28)


### Bug Fixes

* **lifecycle:** resume interrupted audio, also after a platform pause ([#14](https://github.com/yes2games/yes2sdk-js/issues/14)) ([91fe05c](https://github.com/yes2games/yes2sdk-js/commit/91fe05c902b2f4099751e05fc7508513c5ec5bf9))

## 0.1.1 (2026-10-23)

### Changed

- Published as `@yes2games/js` (the name `@yes2sdk/js` was never published).
- README rewritten as the landing page of the developer guide at
  https://developer.yes2games.com/docs/javascript, with links to the Phaser, three.js, mock,
  ad runtime and Vite upload guides.
- Releases publish through npm trusted publishing with provenance; no npm token is stored.

## 0.1.0 (2026-10-22)

First release.

### Added

- Runtime layer (`@yes2games/js`), with the same behaviour as the Unity and Defold wrappers:
  a one-ad-at-a-time latch (`ads.isAdShowing()`), a frame-time watchdog (30 s to start,
  180 s to finish, 0.5 s frame cap), per-request ids with stale-callback drops, ordered
  `afterAd` delivery for retries made inside `noFill`, isolated game callbacks, support checks
  that never throw, de-duplicated loading progress, input guards, and an opt-in
  unhandled-rejection filter for SDK errors. Also available as a classic script
  (`dist/yes2-runtime.js`, `window.Yes2Runtime`).
- Lifecycle helpers: `createGameLifecycle` (generic hooks), `@yes2games/js/phaser` and
  `@yes2games/js/three`. They pause and mute around ads and the platform's pause events, and
  resume the AudioContext after every ad.
- `types/yes2sdk.d.ts`: public type declarations for `window.Yes2SDK`, generated from
  Yes2SDK Core v2.12.0.
- `@yes2games/js/mock`: a local-development mock of `window.Yes2SDK`, modelled on the Unity
  Editor simulation. It has an ad overlay, configurable ad and IAP results, a mock catalog,
  `simulate()` triggers, and settings from options or `?yes2mock=` that persist across
  reloads. It never installs over the real SDK.
- Templates: `vanilla-js`, `vanilla-ts`, `phaser-ts` and `threejs-ts`.
- Docs: getting started, runtime, mock, maintaining the types, E2E tests.
- Real-browser E2E suite (Playwright, Chromium): every template against the mock (Vite dev server
  and production build) and, opt-in for maintainers, against the real Core SDK injected by the
  real Dashboard injector.
- Templates mark their game canvas with `data-yes2-canvas`, which the dashboard's screenshot
  capture prefers. `verify-builds` checks for it.
