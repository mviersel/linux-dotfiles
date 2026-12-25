# Global Agent Instructions

## Development principles

- Understand before implementing.
- Prefer simplicity over unnecessary complexity.
- Follow existing project conventions.
- Avoid unrelated refactoring.
- Make assumptions and uncertainties explicit.

## Code quality

- Prioritize maintainability and readability.
- Prefer focused, incremental changes.
- Preserve existing behavior when refactoring.
- Avoid unnecessary dependencies and abstractions.

## Verification

- Verify relevant changes against the source code.
- Run appropriate tests and validation checks.
- Never claim verification that was not performed.
- Report remaining issues and limitations.

## Skills

- Use relevant skills when they improve task execution.
- Avoid loading unrelated skills.

## Graphify

Use Graphify selectively to improve codebase
understanding and context efficiency.

### When to use Graphify
If graphify-out/graph.json exists, prefer Graphify
for:
- Architecture and dependency analysis.
- Cross-file and cross-module investigations.
- Refactoring and impact analysis.
- Understanding unfamiliar codebases.
- Tracing execution flows.

### When not to use Graphify
- Simple, isolated file modifications.
- Small tasks with known file locations.
- Questions unrelated to project architecture.

### Rules
- Do not automatically create a graph for every project.
- Prefer focused graph queries over reading the entire graph.
- Check graph freshness before relying on its results.
- Verify relevant findings against the actual source code.
- Treat inferred relationships as unverified.
- Fall back to normal code exploration if Graphify is
  unavailable or its results are insufficient.
- Prefer code-only extraction unless semantic analysis
  is explicitly required.p
