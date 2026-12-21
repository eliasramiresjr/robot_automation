---
name: code-review
description: >-
  Reviews staged and unstaged code changes against the project's Robot
  Framework + Playwright (Browser library) Page Object Model (POM) and BDD
  architecture before committing or pushing to Git. Use this skill when the user
  asks to review changes, check code before a git commit/push, or validate
  architectural compliance.
---

# Pre-Git Architecture Review

Review local changes against the project's Robot Framework + Playwright
(`robotframework-browser`) POM and BDD architecture documented in
[archictecture.md](../../../docs/archictecture.md) and [app.feature](../../../docs/app.feature)
before committing or pushing to Git.

## Review Procedure

### 1. Inspect Pending Changes

Run git status and diff commands to see all modified, added, and untracked
files:

```bash
git status
git diff
git diff --cached
```

### 2. Verify Architectural Boundaries

Check each changed file against its layer's responsibilities:

- **Elements (`resources/elements/*_elements.resource`)**
  - Contains only `*** Variables ***` with DOM or Shadow DOM locator strings prefixed by module name in `UPPER_SNAKE_CASE` (e.g., `${FORM_INPUT_NAME}`).
  - Must **not** contain `*** Keywords ***`, `*** Test Cases ***`, `Library` imports, or `Browser` actions/assertions.
- **Page Objects (`resources/pages/*_page.resource` and `resources/pages/base_page.resource`)**
  - Imports `Library    Browser` (and `RequestsLibrary` where needed for HTTP checks), `base_page.resource`, and its corresponding `../elements/*_elements.resource`.
  - Encapsulates high-level UI actions and assertions (`*** Keywords ***`).
  - Consumes locators from its `*_elements.resource` module rather than hardcoding raw selectors inline.
  - `base_page.resource` centralizes browser/context lifecycle (`Start Browser Suite`, `Stop Browser Suite`, `Start Test Context`, `Stop Test Context`), timeout configuration, and failure screenshot registration.
- **BDD Steps (`resources/steps/*_steps.resource`)**
  - Translates Gherkin-style sentences into semantic calls to Page Object keywords (`resources/pages/*.resource`).
  - Must **not** import `resources/elements/*_elements.resource` or call `Browser` library keywords or raw selectors directly.
- **Test Suites (`tests/*.robot`)**
  - Imports `../resources/steps/*_steps.resource`, uses `Suite Setup`/`Suite Teardown` and `Test Setup`/`Test Teardown` from `base_page.resource`, and applies standardized tags (`smoke`, `regression`, `forms`, `tables`, `alerts`, `shadow_dom`, `broken_links`).
  - Calls BDD step keywords (`Given`/`When`/`Then`/`And`) rather than importing `*_elements.resource`, calling Page Object keywords directly, or using raw `Browser` keywords.
- **Configuration & Test Data (`resources/config/env.resource`, `data/`)**
  - Centralizes environment settings (`${BASE_URL}`, `${BROWSER}`, `${HEADLESS}`, `${DEFAULT_TIMEOUT}`, `${RESULTS_DIR}`) in `resources/config/env.resource` instead of hardcoding URLs or timeouts in pages or tests.
  - Keeps upload/fixture files inside `data/` and resolves paths with `${CURDIR}` or `${EXECDIR}` (never hardcoded machine-specific paths).

### 3. Check Code Hygiene, Playwright Practices & Debug Leftovers

Scan the diff for issues that should not be committed:

- **Waits & Synchronization**: `Sleep` calls used instead of Playwright's native auto-waiting or `Wait For Elements State` (`visible`, `enabled`, `attached`).
- **Debug Leftovers**: `Pause Execution`, `Log To Console`, `Debug`, commented-out test steps, or temporary `[Tags]` (e.g., `wip`, `debug`, `skip`).
- **Playwright / Browser Library Patterns**:
  - Alerts/Confirms/Prompts register `Handle Future Dialogs` **before** the triggering action.
  - New tabs/popups use `Wait For New Page` / `Switch Page    NEW` and `Close Page`.
  - Shadow DOM / Nested Shadow DOM uses chained `>>` selectors.
  - Dynamic tables map column headers dynamically instead of relying on fragile hardcoded column indices.
- **Secrets & Paths**: Hardcoded secrets, tokens, personal credentials, or local filesystem paths outside `${CURDIR}` / `${EXECDIR}`.
- **Generated Files**: Unintended generated artifacts staged/tracked (e.g., `results/` files such as `output.xml`, `log.html`, `report.html`, `playwright-log.txt`, `*.png` screenshots, or `.DS_Store`).

### 4. Run Dry-Run Validation

Validate Robot Framework syntax, resource imports, and keyword resolution across
all suites without launching a browser:

```bash
robot --dryrun -d results/dryrun tests/
```

### 5. Save Review Report

At the end of the review, write the complete structured report (Summary, Findings,
and Verification) to `results/code-review.md` (creating `results/` if it does
not exist; `results/` is gitignored).

## Output Format

Report the review results clearly, classifying each finding using the following
severity levels (include file paths and line numbers):

- **🔴 Blocker**: Must be fixed before committing (e.g., architectural layer violations, `robot --dryrun` errors, `Pause Execution`/`Sleep` anti-patterns, hardcoded secrets, or tracked `results/` artifacts).
- **🟡 Suggestion**: Non-blocking improvements (e.g., extracting duplicated keywords or locators, replacing inline selectors with `*_elements.resource` variables, readability or maintainability enhancements).
- **🟢 Nitpick**: Minor, optional polish (e.g., naming consistency, tag formatting, alignment/spacing, or small stylistic notes).

Structure the report as:

1. **Summary**: Ready to commit or changes needed.
2. **Findings**: Grouped or tagged with `🔴 Blocker`, `🟡 Suggestion`, and `🟢 Nitpick`, with file paths and line numbers.
3. **Verification**: Exact output/status of `robot --dryrun -d results/dryrun tests/`.
