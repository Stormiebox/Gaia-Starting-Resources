# Changelog

All notable changes to this project will be documented in this file.

## [Revamp Release] - 2026-05

### Summary

This release completely overhauls the mod architecture to be more vanilla-friendly and highly mod-compatible, while preserving the intended starting boost design.

### Added

- Added a one-time player grant gate using the persistent player value: `gaia_starting_resources_granted`.
- Added granting of physical Building Knowledge items at player creation (Titanium and Naonite).
- Added standard project documentation (`README.md`, `CHANGELOG.md`).

### Changed

- Reworked startup logic to avoid maintaining a full custom copy of vanilla logic behavior.
- Preserved vanilla `initializePlayer` flow, applying Gaia reward logic afterward as a proper script extension.
- Changed knowledge handling strategy: Instead of forcing material unlocks and auto-activating knowledge, the mod now grants knowledge items to the inventory and lets players activate them manually.
- Kept the one-time grant design strictly focused on **new player data** only.

### Fixed

- Fixed the "4-slot lock" progression issue context by switching to the proper Building Knowledge item grant flow instead of only setting max buildable material.
- Fixed nil reference error: `attempt to index global 'BuildingKnowledgeUT' (a nil value)`. Root cause was an unassigned include result; fixed via `local BuildingKnowledgeUT = include("buildingknowledgeutility")`.
- Removed auto-consume calls (`titaniumKnowledge:activate()` and `naoniteKnowledge:activate()`) that were unnecessary/risky during player creation.

### Compatibility Improvements

- Drastically reduced hard conflict risk versus the old approach that depended on broad `factions.lua` overwrites.
- Improved code maintainability and future patchability.
