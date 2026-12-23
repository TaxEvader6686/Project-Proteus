require("RandomReplaceSpawn")

function Definitions()
    DebugMessage("%s -- In Definitions", tostring(Script))

    Define_State("State_Init", State_Init);
end


function State_Init(message)
    if message == OnEnter then		
		local RandomAirSpeeder = {
			{"HAET_Company"},
			{"INT4_Company"},
			{"Imperial_Gaba18_Company"},
			{"Deathhawk_Company"},
			{"Imperial_Dropship_Transport_Company"},
			{"Imperial_LAAT_Company"},
			{"MAAT_Company"},
			{"New_Republic_T47_Airspeeder_Company"},
			{"New_Republic_Gallofree_HTT_Company"},
			{"Storm_Cloud_Car_Company"},
			{"Skyhopper_Security_Company"},
			{"Skyhopper_Primitive_Company"},
			{"Skyhopper_Antivehicle_Company"},
			{"Skyhopper_Company"},
			{"Hutt_AST5_Company"},
			{"Hutt_Guardian_5E_Speeder_Company"},
			{"Talon_Cloud_Car_Company"},
			{"Talon_Flamestrike_Cloud_Car_Company"},
			{"Imperial_VAAT_Company"},
			{"HMP_Company"},
			{"Wookiee_Flutter_Company"},
			{"SX20_Company"},
			{"JX30_Company"},
			{"Chiss_AirStraeker_Company"},

		}
		
		Random_Replacement(Object, RandomAirSpeeder, false)
        ScriptExit()
    end
end
