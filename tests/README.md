# Test Space tests

The behaviour tests of Test Space: Gherkin features run by
[webship-js](https://www.npmjs.com/package/webship-js) (Playwright and Cucumber)
with the Drupal steps of
[@webship-js/drupal-core-steps](https://www.npmjs.com/package/@webship-js/drupal-core-steps).
`cucumber.js` in the project root holds the configuration.

| Folder | What it holds |
| --- | --- |
| `features/` | the features (5 files, 12 scenarios) |
| `step-definitions/` | this project's own steps: the chat panel of the space |
| `recipes/testspace_test/` | the test fixtures: the Echo test model of Drupal AI as the chat model |
| `reports/`, `screenshots/`, `videos/` | what a run writes (not committed) |

## From nothing to a green run

### 1. A Drupal core site with Test Space, in DDEV

```bash
mkdir testspace-site && cd testspace-site
ddev config --project-type=drupal11 --docroot=web
ddev start
ddev composer create-project drupal/recommended-project
ddev composer config minimum-stability dev
ddev composer config prefer-stable true
ddev composer require drupal/testspace:1.0.x-dev
# Drupal 11.5: ddev composer require drush/drush:^13, then
ddev drush site:install minimal --account-name=webmaster -y
# (Drupal 12: install with the Minimal profile in the browser.)
ddev exec vendor/bin/dr recipe:apply ../recipes/testspace
```

### 2. The test accounts

The suite logs in as the accounts that `cucumber.js` lists in
`worldParameters.users`, and never creates or deletes an account: the site
build does. One a role of the space, the webmaster, and an account without a
role. Choose the passwords and keep them in your environment only:

```bash
export WEBMASTER_PASS='…' AUTHENTICATED_USER_PASS='…' QALEAD_PASS='…' TESTER_PASS='…' TESTDEVELOPER_PASS='…' PRODUCTOWNER_PASS='…'
ddev exec vendor/bin/dr user:password webmaster "$WEBMASTER_PASS"
ddev exec vendor/bin/dr user:create authenticated_user --mail=authenticated_user@example.test --password="$AUTHENTICATED_USER_PASS"
ddev exec vendor/bin/dr user:create qalead --mail=qalead@example.test --password="$QALEAD_PASS" && ddev exec vendor/bin/dr user:role:add qalead qalead
ddev exec vendor/bin/dr user:create tester --mail=tester@example.test --password="$TESTER_PASS" && ddev exec vendor/bin/dr user:role:add tester tester
ddev exec vendor/bin/dr user:create testdeveloper --mail=testdeveloper@example.test --password="$TESTDEVELOPER_PASS" && ddev exec vendor/bin/dr user:role:add testdeveloper testdeveloper
ddev exec vendor/bin/dr user:create productowner --mail=productowner@example.test --password="$PRODUCTOWNER_PASS" && ddev exec vendor/bin/dr user:role:add productowner productowner
```

Then the test fixtures, so the chat answers without a real AI model (the Echo
provider is in Drupal AI's test modules: set
`$settings['extension_discovery_scan_tests'] = TRUE;` in `settings.php`):

```bash
ddev exec vendor/bin/dr recipe:apply ../recipes/testspace/tests/recipes/testspace_test
```

### 3. Run the suite

With Node.js 24 and Yarn 4 (through Corepack):

```bash
corepack enable
yarn install
npx playwright install chromium
LAUNCH_URL=https://testspace-site.ddev.site yarn test --tags "not @connected"
```

### 4. With Dev Space on the same site

The `@connected` scenarios check that Test Space and
[Dev Space](https://www.drupal.org/project/devspace) share their projects and
releases. Apply Dev Space to the same site, create an account for each of its
roles, and run them:

```bash
ddev composer require drupal/devspace:1.0.x-dev
ddev exec vendor/bin/dr recipe:apply ../recipes/devspace
export PROJECTLEAD_PASS='…' DEVELOPER_PASS='…' DEVTESTER_PASS='…' DEVCLIENT_PASS='…'
ddev exec vendor/bin/dr user:create projectlead --mail=projectlead@example.test --password="$PROJECTLEAD_PASS" && ddev exec vendor/bin/dr user:role:add projectlead projectlead
ddev exec vendor/bin/dr user:create developer --mail=developer@example.test --password="$DEVELOPER_PASS" && ddev exec vendor/bin/dr user:role:add developer developer
ddev exec vendor/bin/dr user:create devtester --mail=devtester@example.test --password="$DEVTESTER_PASS" && ddev exec vendor/bin/dr user:role:add devtester devtester
ddev exec vendor/bin/dr user:create devclient --mail=devclient@example.test --password="$DEVCLIENT_PASS" && ddev exec vendor/bin/dr user:role:add devclient devclient
LAUNCH_URL=https://testspace-site.ddev.site yarn test --tags "@connected"
```

CI does the same on a fresh Drupal 12 and 11.5: see `functional-testing (Drupal 12)`
in `.gitlab-ci.yml`.
