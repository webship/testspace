# Test Space tests

The behaviour tests of Test Space: Gherkin features run by
[webship-js](https://www.npmjs.com/package/webship-js) (Playwright and Cucumber)
with the Drupal steps of
[@webship-js/drupal-core-steps](https://www.npmjs.com/package/@webship-js/drupal-core-steps)
and [@webship-js/drupal-cms-steps](https://www.npmjs.com/package/@webship-js/drupal-cms-steps).
`cucumber.js` in the project root holds the configuration.

| Folder | What it holds |
| --- | --- |
| `features/` | the features (5 files, 12 scenarios) |
| `step-definitions/` | this project's own steps: the chat panel of the space |
| `recipes/testspace_test/` | the test fixtures: the Echo test model of Drupal AI as the chat model |
| `reports/`, `screenshots/`, `videos/` | what a run writes (not committed) |

## From nothing to a green run

### 1. A Drupal CMS site with Test Space, in DDEV

```bash
mkdir testspace-site && cd testspace-site
ddev config --project-type=drupal --docroot=web
ddev start
ddev composer create-project drupal/cms
ddev composer config minimum-stability dev
ddev composer require drupal/testspace:1.0.x-dev
ddev drush site:install drupal_cms_installer installer_site_template_form.add_ons=testspace --account-name=webmaster -y
```

### 2. The test accounts

The suite logs in as the accounts that `cucumber.js` lists in
`worldParameters.users`, and never creates or deletes an account: the site
build does. One a role of the space, the webmaster, and an account without a
role. Choose the passwords and keep them in your environment only:

```bash
export WEBMASTER_PASS='…' AUTHENTICATED_USER_PASS='…' QALEAD_PASS='…' TESTER_PASS='…' TESTDEVELOPER_PASS='…' PRODUCTOWNER_PASS='…'
ddev drush user:password webmaster "$WEBMASTER_PASS"
ddev drush user:create authenticated_user --mail=authenticated_user@example.test --password="$AUTHENTICATED_USER_PASS"
ddev drush user:create qalead --mail=qalead@example.test --password="$QALEAD_PASS" && ddev drush user:role:add qalead qalead
ddev drush user:create tester --mail=tester@example.test --password="$TESTER_PASS" && ddev drush user:role:add tester tester
ddev drush user:create testdeveloper --mail=testdeveloper@example.test --password="$TESTDEVELOPER_PASS" && ddev drush user:role:add testdeveloper testdeveloper
ddev drush user:create productowner --mail=productowner@example.test --password="$PRODUCTOWNER_PASS" && ddev drush user:role:add productowner productowner
```

Then the test fixtures, so the chat answers without a real AI model (the Echo
provider is in Drupal AI's test modules: set
`$settings['extension_discovery_scan_tests'] = TRUE;` in `settings.php`):

```bash
ddev drush recipe ../recipes/testspace/tests/recipes/testspace_test -y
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
ddev drush recipe ../recipes/devspace -y
ddev drush pm:uninstall navigation -y
export PROJECTLEAD_PASS='…' DEVELOPER_PASS='…' DEVTESTER_PASS='…' DEVCLIENT_PASS='…'
ddev drush user:create projectlead --mail=projectlead@example.test --password="$PROJECTLEAD_PASS" && ddev drush user:role:add projectlead projectlead
ddev drush user:create developer --mail=developer@example.test --password="$DEVELOPER_PASS" && ddev drush user:role:add developer developer
ddev drush user:create devtester --mail=devtester@example.test --password="$DEVTESTER_PASS" && ddev drush user:role:add devtester devtester
ddev drush user:create devclient --mail=devclient@example.test --password="$DEVCLIENT_PASS" && ddev drush user:role:add devclient devclient
LAUNCH_URL=https://testspace-site.ddev.site yarn test --tags "@connected"
```

CI does the same on a fresh Drupal CMS: see `functional-testing (Drupal CMS)`
in `.gitlab-ci.yml`.
