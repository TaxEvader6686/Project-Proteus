--//////////////////////////////////////////////////////////////////////////////////////
-- Add Units to the reinforcement pool// This script is part of the Survival Mode
-- � Pox
--//////////////////////////////////////////////////////////////////////////////////////

require("PGBase")
require("PGStateMachine")
require("PGStoryMode")
require("eawx-util/MissionUtil")

function Definitions()
	
	DebugMessage("%s -- In Definitions", tostring(Script))

	Define_State("State_Init", State_Init);


end


function State_Init(message)
	if message == OnEnter then
		if Get_Game_Mode() == "Galactic" then
			ScriptExit()
		end
		local setterName = Object.Get_Type().Get_Name()
		local factionName = string.gsub(setterName, "IA_SET_", "")
		GlobalValue.Set("IA_FACTION", factionName)
		if factionName == "IMPERIAL_PROTEUS" then -- Project Proteus
			local proteus_groups = {
			[1]	 = {"ANTEMERIDIAS", "Antemeridian Sector"},
			[2]	 = {"ARDA", "Imperial Arda"},
			[3]	 = {"BAKURA", "Imperial Bakura"},
			[4]	 = {"BRAK", "Brak Sector"},
			[5]	 = {"CATO_NEIMOIDIA", "Imperial Neimoidia"},
			[6]	 = {"CIUTRIC_HEGEMONY", "Ciutric Hegemony"},
			[7]	 = {"DASTA", "D'Astan Sector"},
			[8]	 = {"ELROOD", "Elrood Sector"},
			[9]	 = {"GAROS",  "Imperial Garos"},
			[10] = {"HAMMERS", "Imperial Hammers"},
			[11] = {"IMPERIAL_LIANNA", "Imperial Lianna"},
			[12] = {"ISECTOR",  "I-sector"},
			[13] = {"JARDEEN", "Imperial Jardeen"},
			[14] = {"KAARENTH_DISSENSION", "Kaarenth Dissension"},
			[15] = {"KAMINO", "Imperial Kamino"},
			[16] = {"KASHYYYK", "Imperial Kashyyyk"},
			[17] = {"KUAT", "Kuat Sector"},
			[18] = {"LAMBDA", "Lambda Sector"},
			[19] = {"LUMIYA", "Lumiya's Sith"},
			[20] = {"MAELSTROM", "Maelstrom Command"},
			[21] = {"NABOO", "Imperial Naboo"},
			[22] = {"PRAKITH", "Protectorate of Prakith"},
			[23] = {"PRENTIOCH", "Prentioch's Dominion"},
			[24] = {"PROPHETS", "Prophets of the Dark Side"},
			[25] = {"PROTECTORATE",  "The Protectorate"},
			[26] = {"QUINTAD", "The Quintad"},
			[27] = {"RADAMA", "Imperial Ord Radama"},
			[28] = {"RAYTER", "Rayter Sector"},
			[29] = {"RESTORED_EMPIRE", "Restored Empire"},
			[30] = {"SECTOR_5", "Sector 5"},
			[31] = {"SELLASAS", "Imperial Sellasas"},
			[32] = {"SHADOWSPAWN", "Shadow Realm"},
			[33] = {"TAGGE", "House of Tagge"},
			[34] = {"TAMARIN", "Tamarin Sector"},
			[35] = {"TAPANI", "Tapani Sector"},
			[36] = {"TIERFON", "Tierfon Sector"},
			[37] = {"VOGEL", "Dustig Oversector"},
			[38] = {"WESSEX", "Relgim Oversector"},
			[39] = {"WILD_SPACE", "Delurin's Empire"},
			[40] = {"ZAARIN_REMNANTS", "Zaarin Remnants"},
			[41] = {"ZERO_COMMAND", "Zero Command"},
			[42] = {"ZSINJ_REMNANTS", "Zsinj Remnants"},
			-- Project Proteus Originals
			[43] = {"ANAXES", "Azure Hammer Command"},
			[44] = {"ALLIED_TION", "Allied Tion Sector"},
			[45] = {"BALMORRA", "Independent Balmorra"},
			[46] = {"BATCH", "Batch's Empire"},
			[47] = {"BRANDEI", "Thrawn Remnants"},
			[48] = {"BORMEA", "Bormea Sector Command"},
			[49] = {"CARIDA", "Imperial Carida"},
			[50] = {"CENTRALITY", "Imperial Centrality"},
			[51] = {"COMPNOR", "COMPNOR"},
			[52] = {"DROMMEL", "Oplovis Sector"},
			[53] = {"EMPIRE_REBORN", "Empire Reborn"},
			[54] = {"FEL", "Imperial Brentaal"},
			[55] = {"GRUNGER", "Grunger's Empire"},
			[56] = {"LANOX", "Imperial Loyalists"},
			[57] = {"MINOS", "Minos Cluster"},
			[58] = {"NIVERS", "Nivers' Empire"},
			[59] = {"PRAJI", "Imperial Kaikielius"},
			[60] = {"RENDILI", "Imperial Rendili"},
			[61] = {"SCREED", "Screed's Empire"},
			[62] = {"SECOND_IMPERIUM", "Second Imperium"},
			[63] = {"STORM_COMMANDOS", "Storm Commandos"},
			[64] = {"TATOOINE", "Imperial Tatooine"},
			[65] = {"THORN", "Thorn's Empire"},
			[66] = {"THARKUS", "Tharkus's Empire"},
			[67] = {"TRAX", "Trax Sector"},
			[68] = {"VEERS", "Blizzard Force"},
			[69] = {"X1", "X1's Empire"},
			}
		
			local index = GlobalValue.Get("CURRENT_PROTEUS_INDEX")
			index = index + 1
			if index > table.getn(proteus_groups) then
				index = 1
			end
			local proteus_group_name = proteus_groups[index][1]
			local proteus_friendly_name = proteus_groups[index][2]
			GlobalValue.Set("PROTEUS_GROUP_NAME",proteus_group_name)
			StoryUtil.ShowScreenText("Imperial Proteus group set to "..proteus_friendly_name..". Group: "..tostring(index).." / "..tostring(table.getn(proteus_groups)), 10, nil, {r=255, g=255, b=255})
			GlobalValue.Set("CURRENT_PROTEUS_INDEX", index)
		end

		ScriptExit()
		
	end
end