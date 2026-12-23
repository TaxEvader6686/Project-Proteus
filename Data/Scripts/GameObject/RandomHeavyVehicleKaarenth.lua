require("RandomReplaceSpawn")

function Definitions()
    DebugMessage("%s -- In Definitions", tostring(Script))

    Define_State("State_Init", State_Init);
end


function State_Init(message)
    if message == OnEnter then		
		local RandomHeavyVehicle = {
		{"1HB_Tank_Company"},
		{"Imperial_AAT_Company"},
		{"AAT_Company"},
		{"PDF_AAT_Company"},
		{"HAGM_Company"},
		{"GAT_Company"},
		{"Light_Rakatan_Annihilator_Company"},
		{"Persuader_Company"},
		{"Riot_Persuader_Company"},
		{"Imperial_TX130S_Company"},
		{"Imperial_TX130T_Company"},
		{"Imperial_APC_Company"},
		{"Imperial_AT_AP_Walker_Company"},
		{"SA5_Company_Early_Company"},
		{"Swift_Assault_5_Company"},
		{"S_1_Firehawke_Company"},
		{"Imperial_TNT_Company"},
		{"TIE_Crawler_Company"},
		{"Freerunner_Early_Company"},
		{"Freerunner_Assault_Company"},
		{"New_Republic_Freerunner_Company"},
		{"T3A_Company"},
		{"New_Republic_T3B_Company"},
		{"WLO5_Tank_Company"},
		{"Hutt_Pod_Walker_Company"},
		{"MAL_Rocket_Vehicle_Company"},
		{"Imperial_Heavy_Mobile_Artillery_Company"},
		{"New_Republic_MPTL_Company"},
		{"Imperial_Light_Mobile_Artillery_Company"},
		{"Imperial_Missile_Artillery_Company"},
		{"CA_Artillery_Company"},
		{"SPMAT_Company"},
		{"SPMAG_Walker_Company"},
		{"AV_7_Company"},
		{"Chiss_OMPAI_Company"},
		{"Umbaran_Hover_Tank_Company"},

		}
		
		Random_Replacement(Object, RandomHeavyVehicle, false)
        ScriptExit()
    end
end
