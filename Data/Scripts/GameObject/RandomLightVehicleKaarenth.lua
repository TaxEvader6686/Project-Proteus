require("RandomReplaceSpawn")

function Definitions()
    DebugMessage("%s -- In Definitions", tostring(Script))

    Define_State("State_Init", State_Init);
end


function State_Init(message)
    if message == OnEnter then		
		local RandomLightVehicle = {
		{"ULAV_Early_Company"},
		{"Imperial_ULAV_Company"},
		{"Imperial_AT_RT_Company"},
		{"X10_Company"},
		{"Class_I_Company"},
		{"GX12_Company"},
		{"Hutt_Personnel_Skiff_IV_Company"},
		{"Imperial_Bantha_II_Skiff_Company"},
		{"Hutt_SuperHaul_II_Skiff_Company"},
		{"AAC_1_Company"},
		{"Gian_PDF_Company"},
		{"Arrow_23_Company"},
		{"New_Republic_AA5_Company"},
		{"AA70_Company"},
		{"T2A_Company"},
		{"New_Republic_T2B_Company"},
		{"X34_Technical_Company"},
		{"New_Republic_SRV1_Company"},
		{"SP9_Group"},
		{"RTT_Company"},
		{"TIE_Mauler_Company"},
		{"Repulsor_Scout_Company"},
		{"Imperial_ISP_Company"},
		{"AT_ST_Company"},
		{"AT_KT_Company"},
		{"AT_MP_Company"},
		{"AT_PT_Sniper_Company"},
		{"PX10_Company"},
		{"Chariot_LAV_Company"},
		{"PX7_Company"},
		{"SD_6_Droid_Company"},
		{"SD_9_Droid_Company_Generic"},
		{"SD_10_Droid_Company_Generic"},
		{"SD_9_Assault_Droid_Company"},
		{"Scorpenek_Company"},
		{"Scorpenek_Sentry_Company"},
		{"Scorpenek_Utility_Company"},
		{"Riot_Hailfire_Company"},
		{"Hailfire_Company"},
		{"Hutt_Desert_Sail20_Company"},
		{"PAC_Company"},
		{"1L_Tank_AV_Company"},
		{"OG9_Company"},
		{"Parallax_Mobile_Artillery"},
		{"Rana_APC_Company"},
		{"Espo_Walker_91_Company"},
		{"Water_Dragon_Company"},
		{"ARack_Local_Company"},

		}
		
		Random_Replacement(Object, RandomLightVehicle, false)
        ScriptExit()
    end
end
