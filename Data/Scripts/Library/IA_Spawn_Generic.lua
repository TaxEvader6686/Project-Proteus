require("PGSpawnUnits")

function IA_Spawn(dummy_name, script_name, marker_name_in, faction_name_in) -- FotR_Enhanced ; added support for IA Land
	local game_mode = Get_Game_Mode()
	if game_mode == "Galactic" then
		ScriptExit()
	end

	local spawn_object_type = Find_Object_Type(string.sub(dummy_name,4)) --Trim "IA_" off the front
	local type_name = "INSTANTACTION_MARKER_"
	if game_mode == "Land" then
		type_name = "INSTANTACTION_LAND_MARKER_"
	end
	local marker_name = ""
	if marker_name_in then
		marker_name = marker_name_in
	else
		local pos_s, pos_e = string.find(script_name, "Add_InstantActionUnit_")
		marker_name = string.sub(script_name,pos_e+1)
	end

	local faction_name = GlobalValue.Get("IA_FACTION")
	if faction_name then
		--this space intentionally left blank
	elseif faction_name_in then
		faction_name = faction_name_in
	else
		faction_name = string.gsub(marker_name,"%d","")
	end
	local landing_anim = GlobalValue.Get("LANDING_ANIM")
	if landing_anim then
		Reinforce_Unit(spawn_object_type, Find_First_Object(type_name..string.upper(marker_name)), Find_Player(faction_name))
	else
		Spawn_Unit(spawn_object_type, Find_First_Object(type_name..string.upper(marker_name)), Find_Player(faction_name))
	end
	ScriptExit()
end

--[[
function IA_Spawn_Land(dummy_name, script_name, marker_name_in, faction_name_in)
	if Get_Game_Mode() ~= "Land" then
		ScriptExit()
	end

	local spawn_object_type = Find_Object_Type(string.sub(dummy_name,4)) Trim "IA_" off the front

	local marker_name = ""
	if marker_name_in then
		marker_name = marker_name_in
	else
		local pos_s, pos_e = string.find(script_name,"Add_InstantActionUnit_Land_")
		marker_name = string.sub(script_name,pos_e+1)
	end

	local faction_name = GlobalValue.Get("IA_FACTION")
	if faction_name then
		this space intentionally left blank
	elseif faction_name_in then
		faction_name = faction_name_in
	else
		faction_name = string.gsub(marker_name,"%d","")
	end
	
	ScriptExit()
end
]]