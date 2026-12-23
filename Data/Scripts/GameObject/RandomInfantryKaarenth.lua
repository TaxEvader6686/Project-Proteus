require("RandomReplaceSpawn")

function Definitions()
    DebugMessage("%s -- In Definitions", tostring(Script))

    Define_State("State_Init", State_Init);
end


function State_Init(message)
    if message == OnEnter then		
		local RandomInfantry = {
			{"Hutt_Guard_Company"},
			{"Gamorrean_Guard_Company"},
			{"Armored_Hutt_Company"},
			{"Trandoshan_Hunter_Company"},
			{"Ailon_Nova_Guard_Influence_Company"},
			{"Sun_Guard_Influence_Company"},
			{"Nimbus_Commando_Influence_Company"},
			{"Mandalorian_Soldier_Influence_Company"},
			{"Mandalorian_Commando_Influence_Company"},
			{"Neimoidian_Guard_Company"},
			{"Mercenary_Phalanx_Trooper_Company"},
			{"CSA_Destroyer_Droid_Company"},
			{"CSA_B1_Droid_Company"},
			{"B2_Droid_Company"},
			{"Backwater_Soldier_Company"},
			{"PDF_Soldier_Company"},
			{"Military_Soldier_Company"},
			{"PDF_Tactical_Unit_Company"},
			{"Heavy_PDF_Company"},
			{"Scavenger_Company"},
			{"Heavy_Scavenger_Company"},
			{"Imperial_Navy_Trooper_Company"},
			{"Imperial_Army_Trooper_Company"},
			{"Imperial_Fleet_Commando_Company"},
			{"Imperial_Army_Commando_Company"},
			{"Army_Special_Missions_Company"},
			{"Faux_Stormtrooper_Company"},
			{"Navy_Commando_Company"},
			{"Compforce_Assault_Company"},
			{"Clonetrooper_Phase_Two_Company"},
			{"Skakoan_Combat_Engineer_Company"},
			{"JU9_Juggernaut_Droid_Company"},
			{"BX_Commando_Company"},
			{"Elite_Mercenary_Company"},
			{"Mercenary_Company"},
			{"Police_Responder_Company"},
			{"PDF_Force_Cultist_Company"},
			{"Security_Trooper_Company"},
			{"Noghri_Assassin_Company"},
			{"Hapan_House_Guard_Company"},
			{"Imperial_Dwarf_Spider_Droid_Container"},
			{"64_Y_Swift_Repulsorlift_Sled_Company"},
			{"Imperial_74Z_Bike_Company"},
			{"Overracer_Speeder_Bike_Company"},
			{"Hutt_Flare_S_Company"},
			{"Hutt_Speed_Scooter_Company"},
			{"Starhawk_Company"},
			{"CorSec_Combat_Probot_Company"},
			{"Destroyer_Droid_II_Company"},
			{"Destroyer_Droid_II_Hunter_Company"},
			{"Rakatan_Guardian_Droid_Company"},
			{"Dark_Trooper_Phase_II_Company"},
			{"ZQ_Infantry_Support_Droid_Company"},

		}
		
		Random_Replacement(Object, RandomInfantry, false)
        ScriptExit()
    end
end
