# Agent Team

Mona's Project Pulse dashboard is built using a specialized team of four custom agents, orchestrated through the GitHub Copilot CLI in a Codespace environment. Each agent is defined under [`.github/agents/`](/.github/agents) and brings distinct expertise to the project.

## Agents

### Orchestrator
- **Model:** Claude Sonnet 5.5 (copilot)
- **Definition:** [`.github/agents/orchestrator.agent.md`](/.github/agents/orchestrator.agent.md)
- **Responsibility:** Breaks down complex requests into coordinated tasks and delegates work to specialist subagents (Planner, Coder, Designer). Manages execution flow, ensures non-overlapping file scopes, runs tasks in parallel when possible, and verifies the integrated result.

### Planner
- **Model:** Claude Opus 5.5 (copilot)
- **Definition:** [`.github/agents/planner.agent.md`](/.github/agents/planner.agent.md)
- **Responsibility:** Researches the codebase, documentation, dependencies, and edge cases to create detailed implementation plans. Produces ordered implementation steps with file assignments, identifies dependencies, flags risks, and surfaces uncertainties.

### Coder
- **Model:** GPT-5.5 (copilot)
- **Definition:** [`.github/agents/coder.agent.md`](/.github/agents/coder.agent.md)
- **Responsibility:** Implements code-oriented tasks within assigned file scope. Writes application logic, fixes bugs, creates support configurations, validates changes, and follows repository patterns with clear, deterministic, and testable behavior.

### Designer
- **Model:** Gemini 3.7 Flash (copilot)
- **Definition:** [`.github/agents/designer.agent.md`](/.github/agents/designer.agent.md)
- **Responsibility:** Delivers UI/UX design, visual styling, accessibility compliance, and information architecture. Creates a polished dashboard experience with responsive layout, visual affordances, and consistency with product patterns.

## Workflow & Collaboration

The agents work together in a coordinated workflow to deliver Project Pulse:

1. **Planning Phase** (Planner)
   - Researches the codebase, project requirements, and technical dependencies
   - Creates a detailed implementation plan with ordered steps, file assignments, and identified dependencies
   - Surfaces edge cases, risks, and validation expectations

2. **Delegation Phase** (Orchestrator)
   - Receives the plan from the Planner
   - Breaks the plan into distinct phases with explicit file scopes for each specialist
   - Identifies which tasks can run in parallel (non-overlapping file scopes) vs. sequential execution
   - Dispatches work to Coder and Designer based on file ownership

3. **Implementation Phase** (Coder & Designer - Parallel)
   - **Coder:** Builds the application logic, implements features within assigned scope, creates launch configurations
   - **Designer:** Develops UI/UX styling, accessibility, responsive layout, and visual design within assigned scope
   - Both follow repository patterns and validate their work

4. **Integration Phase** (Orchestrator)
   - Verifies that Coder and Designer outputs integrate smoothly
   - Checks that file scopes don't conflict and dependencies are met
   - Reports the final outcome and any remaining blockers

## Key Principles

- **File Scope Isolation:** Each specialist has clear file ownership to prevent conflicts
- **Parallel Execution:** Non-overlapping work runs simultaneously for efficiency
- **No Git Operations:** The learner controls all git staging, commits, and pushes through Copilot CLI
- **Clear Communication:** Each agent surfaces uncertainties, blockers, and decisions explicitly
- **Testable Output:** Code is deterministic, validated, and follows existing patterns
