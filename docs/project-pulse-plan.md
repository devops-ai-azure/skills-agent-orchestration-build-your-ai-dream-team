# Project Pulse Implementation Plan

## Project Pulse goal

Build a lightweight static Project Pulse dashboard for contributors. It must show
active projects, owners, statuses, recent activity, priority/risk, and
contributor-friendly summaries through a polished, responsive card-based UI.

The repository currently contains no `app/` implementation files or
`.vscode/launch.json`. Existing conventions are static files, strict JSON, VS
Code configuration, and validation through the supplied exercise workflows and
`scripts/validate-exercise.sh`.

## Named implementation phases

### Phase 1 — Confirm requirements and ownership

**Owner:** Orchestrator, with Planner input  
**Files:** Read-only repository research; create/update only `docs/project-pulse-plan.md`

- Confirm required outputs: `app/index.html`, `app/styles.css`, `app/project-data.json`, and `.vscode/launch.json`.
- Preserve the required launch name: `Run Project Pulse Dashboard`.
- Keep implementation scoped to a static app with no package installation or build system.

### Phase 2 — Define project data

**Owner:** Coder  
**File assignment:** `app/project-data.json`

- Create valid JSON with a top-level `projects` array and multiple representative projects.
- Every project object must contain `name`, `owner`, `status`, `recentActivity`, and `priority`.
- Use realistic contributor-facing values and consistent status/priority vocabulary; keep data deterministic and easy to extend.

### Phase 3 — Establish page structure and data rendering

**Owner:** Coder  
**File assignment:** `app/index.html`

- Create a semantic HTML document with the exact visible title `Project Pulse`.
- Reference `styles.css` and `project-data.json`.
- Render visible project cards using the `project-card` class and display every required project field, including `status`, `recentActivity`, and `priority`.
- Use accessible headings, labels, landmarks, and meaningful status text.
- Handle loading or malformed data with a visible error state; show an empty-state message for empty data.

### Phase 4 — Design and style the dashboard

**Owner:** Designer  
**File assignment:** `app/styles.css`

- Define `.dashboard` and `.project-card`.
- Create a polished responsive card grid with clear hierarchy, readable typography, status badges, priority/risk emphasis, spacing, rounded corners, shadows, sufficient contrast, and visible focus states.
- Do not rely on color alone for status or priority; avoid frameworks and external dependencies.

### Phase 5 — Configure the runnable preview

**Owner:** Coder  
**File assignment:** `.vscode/launch.json`

- Create strict JSON with a configuration named exactly `Run Project Pulse Dashboard`.
- Use `python3 -m http.server 5500`, set working directory to `${workspaceFolder}/app`, and configure `serverReadyAction` to open `http://localhost:%s/index.html`.
- Ensure the browser opens `index.html`, not the server directory listing.

### Phase 6 — Integrate and review

**Owner:** Orchestrator  
**Files:** All four implementation files, read-only review

- Confirm HTML selectors match CSS selectors, data shape matches rendering logic, required fields are visible, and launch working directory/URL are consistent.
- Resolve overlap between Designer and Coder changes before validation.

### Phase 7 — Validate the completed dashboard

**Owner:** Orchestrator, with Coder and Designer support

- Parse both JSON files; inspect HTML references and required selectors; run the named launch configuration; confirm the browser displays Project Pulse and project cards.
- Check responsive layout, focus visibility, contrast, readable spacing, status/priority clarity, long text wrapping, empty data, and data-loading failure behavior.
- Stop the preview server after testing. Do not stage, commit, or push.

## Explicit file assignments and responsibilities

| File | Assigned owner | Responsibility |
| --- | --- | --- |
| `app/index.html` | Coder | Build the semantic page, load the data, and render the required project fields and states. |
| `app/styles.css` | Designer | Implement the responsive visual system, card grid, hierarchy, accessibility states, and status/priority treatment. |
| `app/project-data.json` | Coder | Provide the deterministic project data contract and representative project records. |
| `.vscode/launch.json` | Coder | Provide the strict VS Code launch configuration for the static dashboard preview. |

