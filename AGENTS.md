# AGENTS.md

`@yes2games/js`: runtime helpers, types, a local-dev mock and starter templates for HTML5 games on `window.Yes2SDK`. README.md, under What's in this repo, maps the folders; `docs/` has the guides.

## Check

- `bash scripts/checks.sh` runs what CI runs, the mock E2E tests included, on your Node version (CI uses two). Run it before you push.
- One test file: `npm run build:lib && npx vitest run test/ads.test.ts`.
- `npm run check:types` and `npm run test:e2e:core` need sources that only maintainers have (`docs/maintaining-types.md`, `docs/e2e.md`). CI does not run them. Maintainers run them locally, `test:e2e:core` after a change to the runtime or the mock.

## Rules

- `types/yes2sdk.d.ts` is generated and committed. Never edit it by hand (`docs/maintaining-types.md`).
- The mock must not reach a production build (README.md, How the mock stays out of real builds).
- This repository is public: CI must never need a credential for another repository.
- Release Please owns the version; do not edit it by hand. Merging the release pull request creates the release, and CI then publishes it to npm. Do not run `npm publish` yourself.
- Changes reach `main` through a pull request.

## House rules

- Add no code comments. Keep the ones that are there.
- No AI attribution in commits, pull requests or issues.
- Never commit, print or log a secret, token or key.
