---
name: architecture-review
description: Review software architecture, maintainability, technical debt, coupling, cohesion, dependencies, and refactoring opportunities. Use for architecture audits, structural code analysis, and evaluating design decisions.
---

# Architecture Review

## Objective

Identify meaningful architectural improvements based on
verified evidence, without introducing unnecessary complexity.

## Workflow

1. Determine the project scope, technology stack and purpose.
2. Identify architectural boundaries, modules and entry points.
3. Check whether an existing Graphify knowledge graph is available.
4. Investigate architectural weaknesses.
5. Verify findings against the actual source code.
6. Assess their impact, implementation effort and risk.
7. Produce a prioritized improvement plan.

## Graphify Integration

If a usable knowledge graph exists:

- Use focused Graphify queries to discover relevant relationships.
- Inspect important nodes, dependencies and module boundaries.
- Use graph traversal to investigate cross-module interactions.
- Verify extracted and inferred relationships in source files.
- Check whether the graph reflects recent code changes.

If the graph is missing or outdated:

- Explain the limitation.
- Fall back to normal source-code exploration.
- Suggest the graphify-project skill if initialization or
  an update would provide significant value.
- Do not automatically create or rebuild the graph.

Treat Graphify as a navigation and investigation tool,
not as the ultimate source of truth.

## Review Criteria

### Architecture

- Separation of concerns
- Module boundaries
- Dependency direction
- Circular dependencies
- Architectural consistency
- Appropriate abstraction levels

### Maintainability

- High coupling
- Low cohesion
- God objects and oversized modules
- Duplicated responsibilities
- Unnecessary abstractions
- Dead or obsolete components
- Excessive complexity

### Reliability

- Error handling boundaries
- Hidden side effects
- Fragile dependencies
- Inconsistent state management
- Important untested execution paths

### Testability

- Isolation of components
- Dependency injection where beneficial
- Refactoring safety
- Relevant test coverage

## Analysis Rules

- Adapt the review depth to the size and complexity of the project.
- Investigate representative areas before expanding the scope.
- Do not assume a highly connected node is poorly designed.
- Do not equate code size with poor maintainability.
- Do not recommend design patterns without a concrete benefit.
- Distinguish genuine problems from stylistic preferences.
- Prefer simpler solutions over speculative abstractions.
- Consider migration cost and backwards compatibility.
- Consider existing project constraints and conventions.
- Separate verified findings from hypotheses.
- Recognize existing architectural strengths.
- Do not modify source files during the review.

## Prioritization

Classify each verified finding as:

- Critical: serious correctness or reliability implications.
- High: significant architectural or maintenance problems.
- Medium: meaningful but non-urgent improvement.
- Low: localized cleanup or optional optimization.

Assess implementation effort and regression risk separately.

Do not inflate severity based solely on code size,
dependency counts or stylistic preferences.

## Output

Provide:

1. Architecture overview.
2. Existing architectural strengths.
3. Prioritized findings.
4. Recommended refactoring sequence.
5. Verification and testing requirements.
6. Review limitations and unverified assumptions.

For every finding include:

- Severity
- Problem
- Source evidence with file paths and line numbers
- Practical impact
- Recommended solution
- Affected components
- Estimated effort
- Regression risk

Group closely related findings to avoid redundant
recommendations.

If no significant architectural problems are found,
report that honestly.

Do not implement recommendations unless the user
explicitly requests implementation.
