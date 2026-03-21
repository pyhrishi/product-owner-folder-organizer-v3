# Contributing to Elite Organizer v3

We love your input! We want to make contributing to this project as easy and transparent as possible, whether it's:
- Reporting a bug
- Discussing the current state of the file routing logic
- Submitting a fix
- Proposing new features

## Our Development Process
We use GitHub flow. All script changes happen through Pull Requests (PRs).

1. **Fork the repo** and create your branch from `main`.
2. **If you've added new logic** to `advanced_organizer_v3.ps1`, ensure it is robust against collisions (`Safe-Move`).
3. **If you've changed architectures**, update `ARCHITECTURE.md` and `PRD.md`.
4. **Test the script locally** (using `$dryRun = $true`).
5. **Issue that PR!**

## Branching Strategy
- `main` is our production-ready branch.
- Feature branches should follow the naming convention: `feature/short-description` or `bugfix/issue-number`.

## Pull Request Guidelines
- Always link the PR to an active GitHub Issue.
- Include a summary of the changes and the problem it prioritizes and solves.
- Provide log output snippets if making complex routing updates.

## Any Contributions you make will be under the MIT Software License
In short, when you submit code changes, your submissions are understood to be under the same [MIT License](LICENSE) that covers the project.
