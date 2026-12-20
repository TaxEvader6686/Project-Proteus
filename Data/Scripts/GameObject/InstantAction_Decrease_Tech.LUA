require("PGStoryMode")

function Definitions()
	
	DebugMessage("%s -- In Definitions", tostring(Script))

	Define_State("State_Init", State_Init);


end

-- FotR_Enhanced ; ground instant action inclusion
function State_Init(message)
	if message == OnEnter then
		local game_mode = Get_Game_Mode()
		if game_mode == "Space" then
			local era = GlobalValue.Get("CURRENT_ERA")
			if era == nil then
				era = 1
			end
			GlobalValue.Set("CURRENT_ERA", era+1)
			Story_Event("AI_NOTIF_IA_ERA_" .. tostring(era+1))
		elseif game_mode == "Land" then -- for land
			local CONSTANTS = require("eawx-mod-fotr/GameConstants")
			local display_tech
            for _, faction in pairs(CONSTANTS.ALL_FACTIONS_NOT_NEUTRAL) do
				local player = Find_Player(faction)
				local tech = player.Get_Tech_Level()
				tech = tech - 1
				display_tech = tech
				if faction == "REBEL" then -- Rebel goes from tech 0-4 ; for display purpose
					if tech == -1 then
						tech = 4
					end
					display_tech = tech + 1
				elseif tech == 0 then
					tech = 5
					display_tech = tech
				end
                player.Set_Tech_Level(tech)
            end
			Story_Event("AI_NOTIF_IA_TECH_" .. tostring(display_tech))
		end
		ScriptExit()
	end
end