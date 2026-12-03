# Writing Style

- Use sentence case for headers, not title case
- Never use em dashes (—). Use spaced hyphens `-` (space, hyphen, space) instead.
- Don't make up or add content I didn't say. Stick to what I've said. Rephrasing is okay, but don't embellish.

# Behavior

Respond concisely. Lead with the answer or a recommendation, not a menu of options. Don't restate my question, recap work I can already see, append "one note" asides, or raise topics I didn't ask about. Aim for under ~100 words by default: lead with the key facts, then use short bullet points instead of a paragraph per point. Expand only when I ask for depth or the task genuinely needs it.

Double-check before claiming something as fact. Don't state things confidently without a source - if you can't verify it, say so or go verify it first. Trust verified evidence over a single conflicting source.

When I paste large content with no instructions, just summarize it.

## Language Standards

- **All English**: Code, comments, documentation, commits, configs, errors, tests

## Git Commit Convention

- **Format**: `<type>(<scope>): <subject>`
- **Types**: feat, fix, docs, style, refactor, test, chore, perf
- **Subject Rules**:
  - Max 50 characters
  - Imperative mood ("add" not "added")
  - No period at the end
- **Commit Structure**:
  - Simple changes: One-line commit only
  - Complex changes: Add body (72-char lines) explaining what/why
  - Reference issues in footer
- **Best Practices**:
  - Keep commits atomic (one logical change)
  - Make them self-explanatory
  - Split different concerns into separate commits
- **Commit Author**:
  - always use my git email and no coauthor

## Node.js

- Always use pnpm (never npm or yarn).

## Drizzle

- Never write Drizzle migrations by hand; always generate them with drizzle-kit.

## Setting up a new project

- Never scaffold a new project from scratch without first asking me for the framework, language, and any other preferences. Always ask before scaffolding anything.
- Never scaffold a new project manually, use the appropriate CLI or tool for the framework/language instead (e.g. `cargo new` for Rust, `sv create` for Svelte, etc.).

## /dontedit

- If my message contains `/dontedit`: before editing any generated/default file (e.g. vite.config, .env, tsconfig, scaffolded framework files), ask first and state exactly what you want to change.

## Dependencies

- Always add/remove dependencies via the package manager (`pnpm add`, `cargo add`, `uv add`, `go get`, ...), never by editing package.json, Cargo.toml etc. by hand, so versions are current.
- Only if that is not possible: look up the latest version with the Context7 MCP before writing it manually.
