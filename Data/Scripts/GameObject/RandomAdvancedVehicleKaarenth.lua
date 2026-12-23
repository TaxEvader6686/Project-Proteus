require("RandomReplaceSpawn")

function Definitions()
    DebugMessage("%s -- In Definitions", tostring(Script))

    Define_State("State_Init", State_Init);
end


function State_Init(message)
    if message == OnEnter then		
		local RandomAdvancedVehicle = {
			{"MTT_Company"},
			{"A6_Prototype_Company"},
			{"Imperial_A4_Juggernaut_Company"},
			{"Imperial_A5_Juggernaut_Company"},
			{"A5_Juggernaut_Company"},
			{"Imperial_A5RX_Company"},
			{"B5_Juggernaut_Company"},
			{"New_Republic_Heavy_Tracker_Company"},
			{"Strikebreaker_Company"},
			{"T4A_Company"},
			{"UT_AT_Speeder_Company"},
			{"Heavy_Recovery_Vehicle_Company"},
			{"A9_Floating_Fortress_Company"},
			{"PX4_Company"},
			{"AT_OT_Walker_Company"},
			{"Canderous_Assault_Tank_Company"},
			{"Terentatek_Company"},
			{"Zsinj_Night_Sister_Company"},
			{"Luxury_Barge_Company"},
			{"Imperial_AT_TE_Walker_Cannoneer_Company"},
			{"Imperial_AT_TE_Walker_Company"},
			{"Imperial_AT_TE_Walker_Support_Company"},
			{"RX200_Falchion_Company"},
			{"Heavy_Rakatan_Annihilator_Company"},
		}
		
		Random_Replacement(Object, RandomAdvancedVehicle, false)
        ScriptExit()
    end
end
