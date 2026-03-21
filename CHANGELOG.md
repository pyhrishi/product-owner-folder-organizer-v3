# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [3.0.0] - 2026-03-21
### Added
- **Tripartite Classification Engine**: Introduced semantic intent detection (e.g., matching "Architecture" keywords) over just file extensions files.
- **Collision Safety**: Non-destructive `-2.ext` incrementer to prevent OS overwriting data.
- **Sprint Auto-Router**: Regex extraction targeting `Sprint X` nomenclature to dynamically create `/Sprints/Sprint_XX/` subfolders natively.

### Changed
- Refactored core `$folders` taxonomy to support generic `Product1`, `Product2` structures.

## [2.0.0] - 2025-08-14
### Added
- Base product-key filtering mapping `ff_` to the Fraud Fighter workspace wrapper.
- Extracted `.zip` support.

### Fixed
- Fixed issue where files inside already sorted subfolders were being recursively moved back to the root.

## [1.0.0] - 2024-11-01
### Added
- Initial proof of concept script to move `.pdf` and `.docx` out of OS Downloads natively.
