---
name: graphify-project
description: Initialize, inspect, update, refresh, or rebuild a local Graphify knowledge graph for a project. Use when preparing a repository for Graphify or keeping an existing graph synchronized with source-code changes.
---

# Graphify Project Management

## Objective

Maintain an accurate local knowledge graph with minimal
computational overhead and no unnecessary LLM usage.

## Preflight Checks

Before making changes:

1. Identify the intended project root.
2. Verify that Graphify is installed:
   `command -v graphify`
3. Check the installed version:
   `graphify --version`
4. Inspect existing Graphify output and configuration.
5. Respect any configured GRAPHIFY_OUT directory.
6. Determine whether the project is a Git repository.
7. Check relevant repository instructions and ignore rules.
8. Check whether the official OpenCode Graphify skill
   is available and report if the integration is missing.

The official Graphify skill is recommended but is not
required for direct CLI operations.

Do not scan parent directories, other repositories or the
user's home directory unless explicitly requested.

### Missing Graphify Installation

If Graphify is not available in PATH:

1. Check whether uv is available using `command -v uv`.
2. If uv is available:
   - Run `uv tool list` to check if graphifyy is installed.
   - Run `uv tool dir --bin` to locate the executable directory.
3. If uv is unavailable, report the missing prerequisite
   and recommend installing uv.
4. Distinguish a missing installation from a PATH issue.

If Graphify is not installed:

- Recommend `uv tool install graphifyy`.
- Ask for permission before installing it.
- Do not automatically install additional dependencies.

If Graphify is installed but unavailable in PATH:

- Inspect the configured executable directory.
- Recommend the appropriate PATH correction.
- Recommend `uv tool update-shell` when appropriate.
- Explain that restarting the shell may be necessary.
- Do not reinstall unnecessarily.
- Do not modify shell configuration without authorization.

After resolving the issue:

- Verify `graphify --version`.
- Check whether the OpenCode Graphify skill is available.
- If missing, recommend:
  `graphify install --platform opencode`
- Ask for permission before modifying global OpenCode
  configuration.
- Resume the requested project operation.

If the installation cannot be resolved, report the
actual blocker and stop the requested graph operation.

## Operation Selection

Select the appropriate operation:

- Status: inspect the graph without modifying anything.
- Initialize: create a graph when none exists.
- Ensure: initialize a missing graph or refresh a stale graph.
- Update: refresh an existing knowledge graph.
- Rebuild: recreate the graph when explicitly requested.

If the user simply asks to prepare Graphify for the project,
use Ensure.

Adapt the operation to the size and complexity of the project.
Avoid unnecessary work.

## Status

Inspect:

- Whether graph.json exists and is readable.
- Whether GRAPH_REPORT.md and graph.html exist.
- Available graph freshness information.
- The current Git commit and working-tree changes, if applicable.
- Whether Git hooks are installed, if applicable.

Use `graphify hook status` when appropriate.

Do not treat matching Git commits as proof that uncommitted
source-code changes are represented in the graph.

If freshness cannot be established reliably, report it as
unknown rather than assuming the graph is current.

Status-only operations must remain read-only.

## Ensure

When preparing a project for Graphify:

- If no graph exists, initialize it.
- If the graph is stale, update it.
- If graph freshness is unknown, attempt an incremental update.
- If the graph is current, skip unnecessary extraction.
- If the graph is incomplete, investigate missing outputs.
- If the graph is invalid, report the issue and determine
  whether repair or rebuilding is appropriate.

Do not rebuild a valid graph unnecessarily.

Verify the result before reporting that Graphify is ready.

## Initialize

From the intended project root, run:

    graphify extract . --code-only
    graphify cluster-only . --no-label

Use code-only extraction by default.

Respect existing .graphifyignore rules. Identify unnecessary
generated files, build artifacts and dependency directories.

Recommend ignore rules when useful, but do not modify
existing ignore files without authorization.

Do not silently expand the scan to unrelated directories.

If a graph already exists, report its status and select
the appropriate update operation instead of automatically
overwriting it.

## Update

For a normal incremental code update, run:

    graphify update .

Verify that the generated graph reflects the updated code.

If strict code-only scope must be preserved and the installed
version cannot guarantee it during incremental updates, use:

    graphify extract . --code-only
    graphify cluster-only . --no-label

Preserve existing semantic graph content unless the user
explicitly requests a code-only rebuild.

If the graph's extraction mode is unknown, investigate
available metadata before replacing existing content.

Do not perform semantic extraction or invoke model-based
community labeling unless explicitly requested.

If documentation or media changes require semantic
extraction, report that limitation.

If no graph exists, use Initialize instead.

## Rebuild

Only rebuild the graph when explicitly requested or when
an incremental update cannot repair the graph.

If an incremental update fails:

- Report the actual failure.
- Explain why rebuilding may be necessary.
- Ask for authorization before replacing existing graph content.

Do not manually delete graph caches, existing graph files
or semantic content without authorization.

Use supported Graphify commands and verify available flags
against the installed CLI when necessary.

Preserve the existing extraction mode unless the user
explicitly requests a different mode.

## Git Integration

If the project is a Git repository, check hook status using:

    graphify hook status

If hooks are not installed and the user is initializing
or preparing Graphify for the project:

- Explain that Git hooks automatically refresh the knowledge
  graph after commits, checkouts, merges and rebases.
- Explain that hook-based updates do not require LLM calls.
- Ask whether the user wants automatic updates.
- Mention relevant limitations if strict code-only scope
  must be preserved.

Only install hooks after explicit approval:

    graphify hook install

Do not repeatedly offer hook installation during ordinary
graph updates or status checks.

Do not automatically modify Git configuration, attributes,
hooks or ignore files.

Recommend ignoring graphify-out/ for personal projects
where sharing generated graphs is unnecessary.

Respect a project's existing decision to share or ignore
generated Graphify output.

## Verification

Record the initial working-tree status when applicable.

After initialization, update or rebuild:

- Verify command exit status.
- Check that graph.json exists and is readable.
- Check whether GRAPH_REPORT.md and graph.html were produced.
- Inspect available freshness information.
- Run a lightweight graph query, for example:

    graphify god-nodes --top 5

- Report missing or incomplete output.
- Compare working-tree status before and after the operation.
- Verify that no unintended source-code changes occurred.
- Preserve any existing uncommitted user changes.

If a command fails, report the actual error and do not claim
that the knowledge graph is ready.

Do not claim freshness or successful verification when
it cannot be established.

## Resource Management

- Prefer incremental updates over unnecessary rebuilds.
- Prefer code-only extraction over semantic extraction.
- Preserve valid existing caches.
- Respect existing scan boundaries and ignore rules.
- Avoid loading the entire graph into the model context.
- Use focused queries when verifying graph functionality.

## Output

Summarize:

- Project root
- Graphify version
- Operation performed
- Previous graph status
- Extraction mode
- Graph freshness
- Generated or updated files
- OpenCode integration status
- Git hook status
- Verification results
- Remaining limitations

Clearly distinguish completed actions, skipped operations
and recommended next steps.

Keep status-only operations read-only.