### Designer responsibilities

- Establish information hierarchy and contributor-oriented visual flow.
- Define card layout, typography, spacing, status badge treatment, and priority/risk affordances.
- Ensure responsive behavior and accessibility.
- Implement only `app/styles.css` unless explicitly assigned another file.
- Report design decisions and remaining visual risks to the Orchestrator.

### Coder responsibilities

- Implement static HTML, JSON data, and VS Code launch configuration within assigned file scope.
- Connect `index.html` to `styles.css` and `project-data.json`; render project cards and required fields deterministically.
- Create strict, valid launch JSON with the required command, working directory, launch name, and `index.html` URL.
- Validate JSON, references, runtime loading, and launch behavior; report changed files, validation results, and remaining risks.

## File dependencies and integration order

- `app/project-data.json` defines the data contract consumed by `app/index.html`.
- `app/index.html` depends on `app/styles.css` for presentation and on valid `app/project-data.json` for runtime rendering.
- `.vscode/launch.json` depends on `app/index.html` existing and serving correctly.
- Integrated browser validation depends on all four files being present.
- No npm packages, external APIs, or build tools are required.

The data contract must be agreed before finalizing HTML rendering. The HTML and
data must be stable before end-to-end integration. `launch.json` is created and
tested after `index.html` exists; final review and browser validation follow
integration.

## Parallel work decisions

After requirements and the JSON field contract are confirmed, Designer may work on `app/styles.css` in parallel with Coder creating `app/project-data.json` and drafting `app/index.html`. Avoid parallel edits to the same file: Designer owns `app/styles.css`; Coder owns the HTML, data, and launch configuration.

The following remain sequential: agree on the data contract before final HTML rendering; stabilize HTML and data before end-to-end integration; create/test `launch.json` after `index.html` exists; perform final review after integration; run browser validation only after all implementation files are present.

## Edge cases and risks

- Missing or malformed JSON must produce a visible error rather than a blank dashboard; empty projects must show an empty state.
- Long names/activity/priority labels must wrap without breaking the grid; unknown future status/priority values must remain readable.
- Narrow screens must not require horizontal scrolling; keyboard users need visible focus indicators.
- Strict JSON must not contain comments or trailing commas.
- Port 5500 conflicts must be documented and handled without silently changing the launch contract.
- The launch URL must explicitly include `/index.html` to avoid a directory listing.

## Validation expectations

Validation is required before the dashboard is considered complete. The
Orchestrator coordinates it, with Coder validating files and runtime behavior
and Designer validating visual and accessibility behavior.

### Static validation

- Verify all required files exist.
- Parse `app/project-data.json` and `.vscode/launch.json` with `python3 -m json.tool`.
- Verify `index.html` contains `Project Pulse`, both asset references, `project-card`, and visible handling for `status`, `recentActivity`, and `priority`.
- Verify `styles.css` contains `.dashboard`, `.project-card`, `border-radius`, and `box-shadow`.
- Verify the data has a top-level `projects` array and all required fields.
- Verify launch configuration contains `Run Project Pulse Dashboard` and `index.html`.

### Runtime and UX validation

- Start `Run Project Pulse Dashboard`, confirm it serves from `app/`, and confirm the browser opens `http://localhost:5500/index.html`.
- Confirm multiple cards display with name, owner, status, recent activity, and priority.
- Test keyboard focus, readable contrast, responsive layout, long text wrapping, empty data, and data-loading failure behavior.

## Open questions

- Prefer runtime JSON rendering so the data file is authoritative rather than duplicating representative markup.
- Standardize a small status/priority vocabulary while ensuring unknown values remain readable.
- Prefer the repository-required `serverReadyAction` URL and default browser behavior.
