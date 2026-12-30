# Test Space

A private home on the web for a QA team, with an avatar guide that answers from its test plans, runs and defects. A Drupal site template, for Drupal core and drupal/website.

Part of Webship, maintained on drupal.org: https://www.drupal.org/project/testspace
(mirror: https://github.com/webship/testspace).

## Build and test with DDEV

Everything runs through DDEV. Never a host `composer`, `drush`, `php` or `mysql`:

```bash
ddev composer require drupal/testspace:1.0.x-dev@dev
ddev drush cr
```

`ddev start` takes `-y`; `ddev stop` does not. Never write a `$databases` block
into `settings.php`: DDEV owns the database connection.

## The site template

- `recipe.yml` installs the modules and applies the config actions; `config/`
  holds the content types, views, dashboards, blocks and the avatar; `content/`
  holds the example content (people, dates in the future, no real names).
- The modules of the space come from their 1.0.x branches until they have
  releases: a site takes them with `composer config minimum-stability dev`.
- Export config with Drupal (not by hand), without `uuid` and `_core`.
- Project, Release and Team member are shared with Dev Space: their files in
  `config/` and `content/` are the same in both templates, byte for byte.
  Change them in both, in one go.
- People log in to use the space; the chat shows only to people who are logged
  in, and each role lands on its dashboard.

## Tests

- The webship-js suite is in `tests/features`, with the project's own steps in
  `tests/step-definitions`. Run it against a site with `yarn install` and
  `LAUNCH_URL=https://example.ddev.site yarn test`; the accounts it logs in
  as come from the environment (see `cucumber.js`), never from the code.
- The `functional-testing (Drupal 12)` and `(Drupal 11.5)` CI jobs build a fresh Drupal core with
  this project and runs the suite. A merge request is ready when it is green.

## Issues and merge requests

- The issue comes first, in the project's issues on git.drupalcode.org; then a branch named
  after it and a merge request against `1.0.x`.
- Keep issues and merge requests short and readable. Write for people.
- Every merge request ends with the Checkpoints checklist and the
  `AI-Generated: Yes` disclosure when it applies. Never tick "Reviewed by a
  human" or "Code review by maintainers".
- Commit messages follow the drupal.org commit types:
  `type: #issue Short summary`.

## Releases

- A drupal.org release node is what publishes a package. Without a release, a
  project is invisible to Composer.
- After a merge, push the branch and tags to the GitHub mirror.
