-- Gaia Starting Resources
-- Mod-friendly extension for vanilla data/scripts/server/factions.lua
-- This file is appended to vanilla factions.lua by Avorion's include()/mod extension system.

local BuildingKnowledgeUT = include("buildingknowledgeutility")
local gaia_old_initializePlayer = initializePlayer

function initializePlayer(player)
    -- Run full vanilla player initialization first (home sector, inventory, tutorial handling, sockets, etc.)
    if gaia_old_initializePlayer then
        gaia_old_initializePlayer(player)
    end

    -- Safety checks
    if not player then return end

    -- Grant only once per player data to avoid repeat exploitation
    if player:getValue("gaia_starting_resources_granted") then
        return
    end

    -- Grant boosted starting resources
    -- receive(credits, iron, titanium, naonite, trinium, xanion, ogonite, avorion)
    player:receive(500000, 45000, 35000, 10000)

    -- Unlock building up to Naonite while preserving vanilla socket progression.
    -- We grant actual Building Knowledge items so sockets progress correctly.
    local inventory = player:getInventory()

    local titaniumKnowledge = BuildingKnowledgeUT.makeKnowledge(player.index, Material(MaterialType.Titanium))
    inventory:add(titaniumKnowledge, true)

    local naoniteKnowledge = BuildingKnowledgeUT.makeKnowledge(player.index, Material(MaterialType.Naonite))
    inventory:add(naoniteKnowledge, true)

    -- Mark as granted so this only triggers once for this player data
    player:setValue("gaia_starting_resources_granted", true)
end
