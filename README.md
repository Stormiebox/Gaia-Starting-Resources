# Gaia Starting Resources

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)

Skip the early-game grind and jump straight into building your fleet.

## 🚀 What this mod does

On **new player data creation**, this mod grants:

- **500,000 Credits**
- **45,000 Iron**
- **35,000 Titanium**
- **10,000 Naonite**
- **Building Knowledge Tier II (Titanium)** item
- **Building Knowledge Tier III (Naonite)** item

> **Note:** The knowledge items are added directly to the player's inventory and are **not auto-consumed**. Players can activate them manually when ready.

---

## ⚠️ Important Behavior (By Design)

This mod triggers on **newly created player data** only.

If a player profile already exists in the save/galaxy, rewards are not re-granted unless that player data is deleted and recreated. This is intentional to avoid repeated reward abuse.

The mod uses a one-time player flag:
- `gaia_starting_resources_granted`

This ensures rewards are only applied once per player data.

---

## 🛠️ Revamp Overview (Why this update matters)

Older versions used a full replacement of `data/scripts/server/factions.lua`. That approach caused compatibility problems with other mods that touched the same file and made maintenance harder.

### New Approach (Modernized & Compatible)

This version is rebuilt to be highly vanilla/mod-friendly by using Avorion's script extension behavior:
- The mod provides a script fragment at `data/scripts/server/factions.lua`.
- Vanilla `initializePlayer` is preserved and executed first.
- Gaia bonus logic is applied safely *after* vanilla initialization.

**In practice, this means:**
- ✅ Vanilla start flow remains intact.
- ✅ Vastly improved interoperability with mods that also extend server scripts.
- ✅ Easier long-term maintenance.

---

## 🏗️ Building Progression Notes

A key bug addressed during the revamp was the "4-slot lock" issue. Unlocking `maxBuildableMaterial` alone was not enough to guarantee expected socket progression behavior in all cases.

**Current Solution:**
The mod now grants proper Building Knowledge items (Titanium + Naonite). This aligns perfectly with vanilla progression systems and correctly supports progression beyond the initial 4-slot stage when the knowledge is used.

---

## 🤝 Compatibility

- Designed for Avorion 2.5+ behavior.
- Much more compatible than old full-overwrite releases.
- As with any script extension mod, rare conflicts are still possible if another mod fully overrides or heavily rewires the exact same initialization flow, but general compatibility is extremely high.

---

## 📥 Installation (Manual)

1. Place the mod folder in:
   - `%AppData%\Avorion\mods\` (Windows)
   - `~/.avorion/mods/` (Linux)
2. Enable it in **Settings → Mods**.

### Notes for Server Owners

Because rewards are one-time per player data, this mod is safest when enabled *before* players create their characters in a fresh or planned environment. If a player asks why they did not receive rewards, verify they are actually on newly created player data.

---

## 📜 Credits

Created and maintained by Stormbox.
