	--The index is the suffix of the popup dummy.
	--FriendlyName is the name that replaces "minor Warlords" in the news feed
	--Planets* is the list of planets that will flip from the unplayable warlords faction, sorted by which planets should be preferred for the capital/hero spawn
	--LeaderTable is the list of space heroes and/or [team] = {unit} that passes the leaders to the government script. Must be at least {} as the crossplot also inits the display
		--{"NO_LEGITIMACY"} will remove the faction from the Legitimacy system
	--LeaderEndingNames controls the name on the end game screen
	--PlanetParticle sets a replacement planet ownership particle
	
	--HeroList* is the list of heroes that will be spawned (will be despawned first if they already exist)
	--IntroText*/IntroHolo* are the multimedia parameters for the introduction
	--StartYear and LastYear are optional constraints that remove a group based on the starting year
	--UnlockList*/LockList* are the optional lists of units to un/lock
	--RemoveList* is the optional list of objects to despawn (mostly for SSD heroes)
	--FactionOverride is an optional name of a faction that is also a valid target in addition to Minor Warlords
	--FactionOverride2, 3 is the same
	--FighterHero is the table of pairs that sets fighter hero assignments {{fighter1,host1},{fighter2,host2}...}
	
	--Fields marked with an asterisk can be replaced with a year indexed table with different values for different starting years
	--{{"era1_hero"}, [x] = {"erax_hero"...}, [y] = {"era1_hero","eray_hero"}...} where alternate heroes will spawn instead if the year is above x
	--Or {era1text, [x] = alttext, [y] = alttext2...} where alttext will play instead if the year is above x

	----- Project Proteus: additional variables -----
	--ShipyardCapitalOverride gives the faction a space based capital structure, put "Imperial_Proteus_Capital" on the LockList and the new one one the UnlockList
	--CapitalOverride works the same for ground
	--CustomRewardTable : Allows the group to have its own mission reward pool
	--CustomFieldBasePad : Name of alternate field base pad to spawn for the group, must defined in Conquest_Bases_Project_Proteus

	--as part of the UnlockList, putting ' ["TimeGate"] = {{"object1", year}, ...} ' behind the List, will add "object1" to the UnlockList if the Start Year is >= 'year'.
	--This is a smaller variant of the Era Specific UnlockList (see Line 18-19) supposed to be used for just a handful of Objects, w/o having to duplicate the entire UnlockList for basically no changes.

return {
	-- Base TR Proteus Groups
		["ANTEMERIDIAS"] = {
			FriendlyName = "Antemeridian Sector",
			Planets = {"ANTEMERIDIAS"},
			LeaderTable = {["GETELLES_TEAM"] = {"GETELLES"}},
			LeaderEndingNames = {"Emperor Getelles"},
			HeroList = {"Getelles_Team", "Larm_Carrack"},
			UnlockList = {
				-- Space
				"IPV1", "Tartan_Patrol_Cruiser", "Raider_II_Corvette", "Carrack_Cruiser", "Strike_Cruiser_Light", "Strike_Cruiser", "Strike_Interdictor", "Victory_II_Frigate",
				"Proteus_Cargo_Ship", "Acclamator_II", "Gladiator_II", "Victory_II_Star_Destroyer", "Heavy_Strike_Cruiser", "Heavy_Strike_Carrier", 
				"Imperial_II_Star_Destroyer_Ion", "Imperial_II_Star_Destroyer", "Secutor_Star_Destroyer", 
				"Allegiance_Battlecruiser", "Torpedo_Sphere", "Bellator_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_Army_Guard_Company", "Imperial_Army_Commando_Company", "Imperial_Army_74Z_Bike_Company",
				"RTT_Company", "AT_ST_A_Company", "Skyhopper_Company", "Skyhopper_Security_Company", "New_Republic_T47_Airspeeder_Company", 
				"Imperial_LAAT_Company", "AT_AA_Flak_Walker_Company", "Imperial_AT_AP_Walker_Company", "TIE_Crawler_Company",
				"A9_Floating_Fortress_Company", "Heavy_Recovery_Vehicle_Company",
			},
			IntroText = "TEXT_CONQUEST_PROTEUS_ANTEM",
			IntroHolo = "Tol_Getelles_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Antemeridias",
		},
		["ARDA"] = {
			FriendlyName = "Imperial Arda",
			Planets = {"ARDA"},
			LeaderTable = {["VORREL_TEAM"] = {"VORREL_AT_AT_WALKER"}},
			LeaderEndingNames = {"Emperor Vorrel"},
			HeroList = {"Balrekk_Team", "Vorrel_Team"},
			UnlockList = {
				-- Space
				"Gamma_Shuttle_B_Group", "IPV1", "Carrack_Cruiser", "Arquitens", "Victory_II_Frigate", "Quasar", "Strike_Interdictor", 
				"Neutron_Star", "Gladiator_I", "Acclamator_II", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer", 
				"Imperial_I_Star_Destroyer", "Tector_Star_Destroyer", "Acclamator_Battleship",
				"Allegiance_Battlecruiser", "Praetor_II_Battlecruiser",
				-- Fighter Hero
				"TAM_BLACKSTAR_DARK_BLADE_LOCATION_SET",
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_Galactic_Marine_Company", "Imperial_Army_Commando_Company", 
				"PX10_Company", "AT_ST_Company", "AT_MP_Company", "TIE_Crawler_Company", 
				"Swift_Assault_5_Company", "Imperial_Missile_Artillery_Company", "AT_AA_Walker_Company", "Imperial_Modified_LAAT_Company", 
				"Imperial_AT_AT_Walker_Company", "Tracked_Shield_Disabler_Company", 
				-- Structure
				"SoroSuub_HQ", "Mekuun_HQ", "Taim_Bak_HQ", 
			}, 
			FactionOverride = "Independent_Forces",
			FactionOverride2 = "Zsinj_Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_ARDA",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Arda",
		},
		["BAKURA"] = {
			FriendlyName = "Imperial Bakura",
			Planets = {"BAKURA"},
			LeaderTable = {["WILEK_NEREUS_TEAM"] = {"WILEK_NEREUS"}},
			LeaderEndingNames = {"Emperor Nereus"},
			HeroList = {"Wilek_Nereus_Team", "Thanas_Dominant", "Brellar_Onslaught", "Yeorg_Captison_Team"},
			UnlockList = {
				-- Space	
				"Gamma_ATR_6_Group", "IPV1", "Imperial_DP20", "Carrack_Cruiser", "Patrol_Nebulon_B", "Star_Galleon", "Super_Transport_VII_Interdictor", "Namana_Cruiser_Proteus",
				"Victory_I_Star_Destroyer", "PDF_DHC", "Neutron_Star", "Acclamator_Patrol_Refit", "Bakura_Destroyer_Proteus",
				"Imperial_I_Star_Destroyer_Patrol", "Imperial_I_Star_Destroyer_Carrier",
				"Altor_Replenishment_Ship", "Mandator_II_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_Army_74Z_Bike_Company",
				"Imperial_ISP_Company", "AT_ST_Company", "ULAV_Early_Company", "AA70_Company", "Skyhopper_Company",
				"Freerunner_AA_Company", "Imperial_TX130S_Company", "Imperial_Light_Mobile_Artillery_Company", "Imperial_Modified_LAAT_Company",
				"Imperial_A5_Juggernaut_Company", "Imperial_AT_AT_Walker_Company",			
				-- Structure
				"CEC_HQ",
				-- Research
				"Dummy_Research_BGPA",
			},
			LockList = {"Namana_Cruiser_Influence", "Bakura_Destroyer_Influence"},
			LastYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_BAKURA",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Bakura",
		},
		["BRAK"] = {
			FriendlyName = "Brak Sector",
			Planets = {"BACRANA"},
			LeaderTable = {["RAMIER_TEAM"] = {"RAMIER"}},
			LeaderEndingNames = {"Emperor Ramier"},
			HeroList = {"Ramier_Team","Trier_Secutor","Lacmar_Team","Maston_Team","Tilas_Magore_Team"},
			UnlockList = {
				-- Space
				"VT49_Decimator_Group", "IPV1", "Tartan_Patrol_Cruiser", "Marauder_Picket_Cruiser", "Victory_I_Frigate", "Galleon_Minelayer", "Eidolon", 
				"Rep_DHC", "Gladiator_I", "Acclamator_I_Supercruiser", "Neutron_Star_Tender", "Victory_I_Star_Destroyer", "Victory_II_Carrier", 
				"Imperial_I_Star_Destroyer", "Tector_Star_Destroyer", "Secutor_Star_Destroyer", "Acclamator_Destroyer", 
				"Altor_Carrier", "Praetor_I_Battlecruiser", "Bellator_Star_Dreadnought",
				-- Ground 
				"Imperial_Army_Trooper_Company", "Navy_Commando_Company", "ISB_Infiltrator_Company", "Imperial_Army_74Z_Bike_Company", 
				"AT_ST_Company", "Chariot_LAV_Company", "PX7_Company", 
				"1M_Tank_Company", "AT_AA_Missile_Walker_Company", "Imperial_Modified_LAAT_Company", "TIE_Crawler_Company", "Imperial_Missile_Artillery_Company", "SPMAG_Walker_Company", 
				"B5_Juggernaut_Company", "Tracked_Mobile_Base_Company", 
				-- Research
				"Dummy_Research_Brak_Fighters", "Dummy_Research_Brak_Fleet",
				-- Specials
				"Dummy_Recruit_Pira_Leemad", "Lant_Mining_Facility_Minerals_Space", "Lant_Mining_Facility_Minerals_Ground", "Lant_Mining_HQ", 
			},
			LockList = {"Mining_Facility_Minerals_Ground", "Mining_Facility_Minerals_Space",},
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_BRAK",
			IntroHolo = "ISB_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Brak",
		},
		["CATO_NEIMOIDIA"] = {
			FriendlyName = "Imperial Neimoidia",
			Planets = {"CATO_NEIMOIDIA", "KORU_NEIMOIDIA", "DEKO_NEIMOIDIA"},
			LeaderTable= {["ERRON_IRBIAN_TEAM"] = {"ERRON_IRBIAN"}},
			LeaderEndingNames = {"Emperor Irbian"},
			HeroList = {"Erron_Irbian_Team", "TH313_Team"},
			UnlockList = {
				-- Space
				"Guardian_Cruiser_Group", "IPV1", "Lancer_Frigate", "Strike_Cruiser", "Star_Galleon", "Ton_Falk_Escort_Carrier", "Munifex",
				"DHC_Interdictor", "Imperial_DHC", "Alliance_Assault_Frigate_II", "Captor", "Proficient", "Victory_I_Star_Destroyer", "Lucrehulk_Core_Destroyer", "Procursator_Star_Destroyer",
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer", "Imperial_II_Star_Destroyer",
				"Lucrehulk_Auxiliary_Proteus", "Legator_Star_Dreadnought", "Executor_Star_Dreadnought",
				-- Ground				
				"Imperial_Army_Trooper_Company", "ISB_Infiltrator_Company", "CSA_Destroyer_Droid_Company", "Neimoidian_Guard_Company",
				"AT_MP_Company", "PX7_Company", "Talon_Cloud_Car_Company", "SP9_Group",
				"Imperial_AAT_Company", "Nemesis_Gunship_Company", "HAGM_Company", "Imperial_UT_AA_Company",
				"UT_AT_Speeder_Company", "C10_Siege_Tower_Company", "A9_Floating_Fortress_Company", "Neimoidia_Lucrehulk_Research_Proteus",
			},
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_CATO_NEIMOIDIA",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Neimoidia",
		},
		["CIUTRIC_HEGEMONY"] = {
			FriendlyName = "Ciutric Hegemony",
			Planets = {"CIUTRIC","LIINADE","VROSYNRI","CORVIS_MINOR","M293"},
			LeaderTable = {"KRENNEL_WARLORD"},
			LeaderEndingNames = {"Emperor Krennel"},
			HeroList = {{"Krennel_Warlord", "Phulik_Binder", "Brothic_Team", "Darron_Direption"}, [9] = {"Isard_Clone_Team","Krennel_Warlord", "Phulik_Binder", "Brothic_Team", "Darron_Direption"}},
			FighterHero = {{"LORRIR_TIE_INTERCEPTOR_SQUADRON","KRENNEL_WARLORD"}},
			StartYear = 6,
			LastYear = 9,
			RemoveList = {"Krennel_Reckoning"},
			UnlockList = {
				-- Space
				"Beta_Shuttle_Group", "Raider_I_Corvette", "Lancer_Frigate", "Carrack_Cruiser", "Marauder_Cruiser", "Imperial_Nebulon_B", "Ton_Falk_Escort_Carrier", "Eidolon",
				"Imperial_DHC","Neutron_Star_Tender","Vindicator_Cruiser","Immobilizer_418","Victory_II_Star_Destroyer","Procursator_Star_Destroyer",
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer","Imperial_II_Star_Destroyer","Tector_Star_Destroyer",
				"Allegiance_Battlecruiser","Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company","Imperial_Army_Guard_Company","Imperial_74Z_Bike_Company",
				"TIE_Mauler_Company","AT_ST_Company","Chariot_LAV_Company",
				"AT_AA_Walker_Company","2M_Repulsor_Tank_Company","TIE_Crawler_Company","Imperial_Dropship_Transport_Company","SPMAG_Walker_Company",
				"PX4_Company","B5_Juggernaut_Company","Imperial_AT_AT_Walker_Company",
				-- Fighter Hero
				"Lorrir_Location_Set",
			},
			FactionOverride = "Empire",
			IntroText = {"TEXT_CONQUEST_PROTEUS_CIUTRIC_HEGEMONY", [9] = "TEXT_CONQUEST_ISARDSREVENGE_GE_INTRO_ONE"},
			IntroHolo = "Krennel_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Ciutric",
		},
		["DASTA"] = {
			FriendlyName = "D'Astan Sector",
			Planets = {"NEZ_PERON","AXXILA","SERENNO","ORD_CESTUS","CELANON","VALAHARI"},
			LeaderTable = {"RAGEZ_DASTA_MARAUDER"},
			LeaderEndingNames = {"Emperor D'Asta"},
			HeroList = {{"Ragez_DAsta_Marauder", "MNista_Quasar", "Feena_DAsta_Team"}, [9] = {"Ragez_DAsta_Marauder", "MNista_Quasar", "Feena_DAsta_Clone_Team"}, [11] = {"Ragez_DAsta_Marauder", "MNista_Quasar",  "Feena_DAsta_Team", "Feena_DAsta_Clone_Team", "Tav_Kennede_Team"}},
			FighterHero = {{"YARNAR_SQUADRON","RAGEZ_DASTA_MARAUDER"}},
			UnlockList = {
				-- Space	
				"Guardian_Cruiser_Group", "Imperial_CR90", "Action_VI_Support", "Marauder_Cruiser", "Quasar", "Star_Galleon", "Super_Transport_VI", "Super_Transport_VII_Missile",
				"DHC_Interdictor", "PDF_DHC", "Neutron_Star", "Captor", "Super_Transport_XI_Modified", "Victory_I_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Command", "Imperial_II_Star_Destroyer_Sentry", "Invincible_Cruiser", 
				"Communications_Battlecruiser", "Mandator_III_Dreadnought",
				-- Ground
				"Imperial_Army_Guard_Company", "Military_Soldier_Company", "Imperial_Army_74Z_Bike_Company", 
				"1L_Tank_Company", "Imperial_Gaba18_Company", "Gian_Company", 
				"2M_Repulsor_Tank_Company", "Imperial_Flashblind_Company", "Imperial_VAAT_Company", "Imperial_Heavy_Mobile_Artillery_Company", "Freerunner_AA_Company", 
				"A9_Floating_Fortress_Company", "Canderous_Assault_Tank_Lasers_Company",
				-- Structure
				"Dasta_TradeStation",
				-- Fighter Hero
				"Yarnar_Location_Set",
				-- Research
				"Dasta_Procure_Fighters",
			},
			LockList = {"TradeStation",},
			FactionOverride = "Empire",
			FactionOverride2 = "Zsinj_Empire",
			IntroText = {"TEXT_CONQUEST_PROTEUS_DASTA", [12] = "TEXT_CONQUEST_PROTEUS_DASTA_E7"},
			IntroHolo = "Ragez_DAsta_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Dasta",
		},
		["ELROOD"] = {
			FriendlyName = "Elrood Sector",
			Planets = {"ELROOD"},
			LeaderTable = {["VILIS_ANDAL_TEAM"] = {"VILIS_ANDAL"}},
			LeaderEndingNames = {"Emperor Andal"},
			HeroList = {"Pryl_Thunderflare", "Zed_Stalker", "Vilis_Andal_Team", "Afren_Hul_Team", "Tezrin_Rintonnes_Flame"},
			UnlockList = {
				-- Space
				"Pursuer_Enforcement_Ship_Group", "IPV1", "Lancer_Frigate_PDF", "Bayonet_Cruiser", "Strike_Cruiser_Light", "Star_Galleon", "Ton_Falk_Escort_Carrier",
				"Immobilizer_418_Refit", "Vindicator_Cruiser", "Acclamator_I_Carrier", "Victory_II_Star_Destroyer", "Venator_8X", 
				"Imperial_II_Star_Destroyer_Ion", "Imperial_I_Star_Destroyer_Upgunned", "Imperial_I_Star_Destroyer_Carrier",
				"Altor_Replenishment_Ship", "Allegiance_Battlecruiser", "Legator_Star_Dreadnought", "Assertor_Star_Dreadnought",
				-- Ground
				"ISB_Infiltrator_Company", "Darksider_Company", "Imperial_Galactic_Marine_Company", "Imperial_Army_74Z_Bike_Company",
				"AT_ST_Company", "Chariot_LAV_Company", "PX7_Company",
				"AT_AA_Missile_Walker_Company", "Imperial_Flashblind_Company", "Imperial_TX130S_Company", "SPMAG_Walker_Company", "1M_Tank_Company", "1H_Tank_Company",
				"PX4_Company", "Tracked_Mobile_Base_Company", "Lancet_Air_Artillery_Company", "AT_AT_Walker_IC_Company", 
				-- Research
				"ELR_Dummy_Research_Scimitar", "ELR_Dummy_Research_Armored_Interceptor",
			},
			IntroText = "TEXT_CONQUEST_PROTEUS_ELROOD",
			IntroHolo = "Afren_Hul_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Elrood",
		},
		["GAROS"] = {
			FriendlyName = "Imperial Garos",
			Planets = {"GAROS"},
			LeaderTable = {["ZAKAR_TEAM"] = {"ZAKAR_SKIFF"}},
			LeaderEndingNames = {"Emperor Zakar"},
			HeroList = {"Carner_Team", "Zakar_Team"},
			UnlockList = {
				-- Space	
				"YZ_775_Freighter_Group", "Customs_Corvette", "Quasar", "Imperial_Nebulon_B", "Galleon", "Eidolon",
				"Acclamator_II", "Acclamator_I_Carrier", "DHC_Carrier", "Immobilizer_418", "Proteus_Cargo_Ship",
				"Acclamator_Destroyer", "Imperial_II_Star_Destroyer", "Imperial_I_Star_Destroyer_Stealth",
				"Praetor_Carrier_Battlecruiser", "Assertor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_Scout_Trooper_Company", "New_Republic_Overracer_Speeder_Bike_Company",
				"Imperial_Bantha_II_Skiff_Company", "Imperial_Gaba18_Company", "Hutt_AA_Skiff_Company", "AT_MP_Company",
				"GAT_Company", "JX30_Company", "AV_7_Company", "TIE_Crawler_Company", "Imperial_TNT_Company",
				"Imperial_AT_TE_Walker_Company", "Tracked_Shield_Disabler_Company", "Imperial_AT_TE_Walker_Support_Company",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Zsinj_Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_GAROS",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Garos",
		},
		["HAMMERS"] = {
			FriendlyName = "Imperial Hammers",
			Planets = {"BRINTOOIN"},
			LeaderTable = {["JOHANS_TEAM"] = {"JOHANS_FIREHAWKE"}},
			LeaderEndingNames = {"Emperor Johans"},
			HeroList = {"Johans_Team", "Arbmab_Team", "Thalkuss_Team"},
			UnlockList = {
				-- Space	
				"Beta_ETR_3_Group", "IPV1", "Lancer_Frigate", "Carrack_Cruiser", "Ton_Falk_Escort_Carrier", "Star_Galleon", "Strike_Cruiser",
				"Procursator_Star_Destroyer", "Imperial_DHC", "Vindicator_Cruiser", "Acclamator_I_Carrier", "Immobilizer_418", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer",
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer_Command", "Imperial_II_Star_Destroyer", 
				"Allegiance_Battlecruiser", "Torpedo_Sphere", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_Army_Guard_Company", "Army_Special_Missions_Company",
				"Imperial_AT_PT_Company", "Chariot_LAV_Company", "AT_ST_Company",
				"AT_AA_Walker_Company", "1H_Tank_Company", "S_1_Firehawke_Company", "Repulsor_Tank_Mark_II_Company", "SPMAG_Walker_Company", "Deathhawk_Company", "Imperial_Dropship_Transport_Company",
				"PX4_Company", "Imperial_A5_Juggernaut_Company", "Heavy_Recovery_Vehicle_Company",
			},
			IntroText = "TEXT_CONQUEST_PROTEUS_HAMMERS",
			IntroHolo = "Arndall_Lott_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Hammers",
		},
		["IMPERIAL_LIANNA"] = {
			FriendlyName = "Imperial Lianna",
			Planets = {"LIANNA"},
			LeaderTable = {["PHILLIP_SANTHE_TEAM"] = {"PHILLIP_SANTHE"}},
			LeaderEndingNames = {"Emperor Santhe"},
			HeroList = {"Phillip_Santhe_Team", "Worhven_Dominator", "Imre_Talberenina_Ballista", "Verpalion_Warlord"},
			RemoveList = {"Valles_Interdictor","Amatha_Fetz_Super_Transport_XI"},
			UnlockList = {
				-- Space
				"Guardian_Cruiser_Group", "IPV1", "Lancer_Frigate_PDF", "Marauder_Cruiser", "Galleon", "Patrol_Nebulon_B", "Strike_Cruiser_Light",
				"Gladiator_II", "Acclamator_Patrol_Refit", "Vindicator_Cruiser", "Immobilizer_418", "Super_Transport_XI", "Victory_II_Star_Destroyer",
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer_Patrol", "Imperial_I_Star_Destroyer_Carrier",
				"Altor_Replenishment_Ship", "Mandator_II_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Security_Trooper_Company", "Imperial_Army_74Z_Bike_Company",
				"RTT_Company", "Imperial_ULAV_Company", "TIE_Mauler_Company",
				"Imperial_UT_AA_Company", "TIE_Crawler_Company", "S_1_Firehawke_Company", "Imperial_Flashblind_Company",
				"B5_Juggernaut_Company", "Lancet_Air_Artillery_Company"
			},
			LockList = {"GormTalquist_HQ"},
			IntroText = "TEXT_CONQUEST_PROTEUS_IMPERIAL_LIANNA",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Imperial_Lianna",
		},
		["ISECTOR"] = {
			FriendlyName = "I-sector",
			Planets = {"MIRIAL","THILA","SAGMA"},
			LeaderTable = {["SHARGAEL_TEAM"] = {"SHARGAEL_AT_TE"}},
			LeaderEndingNames = {"Emperor Shargael"},
			HeroList = {"Shargael_Team"},
			UnlockList = {
				-- Space
				"Gozanti_Cruiser_Group", "Action_VI_Refit", "Consular_Refit", "Galleon", "Tartan_Patrol_Cruiser", "Carrack_Cruiser_Laser",
				"Rep_DHC", "Vindicator_Cruiser", "Acclamator_Patrol_Refit", "DHC_Interdictor", "Victory_I_Star_Destroyer_Patrol", "Venator_Star_Destroyer_Patrol", 
				"Imperial_I_Star_Destroyer_Patrol", "Imperial_II_Star_Destroyer_Sentry", "Triumph_Star_Destroyer",
				"Praetor_II_Battlecruiser", "Bellator_Star_Dreadnought", -- Replace praetor with SSD Variant
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_Scout_Trooper_Company", "Imperial_74Z_Bike_Company", 
				"PX10_Company", "Skyhopper_Antivehicle_Company", "Imperial_ULAV_Company", "Hailfire_Company", "Scorpenek_Utility_Company", "Hutt_AA_Skiff_Company",
				"Swift_Assault_5_Company", "MZ8_Tank_Company", "Imperial_LAAT_Company", "TIE_Crawler_Company", "Freerunner_AA_Company",
				"Imperial_A5_Juggernaut_Company", "Imperial_A5RX_Company",
				-- Pirate Units
				"Interceptor_III_Frigate_Pirate", "Space_ARC_Cruiser", "Munificent_C3", "Refit_Venator_Star_Destroyer", 
				-- Structures
				"Pirate_Base",
				-- Fighter Heroes
				"Ssurussk_Location_Set", "Stormtrooper_X_Location_Set", "Scarlet_Location_Set",
				-- Research
				"Dummy_Research_ISector_Swap_1_Dummy", 
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Zsinj_Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_ISECTOR",
			IntroHolo = "Nigel_Nivers_Loop",
            CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Isector",
		},
		["JARDEEN"] = {
			FriendlyName = "Imperial Jardeen",
			Planets = {"JARDEEN"},
			LeaderTable = {"GENDARR_RELIANCE", ["LOTT_TEAM"] = {"LOTT_AT_AT_WALKER"}},
			LeaderEndingNames = {"Emperor Gendarr", "Emperor Lott"},
			UnlockList = {
				-- Space
				"YZ_775_Freighter_Group", "Raider_I_Corvette", "Raider_II_Corvette", "Tartan_Patrol_Cruiser", "Vigil", "Star_Galleon", "Eidolon", 
				"Immobilizer_Twin_Well", "Broadside_Cruiser", "Neutron_Star_Tender", "Modernized_DHC", "Acclamator_I_Assault", "Victory_II_Star_Destroyer", "Procursator_Star_Destroyer", 
				"Imperial_I_Star_Destroyer", "Acclamator_Destroyer", "Tector_Star_Destroyer", 
				"Allegiance_Battlecruiser", "Bellator_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Army_Special_Missions_Company", 
				"Imperial_AT_PT_Company", "Slave_Rigged_AT_ST_Company", "AT_DP_Company", "INT4_Company", 
				"Imperial_AT_AP_Walker_Company", "AT_AI_Walker_Company", "SPMAG_Walker_Company", "AT_AA_Missile_Walker_Company", "MAAT_Company", 
				"Slave_Rigged_AT_AT_Walker_Company", "Imperial_AT_TE_Walker_Company", 
				-- Structure
				"CEC_HQ",
			},
			HeroList = {"Gendarr_Reliance", "Lott_Team"},
			IntroText = "TEXT_CONQUEST_PROTEUS_JARDEEN",
			IntroHolo = "Arndall_Lott_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Jardeen",
		},
		["KAARENTH_DISSENSION"] = {
			FriendlyName = "Kaarenth Dissension",
			Planets = {"RZ7"},
			LeaderTable= {["ENNIX_DEVIAN_TEAM"] = {"ENNIX_DEVIAN"}},
			LeaderEndingNames = {"Emperor Devian"},
			HeroList = {"Ennix_Devian_Team", "Ulcane_Dissension", "Kiara_Schmong", "Ree_Shala_Team", "T11", "Mahkkar", "Arden_Lyn_Team"},
			UnlockList = {
				-- Space 
				"Imperial_Boarding_Shuttle", "Delta_JV7_Group", "IPV1_Zeta", "Quasar_Tender", "Carrack_Cruiser_Zeta", "Strike_Cruiser", "Quasar", "Crusader_Gunship_Pirate", "Proteus_Kaloth",
				"Gladiator_II", "Super_Transport_XI_Missile_Pirate", "Immobilizer_418_Refit", "Hornet_Assault_Carrier", "Neutron_Star_Mercenary", "Victory_I_Star_Destroyer", "Dauntless_Transport", "Providence_Carrier_Destroyer_Pirate",
				"Maelstrom_Battlecruiser", "Imperial_I_Star_Destroyer",
				"Praetor_Carrier_Battlecruiser", "Bellator_Star_Dreadnought",
				-- Land
				"Imperial_Army_Guard_Company", "Light_Mercenary_Company", "Republic_BARC_Company", "Random_Infantry_Kaarenth", "Random_LightVehicle_Kaarenth", "Random_HeavyVehicle_Kaarenth", "Random_AdvancedVehicle_Kaarenth", "Random_AirSpeeder_Kaarenth",
				"Imperial_AT_PT_Company", "AT_XT_Company", "Gian_Company", "008_Speeder_Company", "Imperial_Flashblind_Company", "New_Republic_MPTL_Company",
				"Imperial_LAAT_Company", "MZ8_Tank_Company", "AT_AI_Walker_Company",
		 		"Canderous_Assault_Tank_Lasers_Company", "Teklos_Company",
				-- Structures
				"Pirate_Base", "SoroSuub_HQ", "Kaarenth_Rally_Center",
				-- Research
				"Kaarenth_Zeta_Research_Proteus", "Sorosuub_Research_Proteus", "Dummy_Research_KPreybird_Production",
				-- Fighter Heroes
				"Ssurussk_Location_Set", "Stormtrooper_X_Location_Set", "Scarlet_Location_Set",
			},
			LastYear = 10,
			IntroText = "TEXT_CONQUEST_PROTEUS_KAARENTH_DISSENSION",
			IntroHolo = "Ennix_Devian_Loop",
			PlanetParticle = "Kaarenth_Allies",
			CustomFieldBasePad = "Field_Base_Pad_Kaarenth",
		},
		["KAMINO"] = {
			FriendlyName = "Imperial Kamino",
			Planets = {"KAMINO"},
			LeaderTable = {["DARK_APPRENTICE_TEAM"] = {"DARK_APPRENTICE"}},
			LeaderEndingNames = {"the Dark Master"},
			HeroList = {"Dark_Apprentice_Team", "Cody_Team", "Touler_Korasa_Maze"},
			UnlockList = {
				-- Space
				"YZ_775_Freighter_Group", "Raider_I_Corvette", "Raider_II_Corvette", "Lancer_Frigate", "Active_Frigate", "Imperial_Nebulon_B",
				"Alliance_Assault_Frigate_II", "Gladiator_II", "Acclamator_I_Support", "Acclamator_I_Carrier", "Immobilizer_Twin_Well", "Victory_II_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Acclamator_Battleship", "Aggressor_Star_Destroyer", 
				"Sorannan_Star_Destroyer", "Vengeance_Star_Dreadnought",
				-- Ground	
				"Navy_Commando_Company", "Incinerator_Stormtrooper_Company", "Imperial_Jumptrooper_Company", "EVO_Trooper_Company",
				"Imperial_ULAV_Company", "AT_MP_Company", "Chariot_LAV_Company", "AT_ST_Company", 
				"AT_AA_Flak_Walker_Company", "Imperial_APC_Company", "Imperial_Missile_Artillery_Company", "Imperial_Modified_LAAT_Company",
				"Imperial_AT_TE_Walker_Company", "B5_Juggernaut_Company",
			},
			FactionOverride = "Independent_Forces",
			IntroText = "TEXT_CONQUEST_LAMBDASECTOR_KAMINO_INTRO_ONE",
			IntroHolo = "Dark_Apprentice_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Kamino",
		},
		["KASHYYYK"] = {
			FriendlyName = "Imperial Kashyyyk",
			Planets = {"KASHYYYK","TRANDOSHA"},
			LeaderTable = {["DARCC_TEAM"] = {"DARCC"}},
			LeaderEndingNames = {"Emperor Darcc"},
			HeroList = {"Krieg_Immobilizer", "Syn_Silooth", "Darcc_Team", "Pekt_Team", "Merili_Team", "Gurnst_Team"},
			UnlockList = {
				-- Space
				"YZ_775_Freighter_Group", "Imperial_CR90", "Ipv1_Gunboat_Proteus", "Proteus_Kaloth", "Interceptor_IV_Frigate", "Tartan_Patrol_Cruiser", "Starbolt", "Victory_I_Frigate", "CC7700",
				"Acclamator_Patrol_Refit", "Acclamator_II", "Pursuit_Light_Cruiser", "Super_Transport_XI_Modified_Pirate", "Lictor", "Neutron_Star", "Space_Arc_Cruiser", "Victory_I_Star_Destroyer", "Venator_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Carrier", "Imperial_II_Star_Destroyer", "Tector_Star_Destroyer", "Secutor_Star_Destroyer",
				"Communications_Battlecruiser", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_AT_AP_Walker_Company", "Trandoshan_Hunter_Company", "Imperial_Scout_Trooper_Company", "Republic_BARC_Company", 
				"AT_PT_Sniper_Company", "Imperial_AT_RT_Company", "AT_KT_Company", "Imperial_ISP_Company", "Skyhopper_Antivehicle_Company",
				"Imperial_Light_Mobile_Artillery_Company", "Imperial_TX130T_Company", "Imperial_Dropship_Transport_Company", "AT_AA_Missile_Walker_Company", 
				"Imperial_AT_AT_Walker_Company", "Camo_AT_TE_Walker_Company",
				-- Structures
				"Pirate_Base",
				-- Fighter Hero
				"Hssissk_Location_Set", "Ssurussk_Location_Set", "Stormtrooper_X_Location_Set", "Scarlet_Location_Set",
				-- Research
				"Dummy_Research_KSpecialMissions",
			},
			FactionOverride = "Empire",
			LastYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_KASHYYYK",
			IntroHolo = "Darcc_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Kashyyyk",
		},
		["KUAT"] = {
			FriendlyName = "Kuat Sector",
			Planets = {"KUAT"},
			LeaderTable= {["KURAS_TEAM"] = {"KURAS_CHARIOT"}},
			LeaderEndingNames = {"Emperor Kuras"},
			HeroList = {"Kuras_Team", "Kendel_Luminous","Anton_Kale", "Kateel_Team"},
			UnlockList = {
				-- Space	
				"VT49_Decimator_Group", "Raider_I_Corvette", "Lancer_Frigate", "Arquitens", "Ton_Falk_Escort_Carrier", "Nebulon_B_Tender", "Eidolon", "Imperial_Nebulon_B",
				"Super_Transport_VII_Interdictor", "Pursuit_Light_Cruiser", "Acclamator_II", "Victory_I_Star_Destroyer",
				"Imperial_II_Star_Destroyer", "Imperial_I_Star_Destroyer_Assault",
				"Allegiance_Battlecruiser", "Mandator_III_Dreadnought", "KDY_Demonstration_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Compforce_Assault_Company", "Imperial_74Z_Bike_Company",
				"Imperial_AT_PT_Company", "Chariot_LAV_Company", "AT_ST_Company",
				"AT_AA_Walker_Company", "2M_Repulsor_Tank_Company", "SPMAG_Walker_Company", "Imperial_Dropship_Transport_Company",
				"B5_Juggernaut_Company", "Imperial_AT_AT_Walker_Company",
				-- Research/Dummies
				"KUAT_Dummy_Research_Corona", "Rogriss_Aurora_Dummy", "Procurator_Upgrade_Dummy", "Kuat_Choose_BC",
			},
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_KUAT",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Kuat",
		},
		["LAMBDA"] = {
			FriendlyName = "Lambda Sector",
			Planets = {"RINTONNE","ZOLAN","MON_GAZZA","ANDO","ANDO_PRIME","ANDO_SECUNDUS","ANDOSHA"},
			LeaderTable = {"LANKIN_KNIGHT"},
			LeaderEndingNames = {"Emperor Lankin"},
			HeroList = {"Lankin_Knight", "Tount_Team", "Baem_Team", "Grieves_Team"},
			LastYear = 8,
			UnlockList = {
				-- Space
				"Beta_ETR_3_Group", "IPV1", "Lancer_Frigate", "Surveyor_Frigate", "Ton_Falk_Escort_Carrier", "Star_Galleon", "Strike_Cruiser",
				"Broadside_Cruiser", "Imperial_DHC", "Vindicator_Cruiser", "Acclamator_Patrol_Refit", "Immobilizer_418", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer",
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer", "Imperial_II_Star_Destroyer", 
				"Allegiance_Battlecruiser", "Praetor_II_Battlecruiser", "Executor_Star_Dreadnought", 
				-- Ground
				"ISB_Infiltrator_Company", "Imperial_Army_Guard_Company", "Imperial_Scout_Trooper_Company",
				"Imperial_AT_PT_Company", "Chariot_LAV_Company", "AT_ST_Company",
				"AT_AA_Walker_Company", "S_1_Firehawke_Company", "SPMAG_Walker_Company", "Deathhawk_Company", "Imperial_Dropship_Transport_Company",
				"PX4_Company", "B5_Juggernaut_Company", "Imperial_AT_AT_Walker_Company",
			},
			IntroText = "TEXT_CONQUEST_LAMBDASECTOR_LAMBDA_INTRO_ONE",
			IntroHolo = "Par_Lankin_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Lambda",
		},
		["LUMIYA"] = {
			FriendlyName = "Lumiya's Sith",
			Planets = {"KORRIBAN","HERDESSA"},
			LeaderTable = {["LUMIYA_TEAM"] = {"LUMIYA"}},
			LeaderEndingNames = {"Dark Lady Lumiya"},
			HeroList = {{"Lumiya_Team", "Bethrogg_Behemoth", "Valek_Revenant", "Carnor_Jax_Proteus_Team",}, [10] = {"Lumiya_Team", "Bethrogg_Behemoth", "Valek_Revenant", "Namman_Team",}},
			UnlockList = {
				{
					-- Space
					"Gamma_Shuttle_A_Group", "Imperial_CR90", "Raider_II_Corvette", "Lancer_Frigate", "Imperial_Nebulon_B", "Strike_Cruiser", "Ton_Falk_Escort_Carrier",
					"Immobilizer_418_Refit", "Proteus_Cargo_Ship", "Vindicator_Carrier", "Imperial_II_Frigate", "Victory_I_Fleet_Star_Destroyer", "Victory_II_Star_Destroyer",
					"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer_Carrier", "Imperial_II_Star_Destroyer",
					"Allegiance_Battlecruiser", "Sorannan_Star_Destroyer", "Altor_Carrier", "Shadow_Vengeance_Star_Dreadnought",
					-- Ground
					"Royal_Guard_Stormtrooper_Company", "Darksider_Company", "Sith_Knight_Company", "Shadow_EVO_Trooper_Company", "Imperial_74Z_Bike_Company", "PDF_Force_Cultist_Company",
					"Chariot_LAV_Company", "AT_ST_A_Company", "TIE_Mauler_Company", "INT4_Company", 
					"AT_AA_Flak_Walker_Company", "Shadow_Imperial_TX130T_Company", "TIE_Crawler_Company", "Imperial_Missile_Artillery_Company", "Imperial_Dropship_Transport_Company", 
					"Tracked_Mobile_Base_Company", "A9_Floating_Fortress_Company", "Shadow_Imperial_AT_AT_Walker_Company",
					-- Fighter Hero
					"Benjo_Alpha_Location_Set", "Kile_Hannad_Location_Set",
				},
				["TimeGate"] = {
					{"Gorath_Research_Proteus", 11},
				}
			},
			LockList = {{},[11] = {"Kile_Hannad_Location_Set"}},
			FactionOverride = "Empire",
			StartYear = 7,
			IntroText = "TEXT_CONQUEST_PROTEUS_LUMIYA",
			IntroHolo = "Lumiya_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Lumiya",
		},
		["MAELSTROM"] = {
			FriendlyName = "Maelstrom Command",
			Planets = {"ORD_TRASI","MYGEETO","MORISHIM","ORD_BINIIR"},
			LeaderTable = {"TORPIN_PASSENGER", "VANKO_INVINCIBLE"},
			LeaderEndingNames = {"Emperor Torpin", "Emperor Vanko"},
			HeroList = {"Torpin_Passenger", "Vanko_Invincible", "Vatoki_Team"},
			UnlockList = {
				-- Space	
				"VT49_Decimator_Group", "Raider_I_Corvette", "CR92A", "Tartan_Patrol_Cruiser", "Vigil", "Carrack_Cruiser", "Galleon", "Strike_Cruiser",
				"Immobilizer_418_Refit", "Super_Transport_XI", "Pursuit_Light_Cruiser", "Acclamator_Patrol_Refit", "Acclamator_II", "Procursator_Star_Destroyer", "Victory_I_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Patrol", "Imperial_I_Star_Destroyer", "Tector_Star_Destroyer", "Maelstrom_Battlecruiser", "Allegiance_Battlecruiser", "Mandator_III_Dreadnought",
				-- Ground
				"Imperial_Navy_Trooper_Company", "Imperial_Army_Trooper_Company", "Imperial_Army_74Z_Bike_Company",
				"Espo_Walker_91_Company", "Imperial_ULAV_Company", "INT4_Company", "Imperial_Gaba18_Company",
				"Deathhawk_Company", "Swift_Assault_5_Company", "Imperial_TX130S_Company", "AT_AA_Walker_Company", "SPMAG_Walker_Company", "Imperial_LAAT_Company",
				"A9_Floating_Fortress_Company", "Heavy_Recovery_Vehicle_Company",
				-- Research
				"Maelstrom_Loadout_Swap1",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Pentastar",
			IntroText = "TEXT_CONQUEST_PROTEUS_MAELSTROM",
			IntroHolo = "Nigel_Nivers_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Maelstrom",
		},
		["NABOO"] = {
			FriendlyName = "Imperial Naboo",
			Planets = {"NABOO"},
			LeaderTable = {"PANAKA_THEED"},
			LeaderEndingNames = {"Emperor Panaka"},
			HeroList = {"Jenn_Team", "Panaka_Theed", "Grot_Resolution", "Exov_Team", "Okto_Team", "Roth_Team", "Fouc_Impounder"},
			FighterHero = {{"SILVERLINE_OPPRESSOR_SQUADRON","PANAKA_THEED"}},
			UnlockList = {
				-- Space
				"Beta_ETR_3_Group", "Customs_Corvette", "Surveyor_Frigate", "Vigil", "Carrack_Cruiser", "Star_Galleon", "Battle_Horn", "Imperial_DHC",
				"Gladiator_I", "Acclamator_I_Carrier", "Acclamator_II", "Imperial_II_Frigate", "Immobilizer_418_Refit", "Victory_I_Fleet_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Imperial_II_Star_Destroyer", 
				"Impellor_Carrier", "Compellor_Battlecruiser", "Legator_Star_Dreadnought", "Executor_Star_Dreadnought", 
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_Galactic_Marine_Company", "Imperial_74Z_Bike_Company",
				"AT_XT_Company", "Gian_Company", "AT_ST_Company",
				"AT_AA_Missile_Walker_Company", "Imperial_TX130S_Company", "SPMAT_Company", "Imperial_Flashblind_Company", "Imperial_Dropship_Transport_Company",
				"PX4_Company", "Imperial_A5_Juggernaut_Company", "Imperial_AT_AT_Walker_Company",
				-- Fighter Hero
				"Silverline_Location_Set",
			},
			LockList = {"GormTalquist_HQ"},
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_LAMBDASECTOR_NABOO_INTRO_ONE",
			IntroHolo = "Quarsh_Panaka_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Naboo",
		},
		["PRAKITH"] = { --Shynne, Voba Dokrett, Ors Dogot, Gegak?
			FriendlyName = "Protectorate of Prakith",
			Planets = {"PRAKITH"},
			LeaderTable = {["FOGA_BRILL_TEAM"] = {"FOGA_BRILL_TNT"}},
			LeaderEndingNames = {"Emperor Brill"},
			HeroList = {"Foga_Brill_Team", "Gann_Team", "Imperial_Dark_Jedi_Company"}, -- Dark Jedi company placeholder for Shynne
			UnlockList = {
				-- Space	
				"Delta_JV7_Group", "IPV1", "Patrol_Nebulon_B",
				"Vigil", "Strike_Cruiser", "Ton_Falk_Escort_Carrier", "Imperial_II_Frigate",
				"DHC_Gunboat",
				"Venator_Star_Destroyer", "MTC_Support", "Victory_I_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Imperial_I_Star_Destroyer_Carrier", "Interdictor_Star_Destroyer",
				"Legator_Star_Dreadnought",
				-- Ground
				"Citadel_Guardsman_Company", "Red_Police_Company", "Imperial_Dark_Jedi_Company", 
				"Arrow_23_Company", "AT_DP_Company",
				"Talon_Flamestrike_Cloud_Car_Company", "Imperial_TNT_Company", "TIE_Crawler_Company", "SPMAT_Company", "AT_AA_Flak_Walker_Company", 
				"Imperial_AT_TE_Walker_Company", "T4A_Company",
			},
			FactionOverride = "Empire",
			StartYear = 12,
			LastYear = 18,
			IntroText = "TEXT_CONQUEST_PROTEUS_PRAKITH",
			IntroHolo = "Foga_Brill_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Prakith",
		},
		["PRENTIOCH"] = {
			FriendlyName = "Prentioch's Dominion",
			Planets = {"KRISELIST","KAAL","BOMIS_KOORI","MIZTOC"},
			LeaderTable = {"PRENTIOCH_PRENTIOCH"},
			LeaderEndingNames = {"Emperor Prentioch"},
			HeroList = {"Prentioch_Prentioch", "Dyrra_Team"},
			UnlockList = {
				-- Space
				"Guardian_Cruiser_Group", "Customs_Corvette", "Lancer_Frigate", "CEC_Light_Cruiser", "Victory_I_Frigate", "Galleon", 
				"Rep_DHC", "DHC_Gunboat", "Imperial_I_Frigate", "Victory_II_Star_Destroyer", 
				"Interdictor_Star_Destroyer", "Tector_Star_Destroyer", "Procurator_Battlecruiser", "Maelstrom_Battlecruiser", 
				"Torpedo_Sphere", "Sorannan_Star_Destroyer", "Altor_Carrier", "Assertor_Star_Dreadnought",
				-- Ground	
				"CSA_Destroyer_Droid_Company", "Imperial_Army_Trooper_Company", "Imperial_Dwarf_Spider_Droid_Company", 
				"Repulsor_Scout_Company", "Scorpenek_Utility_Company", "OG9_Company", 
				"Imperial_UT_AA_Company", "Persuader_Company", "CA_Artillery_Company", "Nemesis_Gunship_Company", "Imperial_VAAT_Company", 
				"C10_Siege_Tower_Company", "Tracked_Mobile_Base_Company", 
				-- Structure
				"Rossum_HQ", "Baktoid_HQ", "Mekuun_HQ", "Colicoid_HQ", "Cygnus_HQ",
			},
			LockList = {"GormTalquist_HQ"},
			IntroText = "TEXT_CONQUEST_PROTEUS_PRENTIOCH",
			IntroHolo = "Utoxx_Prentioch_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Prentioch",
		},
		["PROPHETS"] = {
			FriendlyName = "Prophets of the Dark Side",
			Planets = {"KORRIBAN", "DROMUND_KAAS"},
			LeaderTable = {["KADANN_TEAM"] = {"KADANN"}},
			LeaderEndingNames = {"the Supreme Prophet"},
			HeroList = {"Kadann_Team","Jedgar_Team",},
			UnlockList = {
				-- Space
				"Delta_JV7_Group", "Star_Galleon", "Patrol_Nebulon_B", "Action_VI_Refit", "Arquitens_Refit", 
				"Neutron_Star", "Vindicator_Cruiser", "DHC_Carrier", "Super_Transport_XI_Modified", "Acclamator_Patrol_Refit",
				"Imperial_I_Star_Destroyer_Patrol", "Imperial_I_Star_Destroyer_Carrier", "Tector_Star_Destroyer",
				"Praetor_I_Battlecruiser", "Vengeance_Star_Dreadnought",
				-- Ground
				"PDF_Force_Cultist_Company", "Imperial_Army_Guard_Company", "Darksider_Company", "Terentatek_Company",
				"X34_Technical_Company", "Espo_Walker_91_Company", "RTT_Company", "SP9_Group",
				"Imperial_Heavy_Mobile_Artillery_Company", "Imperial_Modified_LAAT_Company", "Sith_War_Mammoth_Company", "Sith_Strider_Company",
				"Republic_A4_Juggernaut_Company", "Sith_Slayer_Company", "Sith_War_Behemoth_Company", 
			},
			LastYear = 6,
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_PROPHETS",
			IntroHolo = "Kadann_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Prophets",
		},
		["PROTECTORATE"] = {
			FriendlyName = "The Protectorate",
			Planets = {"TRULALIS"},
			LeaderTable = {["ADALRIC_BRANDL_TEAM"] = {"ADALRIC_BRANDL"}},
			LeaderEndingNames = {"Emperor Brandl"},
			HeroList = {"Adalric_Brandl_Team", "Jaalib_Brandl_Protectorate_I", "Fable_Astin_Team"},
			UnlockList = {
				-- Space	
				"Customs_Corvette", "Guardian_Cruiser_Group", "Tartan_Patrol_Cruiser", "Vigil", "Carrack_Cruiser", "Star_Galleon", "Strike_Cruiser", "Strike_Interdictor", 
				"Pursuit_Light_Cruiser", "Vindicator_Cruiser", "Broadside_Cruiser", "Imperial_II_Frigate", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer", 
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer", "Imperial_I_Star_Destroyer_Carrier", "Secutor_Star_Destroyer", 
				"Mandator_III_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Navy_Commando_Company", "Light_Mercenary_Company", "Imperial_Army_74Z_Bike_Company", 
				"Imperial_AT_RT_Company", "Imperial_ISP_Company", "RTT_Company", "INT4_Company",
				"AT_AA_Flak_Walker_Company", "Imperial_Missile_Artillery_Company", "2M_Repulsor_Tank_Company", "Swift_Assault_5_Company", "MAAT_Company",
				"Imperial_A5_Juggernaut_Company", "Heavy_Recovery_Vehicle_Company",
			},
			IntroText = "TEXT_CONQUEST_PROTEUS_PROTECTORATE",
			IntroHolo = "Adalric_Brandl_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Protectorate",
		},
		["QUINTAD"] = {
			FriendlyName = "The Quintad",
			Planets = {"ERIADU","AGOMAR","BELSAVIS"},
			LeaderTable = {"THALASSA_EXECUTRIX"},
			LeaderEndingNames = {"Empress Tarkin"},
			HeroList = {"Thalassa_Executrix", "Garvedon_Captor", "Paige_Tarkin_Team"},
			UnlockList = {
				-- Space	
				"Gozanti_Cruiser_Group", "LAC", "Charger_C70", "CEC_Light_Cruiser", "Carrack_Cruiser", "Galleon", "Starbolt",
				"PDF_DHC", "Rep_DHC", "DHC_Carrier", "Immobilizer_Twin_Well", "Acclamator_I_Carrier", "Victory_I_Star_Destroyer",
				"Invincible_Cruiser", "Imperial_I_Star_Destroyer_Patrol", "Procurator_Battlecruiser",
				"Praetor_I_Battlecruiser", "Mandator_II_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "PDF_Tactical_Unit_Company", "New_Republic_Overracer_Speeder_Bike_Company",
				"Imperial_AT_PT_Company", "1L_Tank_Company", "AT_DP_Company", "Gian_Company",
				"Imperial_Light_Mobile_Artillery_Company", "AT_AA_Flak_Walker_Company", "Imperial_VAAT_Company", "1M_Tank_Company", "1H_Tank_Company",
				"Imperial_A5_Juggernaut_Company",
				-- Structure 
				"CEC_HQ","Tarkin_Estates",
			},
			IntroText = "TEXT_CONQUEST_PROTEUS_QUINTAD",
			IntroHolo = "Mon_Mothma_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Quintad",
		},
		["RADAMA"] = {
			FriendlyName = "Imperial Ord Radama",
			Planets = {"ORD_RADAMA"},
			LeaderTable = {["ELLOR_TEAM"] = {"ELLOR_ORGRAAL"}},
			LeaderEndingNames = {"Emperor Orgraal"},
			HeroList = {"Wellam_Eternal_Wrath", "Jocaos_Team", "Xantus_Team", "Ellor_Team"},
			UnlockList = {
				-- Space	
				"Citadel_Cruiser_Group", "IPV1", "Charger_C70", "Diamond_Frigate", "Marauder_Cruiser", "Carrack_Cruiser", "Ton_Falk_Escort_Carrier", "Star_Galleon",
				"Providence_Carrier_Destroyer", "Rep_DHC", "Gladiator_II", "Victory_II_Star_Destroyer", 
				"Imperial_I_Star_Destroyer", "Interdictor_Star_Destroyer", "Invincible_Cruiser",
				"Allegiance_Battlecruiser", "Bellator_Star_Dreadnought",
				-- Ground
				"IntSec_Operator_Company", "Navy_Commando_Company", "Imperial_Army_Trooper_Company", "Imperial_Army_74Z_Bike_Company",
				"AT_XT_Company", "AT_ST_Company", "Arrow_23_Company",
				"Imperial_AAT_Company", "Imperial_Dropship_Transport_Company", "AT_AA_Flak_Walker_Company", "HAGM_Company",
				"A9_Floating_Fortress_Company", "B5_Juggernaut_Company", "Tracked_Mobile_Base_Company"
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Zsinj_Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_RADAMA",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Radama",
		},
		["RAYTER"] = {
			FriendlyName = "Rayter Sector",
			Planets = {"SOLEM","PAKO_RAMOON"},
			LeaderTable = {["OWEN_TEAM"] = {"NILE_OWEN"}},
			LeaderEndingNames = {"Emperor Owen"},
			HeroList = {"Owen_Team", "Sahreel_Impending_Doom"},
			UnlockList = {
				-- Space	
				"Gamma_Personnel_Carrier_Group", "Gamma_ATR_6_Group", "IPV1", "Lancer_Frigate", "Carrack_Cruiser", "CEC_Light_Cruiser", "Strike_Cruiser", "Star_Galleon",
				"Imperial_DHC", "Gladiator_I", "Immobilizer_418", "Bulwark_I", "Victory_I_Star_Destroyer", 
				"Bulwark_II", "Secutor_Star_Destroyer", 
				"Bulwark_III", "Praetor_II_Battlecruiser", "Bellator_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Mercenary_Company", "Imperial_Army_74Z_Bike_Company", "Imperial_Dwarf_Spider_Droid_Company",
				"Imperial_AT_PT_Company", "AT_ST_Company", "RTT_Company", "AT_DP_Company",
				"SPMAG_Walker_Company", "1M_Tank_Company", "TIE_Crawler_Company", "AT_AA_Walker_Company", "Imperial_Dropship_Transport_Company", "Imperial_AT_AP_Walker_Company", 
				"Imperial_A5_Juggernaut_Company", "PX4_Company",
				-- Structure
				"TransGalMeg_HQ",
			},
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_RAYTER_SECTOR",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Rayter",
		},
		["RESTORED_EMPIRE"] = {
			FriendlyName = "Restored Empire",
			Planets = {"RZ7"},
			LeaderTable= {["ENNIX_DEVIAN_TEAM"] = {"ENNIX_DEVIAN"}},
			LeaderEndingName = {"Emperor Devian"},
			HeroList = {"Ennix_Devian_Team", "Vota_Venator", "Zam_Basdor_Team", "Klemp_Rebuke"},
			UnlockList = {
				-- Space	
				"Imperial_CR90", "Charger_C70", "Carrack_Cruiser_Laser",  "Arquitens", "Galleon_Minelayer", "Pelta_Assault", "Pelta_Support", "Rep_DHC",
				"Acclamator_I_Carrier", "Acclamator_I_Assault", "Acclamator_II", "Venator_Star_Destroyer", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer",
				"Maelstrom_Battlecruiser", "Imperial_I_Star_Destroyer", "Tector_Star_Destroyer", "Acclamator_Destroyer",
				"Praetor_I_Battlecruiser", "Mandator_II_Dreadnought", 
				-- Ground
				"Faux_Stormtrooper_Company", "Stormtrooper_Commando_Company", "Republic_BARC_Company",  
				"Imperial_AT_PT_Company", "Imperial_ISP_Company", "Imperial_ULAV_Company", "Imperial_AT_RT_Company", 
				"Imperial_TX130S_Company", "AV_7_Company", "Imperial_LAAT_Company", "Imperial_AT_AP_Walker_Company", "Imperial_UT_AA_Company", 
				"Imperial_A5_Juggernaut_Company", "Imperial_AT_TE_Walker_Company", "UT_AT_Speeder_Company",
			},
			StartYear = 11,
			IntroText = {"TEXT_CONQUEST_PROTEUS_RESTORED_EMPIRE", [12] = "TEXT_CONQUEST_PROTEUS_RESTORED_EMPIRE_E7"},
			IntroHolo = "Ennix_Devian_Loop",
			PlanetParticle = "Restored_Allies",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Restored_Empire",
		},
		["SECTOR_5"] = { --Zeven Mallat? ; It's in now
			FriendlyName = "Sector 5",
			Planets = {"ODIK", "PRAKITH", "EMPRESS_TETA"},
			LeaderTable = {"YZU_CONSTITUTION"},
			LeaderEndingNames = {"Emperor Yzu"},
			HeroList = {"Yzu_Constitution", "Foga_Brill_Team", "Gann_Team", "Mallat_Team"},
			UnlockList = {
				-- Space
				"Delta_JV7_Group", "Customs_Corvette", "Patrol_Nebulon_B", "Vigil", "Surveyor_Frigate", "Galleon", "Strike_Cruiser",
				"Gladiator_I", "Acclamator_I_Supercruiser", "Imperial_II_Frigate", "Pursuit_Light_Cruiser", "Proteus_Cargo_Ship", "Immobilizer_418_Refit", "Victory_II_Carrier",
				"Imperial_I_Star_Destroyer_Carrier", "Imperial_I_Star_Destroyer_Patrol", "Interdictor_Star_Destroyer",
				"Communications_Battlecruiser", "Altor_Replenishment_Ship", "Vengeance_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Citadel_Guardsman_Company", "Red_Police_Company", "64_Y_Swift_Repulsorlift_Sled_Company",
				"Imperial_AT_PT_Company", "AT_DP_Company", "INT4_Company", "PX7_Company", 
				"Imperial_TNT_Company", "Swift_Assault_5_Company", "MAAT_Company", "Imperial_Heavy_Mobile_Artillery_Company", "AT_AA_Walker_Company", 
				"Imperial_AT_TE_Walker_Cannoneer_Company", "AT_AT_Walker_IC_Company"
			},
			FactionOverride = "Empire",
			LastYear = 11,
			IntroText = "TEXT_CONQUEST_PROTEUS_SECTOR_5",
			IntroHolo = "Malfkla_Yzu_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Sector_5",
		},
		["SELLASAS"] = {
			FriendlyName = "Imperial Sellasas",
			Planets = {"DOLLA", "SELLASAS"},
			LeaderTable = {["JEDSELK_TEAM"] = {"JEDSELK_PX4"}},
			LeaderEndingNames = {"Emperor Jedselk"},
			HeroList = {"Kedler_Eleos", "Jedselk_Team", "Amara_Jedselk_Team", "Tyionsis_Cex_Team"},
			UnlockList = {
				-- Space	
				"Customs_Corvette", "Consular_Refit", "Tartan_Patrol_Cruiser", "Galleon", "Carrack_Cruiser", "Ton_Falk_Escort_Carrier", "Strike_Interdictor",
				"Imperial_DHC", "Proficient_Tender", "Broadside_Cruiser", "Victory_I_Fleet_Star_Destroyer", "Victory_II_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Imperial_I_Star_Destroyer_Carrier", "Acclamator_Battleship",
				"Sorannan_Star_Destroyer", "Bellator_Star_Dreadnought",
				-- Ground
				"Army_Special_Missions_Company", "Elite_Mercenary_Company", "64_Y_Swift_Repulsorlift_Sled_Company",
				"Imperial_AT_PT_Company", "T2A_Company", "SD_6_Droid_Company_Generic",
				"1H_Tank_Company", "Imperial_Dropship_Transport_Company", "Imperial_Light_Mobile_Artillery_Company", "Imperial_AT_AP_Walker_Company",
				"Heavy_Recovery_Vehicle_Company", "A9_Floating_Fortress_Company", 
				-- Structure
				"Yutrane_Trackata_HQ", "CEC_HQ",
				-- Research
				"Sellasas_Loadout_Swap1",
			},
			LockList = {"SD_6_Droid_Company"},
			FactionOverride = "Eriadu_Authority",
			IntroText = "TEXT_CONQUEST_PROTEUS_SELLASAS",
			IntroHolo = "Imperial_Army_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Sellasas",
			CustomRewardTable = true,
		},
		["SHADOWSPAWN"] = {
			FriendlyName = "Shadow Realm",
			Planets = {"MINDOR"},
			LeaderTable = {"CRONAL_SINGULARITY"},
			LeaderEndingNames = {"Emperor Shadowspawn"},
			HeroList = {{"Cronal_Singularity", "Klick_Team", "Shadowspawn_Team", "Rbann_Team"}, [5] = {"Cronal_Singularity", "Klick_Team", "Shadowspawn_Team", "Rbann_Team", "Coross_Vengeance_II",}},
			UnlockList = {
				-- Space
				"YE_4_Group", "Shadow_Customs_Corvette", "Shadow_Vigil", "Lancer_Frigate_Prototype", "Ton_Falk_Escort_Carrier", "Victory_I_Frigate", "Eidolon",
				"Proteus_Cargo_Ship", "Gladiator_II", "Broadside_Cruiser", "Dragon_Heavy_Cruiser", "Immobilizer_418", "Shadow_Acclamator_I_Carrier", "Victory_II_Star_Destroyer", "Procursator_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Command", "Shadow_Imperial_I_Star_Destroyer_Carrier", "Tector_Star_Destroyer",
				"Communications_Battlecruiser", "Shadow_Vengeance_Star_Dreadnought",
				-- Ground
				"Shadow_Stormtrooper_Company", "Shadow_EVO_Trooper_Company", "Shadow_Imperial_Scout_Trooper_Company", "Imperial_Army_74Z_Bike_Company", "Imperial_Dwarf_Spider_Droid_Company",
				"1L_Tank_Company", "AT_DP_Company", "Shadow_ULAV_Company",
				"AT_AA_Flak_Walker_Company", "Shadow_Imperial_TX130T_Company", "SPMAG_Walker_Company", "Deathhawk_Company", "Imperial_Dropship_Transport_Company",
				"A9_Floating_Fortress_Company", "Shadow_Imperial_AT_AT_Walker_Company",
			},
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_SHADOW_REALM",
			IntroHolo = "Shadowspawn_Loop",
			PlanetParticle = "Shadowspawn_Allies",
			CustomFieldBasePad = "Field_Base_Pad_Shadowspawn",
      		CustomRewardTable = true,
		},
		["TAGGE"] = {
			FriendlyName = "House of Tagge",
			Planets = {"TEPASI","BRENTAAL","BONADAN","LANTILLIES","DRUCKENWELL","MONASTERY","KRANN","TISSSHARL","PALLAXIDES"},
			LeaderTable = {"ULRIC_TAGGE"},
			LeaderEndingNames = {"Baron-Emperor Tagge"},
			HeroList = {{"Ulric_Tagge", "Domina_Tagge_Team", "Dimone_Irrv_Team", "Shara_Or_Team"}, [6] = {"Ulric_Tagge", "Dimone_Irrv_Team", "Shara_Or_Team"}},
			UnlockList = {
				-- Space
				"Citadel_Cruiser_Group", "IPV1", "Nebulon_B_Tender", "Lancer_Frigate_PDF", "Nebulon_B2", "Surveyor_Frigate", "CEC_Light_Cruiser", "Super_Transport_VII_Interdictor", 			
				"Picket_DHC", "Pursuit_Light_Cruiser", "Super_Transport_XI_Missile", "Gladiator_I", "MTC_Support", "MTC_Sensor", "MTC_Combat", 
				"Imperial_I_Star_Destroyer_Patrol", "Imperial_I_Star_Destroyer_Command", "Triumph_Star_Destroyer", 
				"CSA_Tagge_Battlecruiser", "Torpedo_Sphere", "Mandator_II_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Imperial_Army_Commando_Company", "Security_Trooper_Company", "Overracer_Speeder_Bike_Company",
				"PX10_Company", "New_Republic_AA5_Company", "Arrow_23_Company", "AT_MP_Company",
				"1M_Tank_Company", "AT_AA_Flak_Walker_Company", "JX40_Company", "Imperial_Missile_Artillery_Company", "SPMAT_Company", "Strikebreaker_Company",
				"Teklos_Company", "C10_Siege_Tower_Company",
				-- Structure
				"TaggeCo_HQ", "Biscuit_Baron",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Zsinj_Empire",
			FactionOverride3 = "Greater_Maldrood",
			IntroText = "TEXT_CONQUEST_PROTEUS_TAGGE",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Tagge",
		},
		["TAMARIN"] = {
			FriendlyName = "Tamarin Sector",
			Planets = {"SEVARCOS","KIRDO","DRAVIAN_STARPORT"},
			LeaderTable = {"RESUUN_RETRIBUTION"},
			LeaderEndingNames = {"Emperor Resuun"},
			HeroList = {"Resuun_Retribution"},
			UnlockList = {
				-- Space
				"Guardian_Cruiser_Lasers_Group", "Customs_Corvette", "Lupus_Missile_Frigate", "Class_C_Frigate", "Victory_II_Frigate",
				"Immobilizer_418", "DHC_Carrier", "Proteus_Cargo_Ship", "Auxilia", "Acclamator_I_Assault", "Super_Transport_XI_Missile", "Dauntless_Transport", "Victory_II_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Patrol", "Invincible_Cruiser", "Imperial_I_Star_Destroyer_Upgunned",
				"Praetor_I_Battlecruiser", "Bellator_Star_Dreadnought", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Guard_Company", "New_Republic_Overracer_Speeder_Bike_Company", "ISB_Infiltrator_Company",
				"PX10_Company", "AT_ST_Company", "AA70_Company", "INT4_Company",
				"S_1_Firehawke_Company", "AT_AI_Walker_Company", "Freerunner_AA_Company", "HAGM_Company", "1H_Tank_Company", "HAET_Company", 
				"PX4_Company", 
				-- Research
				"TAM_Dummy_Research_Scimitar",
			},
			IntroText = "TEXT_CONQUEST_PROTEUS_TAMARIN",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Tamarin",
		},
		["TAPANI"] = {
			FriendlyName = "Tapani Sector",
			Planets = {"FONDOR","MRLSST"},
			LeaderTable = {["JASET_TEAM"] = {"BAL_JASET"}},
			LeaderEndingNames = {"Emperor Jaset"},
			HeroList = {{"Darius_Shield_Breaker", "Corvae_Team", "Jion_Team", "Jaset_Team"}, [7] = {"Darius_Shield_Breaker", "Jion_Team", "Jaset_Team"}},
			UnlockList = {
				-- Space	
				"YE_4_Group", "Mansk_Frigate", "Raider_II_Corvette", "Marauder_Cruiser", "Lancer_Frigate", "Patrol_Nebulon_B", "Strike_Cruiser", "Star_Galleon", "Tapani_Assault_Frigate", 
				"Proficient", "Super_Transport_XI_Modified", "Vindicator_Cruiser", "Immobilizer_418", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Imperial_I_Star_Destroyer_Assault", "Acclamator_Destroyer", "Torpedo_Sphere",
				"Executor_Star_Dreadnought",
				"Tapani_Assault_Frigate",
				-- Ground
				"Firebird_Stormtrooper_Company_Proteus", "Imperial_Army_Guard_Company", "Imperial_74Z_Bike_Company", "Imperial_AT_RT_Company", 
				"TIE_Mauler_Company", "Imperial_Bantha_II_Skiff_Company", "Repulsor_Scout_Company", 
				"1M_Tank_Company", "1H_Tank_Company",
				"AT_AA_Walker_Company",  "Imperial_Light_Mobile_Artillery_Company", "Nemesis_Gunship_Company",  
				"Heavy_Recovery_Vehicle_Company", "PX4_Company", "B5_Juggernaut_Company",
				-- Fighter Hero
				"Red_Star_Location_Set",
				-- Research
				"Proteus_A9_Research",
			},
			LockList = {"Firebird_Stormtrooper_Company"},
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_TAPANI",
			IntroHolo = "Imperial_Army_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Tapani",
		},
		["TIERFON"] = {
			FriendlyName = "Tierfon Sector",
			Planets = {"THUSTRA"},
			LeaderTable = {"TZENKENS_ATLAS"},
			LeaderEndingNames = {"Supreme Commander Tzenkens"},
			HeroList = {"Tzenkens_Atlas"},
			UnlockList = {
				-- Space	
				"Beta_Torpedo_Boat_Group", "Raider_I_Corvette", "Raider_II_Corvette", "Tartan_Patrol_Cruiser", "Eidolon", 
				"Vector_Star_Destroyer", "Victory_II_Carrier", "Procursator_Star_Destroyer", 
				"Imperial_II_Star_Destroyer", "Secutor_Star_Destroyer", "Interdictor_Star_Destroyer", "Imperial_II_Star_Destroyer_Ion", 
				"Praetor_I_Battlecruiser", "Praetor_II_Battlecruiser", "Praetor_Carrier_Battlecruiser", "Altor_Replenishment_Ship", "Assertor_Star_Dreadnought", 
				-- Ground
				"Imperial_Fleet_Commando_Company", "EVO_Trooper_Company", "Imperial_Jumptrooper_Company", "64_Y_Swift_Repulsorlift_Sled_Company",
				"Imperial_AT_RT_Company", "Imperial_ULAV_Company", 
				"Imperial_TX130T_Company", "Deathhawk_Company", "Imperial_Shadow_LAAT_Company", "AT_AA_Missile_Walker_Company", "SPMAG_Walker_Company", "SPMAT_Company",
				"A6_Prototype_Company", "Lancet_Air_Artillery_Company", 
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Zsinj_Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_TIERFON",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			ShipyardCapitalOverride = "Tierfon_Shipyard_Capital",
			CustomFieldBasePad = "Field_Base_Pad_Tierfon",
		},
		["VOGEL"] = {
			FriendlyName = "Dustig Oversector",
			Planets = {"MHAELI","AGUARL"},
			LeaderTable = {["HAUSER_TEAM"] = {"HAUSER_A9"}},
			LeaderEndingNames = {"Supreme Moff Hauser"},
			HeroList = {"Hauser_Team", "Trommer_Ravagor", "Jollie_Team"},
			UnlockList = {
				-- Space	
				"Gamma_ATR_6_Group", "IPV1", "Tartan_Patrol_Cruiser", "Active_Frigate", "Arquitens_Refit",  
				"DHC_Gunboat", "Immobilizer_Twin_Well", "Acclamator_II", "Imperial_I_Frigate", "Proteus_Cargo_Ship", "Victory_II_Star_Destroyer", "Procursator_Star_Destroyer", 
				"Imperial_I_Star_Destroyer_Assault", "Imperial_I_Star_Destroyer_Command",
				"Allegiance_Battlecruiser", "Executor_Star_Dreadnought",
				-- Ground
				"Faux_Stormtrooper_Company", "Imperial_Galactic_Marine_Company", "IntSec_Operator_Company", "Imperial_74Z_Bike_Company", 
				"Repulsor_Scout_Company", "RTT_Company", "Chariot_LAV_Company", 
				"S_1_Firehawke_Company", "Imperial_Heavy_Mobile_Artillery_Company", "MAAT_Company", "Imperial_UT_AA_Company", "Nemesis_Gunship_Company", 
				"A9_Floating_Fortress_Company",
				-- Structure
				"Ubiqtorate_Base"
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Eriadu_Authority",
			IntroText = "TEXT_CONQUEST_PROTEUS_VOGEL_7",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Vogel",
		},
		["WESSEX"] = {
			FriendlyName = "Relgim Oversector",
			Planets = {"PAARIN_MINOR"},
			LeaderTable = {"WESSEX_REDOUBT"},
			LeaderEndingNames = {"Emperor Wessex"},
			HeroList = {"Wessex_Redoubt", "Wessex_Dauntless"},
			UnlockList = {
				-- Space	
				"Guardian_Cruiser_Group", "Raider_I_Corvette", "Raider_II_Corvette", "Victory_II_Frigate", "Nebulon_B2", "Eidolon",
				"Pursuit_Light_Cruiser", "DHC_Carrier", "Proteus_Cargo_Ship", "Acclamator_I_Assault", "Acclamator_II", "Victory_I_Star_Destroyer", "Venator_Star_Destroyer",
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer", "Imperial_II_Star_Destroyer", "Secutor_Star_Destroyer",
				"Allegiance_Battlecruiser", "Communications_Battlecruiser", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Guard_Company", "Navy_Commando_Company", "Imperial_Army_74Z_Bike_Company",
				"Imperial_ISP_Company", "RTT_Company", "Chariot_LAV_Company", "AT_ST_Company", 
				"Imperial_TX130S_Company", "Imperial_Heavy_Mobile_Artillery_Company", "Imperial_AT_AP_Walker_Company", "Imperial_VAAT_Company", "AT_AA_Walker_Company", 
				"A9_Floating_Fortress_Company", "Imperial_AT_AT_Walker_Company",
				-- Research
				"Relgim_ATWalker_Research_Proteus",
			},
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_WESSEX",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Wessex",
		},
		["WILD_SPACE"] = {
			FriendlyName = "Delurin's Empire",
			Planets = {"BORMTER","KARAVIS"},
			LeaderTable = {"DELURIN_GALAXY_DRAGON"},
			LeaderEndingNames = {"Dragon Emperor Delurin"},
			HeroList = {"Delurin_Galaxy_Dragon"},
			UnlockList = {
				-- Space	
				"Pursuer_Enforcement_Ship_Group", "Action_VI_Refit", "Lancer_Frigate_PDF", "Corellian_Buccaneer", "Strike_Cruiser_Light", "Starbolt", "Super_Transport_VII_Interdictor", 
				"Kuari_Princess_Liner", "Acclamator_Patrol_Refit", "Dragon_Heavy_Cruiser", "Super_Transport_XI_Missile", "Vindicator_Cruiser", "Victory_I_Star_Destroyer", "Liberty_Liner",
				"Imperial_I_Star_Destroyer_Patrol", "Invincible_Cruiser", "Praetor_II_Battlecruiser",
				"Mandator_II_Dreadnought", 
				-- Ground
				"Dragon_Trooper_Company", "Light_Mercenary_Company", "Imperial_Army_Guard_Company", "New_Republic_Overracer_Speeder_Bike_Company",
				"Imperial_AT_RT_Company", "Imperial_ISP_Company", "Arrow_23_Company", "AA70_Company", "Imperial_APC_Company",
				"SPMAT_Company", "Talon_Flamestrike_Cloud_Car_Company", "Imperial_Modified_LAAT_Company",
				"AT_OT_Walker_Company", "Imperial_A4_Juggernaut_Company", 
				-- Structure
				"CEC_HQ", "TaggeCo_HQ",
			},
			IntroText = "TEXT_CONQUEST_PROTEUS_WILD_SPACE",
			IntroHolo = "Delurin_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Wild_Space",
		},
		["ZAARIN_REMNANTS"] = {
			FriendlyName = "Zaarin Remnants",
			Planets = {"DANTOOINE"},
			LeaderTable = {"RAVEEN_PREDOMINANT"},
			LeaderEndingNames = {"Emperor Raveen"},
			HeroList = {"Raveen_Predominant", "Thunderer", "Imperator", "Lezner_Team", "17786_Team"},
			FighterHero = {{"DEATHFIRE_GAMMA_SQUADRON","RAVEEN_PREDOMINANT"}},
			FactionOverride = "Empire",
			FactionOverride2 = "Pentastar",
			UnlockList = {
				-- Space	
				"Beta_ETR_3_Group", "Imperial_CR90", "Tartan_Patrol_Cruiser", "CR92A", "Nebulon_B2", "Ton_Falk_Escort_Carrier", "Strike_Cruiser", "Star_Galleon",
				"Immobilizer_418", "Pursuit_Light_Cruiser", "Imperial_II_Frigate", "Procursator_Star_Destroyer", "Venator_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Carrier", "Imperial_II_Star_Destroyer", "Secutor_Star_Destroyer",
				"Praetor_Carrier_Battlecruiser", "Mandator_III_Dreadnought", 
				-- Fighter Hero
				"DEATHFIRE_GAMMA_LOCATION_SET", 
				-- Ground
				"Imperial_Navy_Trooper_Company", "Navy_Commando_Company", "64_Y_Swift_Repulsorlift_Sled_Company",
				"Imperial_ULAV_Company", "TIE_Mauler_Company", "PX7_Company",
				"2M_Repulsor_Tank_Company", "Imperial_Light_Mobile_Artillery_Company", "Talon_Cloud_Car_Company", "Deathhawk_Company", "Imperial_Flashblind_Company",
				"B5_Juggernaut_Company", "Heavy_Recovery_Vehicle_Company", "Lancet_Air_Artillery_Company",
				-- Structure
				"CEC_HQ", "Taim_Bak_HQ", "Sorosuub_HQ","TaggeCo_HQ",
				-- Research
				"Z_Research_MB", "Z_Research_Corona", "Z_Research_Gorath", "Z_Research_AF2", "Z_Research_MTC", "Z_Research_Scimitar",
			},
			IntroText = "TEXT_CONQUEST_PROTEUS_ZAARIN_REMNANTS",
			IntroHolo = "Raveen_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Zaarin",
		},
		["ZERO_COMMAND"] = {
			FriendlyName = "Zero Command",
			Planets = {{"KALIST", "THOMORK", "ABREGADO_RAE", "BELGAROTH"}, [10] = {"KALIST", "THOMORK", "ABREGADO_RAE", "BELGAROTH", "ATRAVIS", "MUSTAFAR"}},
			LeaderTable = {"HARRSK_WHIRLWIND","HARRSK_SHOCKWAVE"},
			LeaderEndingNames = {"Emperor Harrsk"},
			HeroList = {"Harrsk_Whirlwind", "Noils_AT_AT_Walker_Team", "Agamar_Meniscus", "Desanne_Redemption", "Qua_Team"},
			UnlockList = {
				-- Space
				"Raider_I_Corvette", "Active_Frigate", "Vigil",
				"Gladiator_I", "Acclamator_I_Support", "Vindicator_Cruiser", "Immobilizer_418", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer", "Procursator_Star_Destroyer",
				"Interdictor_Star_Destroyer", "Aggressor_Star_Destroyer", "Imperial_I_Star_Destroyer_Carrier", "Imperial_II_Star_Destroyer", "Tector_Star_Destroyer",
				"Allegiance_Battlecruiser", "Impellor_Carrier", "Compellor_Battlecruiser",
				-- Ground
				"Imperial_Navy_Trooper_Company", "Imperial_Fleet_Commando_Company", 
				"TIE_Mauler_Company", "PX10_Company", "PX7_Company",
				"Imperial_TNT_Company", "Imperial_A5RX_Company", "TIE_Crawler_Company", "New_Republic_MPTL_Company",
				"Tracked_Mobile_Base_Company", "Tracked_Shield_Disabler_Company", "XR85_Company",
				-- Research
				"Harrsk_Megador_Dummy_1", "Harrsk_Megador_Dummy_2", "Desanne_Dominion_Dummy",
			},
			LastYear = 11,
			FactionOverride = "Empire",
			IntroText = {"TEXT_CONQUEST_HARRSK_DEEPCORE_E1_3", [5] = "TEXT_CONQUEST_HARRSK_DEEPCORE_E4", [11] = "TEXT_CONQUEST_HARRSK_DEEPCORE_E6"},
			IntroHolo = "Harrsk_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Zero_Command",
		},
		["ZSINJ_REMNANTS"] = { --Shenanigans in the main plugin mean you can also use this with Zsinj's faction slot
			FriendlyName = "Zsinj Remnants",
			Planets = {"JAMINERE","VJUN","PHINDAR","NEW_BORNALEX","ZIOST","LUR","KAURON"},
			LeaderTable = {},
			LeaderEndingNames = {"a new Emperor"},
			HeroList = {"Banjeer_Quasar","Teubbo_Team","Lanu_Pasiq_Team","Nabyl_Hawkbat","Raptor_Commando_Company","Raptor_Commando_Company"},
			UnlockList = {
				-- Space
				"YE_4_Group","Imperial_CR90","Ipv1_Gunboat_Proteus","Lancer_Frigate_PDF","Carrack_Cruiser_Laser","Patrol_Nebulon_B","Starbolt","Strike_Cruiser_Light","Marauder_Missile_Cruiser",
				"Victory_I_Fleet_Star_Destroyer","Space_Arc_Cruiser","Kuari_Princess_Liner","Immobilizer_418_Refit","Gladiator_II","Neutron_Star",
				"Imperial_I_Star_Destroyer_Assault","Imperial_II_Star_Destroyer_Ion","Procurator_Battlecruiser",
				"Sorannan_Star_Destroyer","Altor_Replenishment_Ship","Legator_Star_Dreadnought",
				-- Ground
				"Faux_Stormtrooper_Company","Raptor_Trooper_Company","Raptor_Commando_Company","New_Republic_Overracer_Speeder_Bike_Company",
				"PX10_Company","PX7_Company","INT4_Company","Chariot_LAV_Company",
				"AT_AA_Flak_Walker_Company","SPMAG_Walker_Company","Swift_Assault_5_Company","Imperial_AT_AP_Walker_Company","HAET_Company",
				"Teklos_Company","A9_Floating_Fortress_Company","B5_Juggernaut_Company"},
			StartYear = 7,
			LastYear = 9,
			IntroText = "TEXT_CONQUEST_ZSINJ_REMNANTS_INTRO_E3",
			IntroHolo = "Llon_Banjeer_Loop",
			PlanetParticle = "ZE_Allies",
			CustomFieldBasePad = "Field_Base_Pad_Zsinj_Remnants",
		},
	-- Project Proteus Original
		["ANAXES"] = {
			FriendlyName = "Azure Hammer Command",
			Planets = {"ANAXES"},
			LeaderTable = {"KIEZ_EMPIRE"},
			LeaderEndingNames = {"Emperor Kiez"},
			HeroList = {"Kiez_Empire", "Wermis_Empire"},
			UnlockList = {
				-- Space
				"Gamma_Shuttle_A_Group", "Bayonet_Cruiser", "Lancer_Frigate", "Surveyor_Frigate", "Victory_II_Frigate",
				"Acclamator_I_Assault", "Acclamator_I_Carrier", "Imperial_DHC", "Acclamator_I_Support", "Victory_I_Star_Destroyer", "Procursator_Star_Destroyer",
				"Imperial_II_Star_Destroyer", "Interdictor_Star_Destroyer", "Tector_Star_Destroyer", "Invincible_Cruiser_Modernized",
				"Allegiance_Battlecruiser", "Lucrehulk_Auxiliary_Proteus", "Praetor_II_Battlecruiser", "Mandator_II_Dreadnought", "Assertor_Star_Dreadnought",
				-- Ground
				"Imperial_Navy_Trooper_Company", "Navy_Commando_Company", "Imperial_Fleet_Commando_Company",
				"Imperial_AT_PT_Company", "Scorpenek_Company", "AT_MP_Company", "AT_DP_Company",
				"Nemesis_Gunship_Company", "TIE_Crawler_Company", "SPMAT_Company", "Imperial_AT_AP_Walker_Company",
				"Imperial_A5_Juggernaut_Company", "A9_Floating_Fortress_Company", "C10_Siege_Tower_Company", "Lancet_Air_Artillery_Company", "Heavy_Recovery_Vehicle_Company",
			},
			FactionOverride2 = "Independent_Forces",
			StartYear = 4,
			LastYear = 8,
			IntroText = "TEXT_CONQUEST_PROTEUS_ANAXES",
			IntroHolo = "Feyet_Kiez_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Anaxes",
		},
		["ALLIED_TION"] = {
			FriendlyName = "Allied Tion Sector",
			Planets = {"JAMINERE"},
			LeaderTable = {"GRONN_ACROPORA"},
			LeaderEndingNames = {"Emperor Gronn"},
			HeroList = {"Gronn_Acropora"},
			UnlockList = {
				-- Space
				"Crusader_Gunship", "Ipv1_Gunboat_Proteus", "Trenchant", "Nebulon_B_Tender", "CC7700", "Victory_I_Frigate", "Victory_II_Frigate",
				"DHC_Gunboat", "Neutron_Star_Tender", "Super_Transport_XI_Missile", "Procursator_Star_Destroyer", "Vector_Star_Destroyer",
				"Tector_Star_Destroyer", "Triumph_Star_Destroyer",
				"Allegiance_Battlecruiser", 
				-- Ground
				"Imperial_Navy_Trooper_Company", "Imperial_Army_Guard_Company", "SD_6_Droid_Company_Generic",
				"PX10_Company", "AT_DP_Company", "Imperial_AT_RT_Company",
				"AT_AA_Walker_Company", "SPMAT_Company", "SPMAG_Company", "T4A_Company",
				"Imperial_A5_Juggernaut_Company", "Heavy_Recovery_Vehicle_Company", "Imperial_AT_AT_Walker_Company",

			},
			LockList = {"SD_6_Droid_Company"},
			FactionOverride = "Empire",
			FactionOverride2 = "Independent_Forces",
			FactionOverride3 = "Zsinj_Empire",			
			StartYear = 4,
			LastYear = 10,
			IntroText = "",
			IntroHolo = "",
			CustomFieldBasePad = "Field_Base_Pad_Allied_Tion",
		},
		["BALMORRA"] = {
			FriendlyName = "Independent Balmorra",
			Planets = {"BALMORRA"},
			LeaderTable = {["BELTANE_TEAM"] = {"BELTANE_AT_ST_A"}},
			LeaderEndingNames = {"Galactic Governor Beltane"},
			HeroList = {"BELTANE_TEAM"}, 
			UnlockList = {
				-- Space 
				"Beta_ETR_3_Group", "IPV1", "Lancer_Frigate", "Marauder_Missile_Cruiser", "Class_C_Frigate", "CC7700_E", 
				"Proteus_Missile_DHC", "Gladiator_II", "Proficient_Tender", "Broadside_Cruiser", "Captor", "Procursator_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Assault", "Triumph_Star_Destroyer", "Maelstrom_Battlecruiser",  
				"Bulwark_III", "Assault_Sphere", "KDY_Demonstration_Dreadnought", 
				-- Ground
				"PDF_Tactical_Unit_Company", "Imperial_Dwarf_Spider_Droid_Company", "Overracer_Speeder_Bike_Company",
				"AT_ST_Company", "AAC_1_Company", "RTT_Company", "SD_9_Droid_Company_Generic", "SD_10_Droid_Company_Generic",
				"Freerunner_Assault_Company", "MAL_Rocket_Vehicle_Company", "AT_AA_Missile_Walker_Company", "X1_Viper_Droid_Company_Generic", 
				"Tracked_Mobile_Base_Company", "Imperial_AT_TE_Walker_Company",
				-- Research
				"Proteus_A9_Research",
			},
			LockList = {"SD_6_Droid_Company", "SD_9_Droid_Company", "SD_10_Droid_Company", "X1_Viper_Company"},
			FactionOverride = "Empire",
			FactionOverride2 = "Independent_Forces",
			StartYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_BALMORRA",
			IntroHolo = "Imperial_Army_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Balmorra",
		},
		["BATCH"] = {
			FriendlyName = "Batch's Empire",
			Planets = {"PREFSBELT"},
			LeaderTable = {"BATCH_MENISCUS"},
			LeaderEndingNames = {"Emperor Batch"},
			HeroList = {"Batch_Meniscus", "Agamar_Mephitis"},
			UnlockList = {
				-- Space 
				"Gamma_ATR_6_Group", "IPV1", "Lancer_Frigate_Prototype", "Active_Frigate", "Quasar", "Vigil",
				"Pursuit_Light_Cruiser", "Immobilizer_418", "Neutron_Star_Tender", "Vindicator_Carrier", "Acclamator_I_Carrier", "Victory_II_Carrier", "Victory_I_Fleet_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Secutor_Star_Destroyer", "Acclamator_Battleship", "Imperial_II_Star_Destroyer_Ion",
				"Altor_Carrier", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Navy_Trooper_Company", "64_Y_Swift_Repulsorlift_Sled_Company",
				"RTT_Company", "PX10_Company", "INT4_Company",
				"Imperial_UT_AA_Company","1M_Tank_Company", "Imperial_Missile_Artillery_Company", "Imperial_Modified_LAAT_Company",
				"Heavy_Recovery_Vehicle_Company", "Imperial_A5_Juggernaut_Company",
				-- Research
				"Dummy_Research_Batch_Fighters", "Dummy_Research_Batch_Infantry", "Dummy_Research_Batch_Vehicles", "Dummy_Research_Batch_Ships",
			},
			FactionOverride = "Pentastar",
			StartYear = 4,
			LastYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_BATCH",
			IntroHolo = "Batch_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Batch",
		},
		--[[
		["BLACK_FLEET"] = {
			FriendlyName = "Black Sword Command",
			Planets = {"Nzoth", "Doorink", "Zfell", "Jtptan", "Polneye", "Prildaz"},
			LeaderTable = {""},
			LeaderEndingNames = {"Supreme Moff "},
			HeroList = {""},
			UnlockList = {
				Space 
				
				Ground
				
				Research
				
			},
			FactionOverride = "Yevetha",
			LastYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_BLACK_FLEET",
			IntroHolo = "_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Black_Fleet",
		},
		]]
		["BRANDEI"] = {
			FriendlyName = "Thrawn Remnants",
			Planets = {"JARDEEN"},
			LeaderTable = {"BRANDEI_JUDICATOR"},
			LeaderEndingNames = {"Grand Admiral Brandei"},
			HeroList = {"Brandei_Judicator", "Dezon_Constrainer", "Harbid_Deaths_Head", "Aban_Bellicose"}, 
			UnlockList = {
				-- Space 
				"Beta_Shuttle_Group", "Imperial_CR90", "Lancer_Frigate", "Class_C_Frigate", "Quasar", "Strike_Cruiser", "Carrack_Cruiser", "Imperial_Boarding_Shuttle",
				"Acclamator_I_Carrier", "Acclamator_I_Support", "Immobilizer_Twin_Well", "Vindicator_Cruiser", "Victory_I_Fleet_Star_Destroyer", "Venator_Ion_Refit",
				"Imperial_I_Star_Destroyer", "Tector_Star_Destroyer", "Acclamator_Battleship",
				"Allegiance_Battlecruiser", "Impellor_Carrier", "Praetor_II_Battlecruiser",
				-- Ground
				"Imperial_Navy_Trooper_Company", "Navy_Commando_Company", "Imperial_Fleet_Commando_Company", "Republic_BARC_Company",
				"PX7_Company", "Imperial_AT_PT_Company", "AT_DP_Company", 
				"Imperial_TX130T_Company", "AT_AA_Walker_Company", "SPMAG_Walker_Company", "Imperial_LAAT_Company", "MZ8_Tank_Company", "Deathhawk_Company",
				"Canderous_Assault_Tank_Lasers_Company", "Imperial_AT_AT_Walker_Turbolaser_Refit_Company", "Imperial_A5_Juggernaut_Company",
				-- Research
				"Gorath_Research_Proteus", "Dummy_Research_Brandei_Stealth_ISD",
			},
			FactionOverride = "Rebel",
			StartYear = 10,
			IntroText = "",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Brandei",
		},
		["BORMEA"] = {
			FriendlyName = "Bormea Sector Command",
			Planets = {"BRENTAAL","CHANDRILA","CORULAG"},
			LeaderTable = {["CAGLIO"] = {"JAMSON_CAGLIO"}},
			LeaderEndingNames = {"Grand Moff Caglio"},
			HeroList = {"Jamson_Caglio", "Fouc_Impounder", "Dalia_Tovin_Team", "Lon_Isoto_Eviscerator"}, 
			UnlockList = {
				-- Space 
				"Guardian_Cruiser_Group", "Customs_Corvette", "Action_VI_Refit", "Vigil", "Carrack_Cruiser", "Starbolt", "Nebulon_B_Tender", "Surveyor_Frigate", 
				"Acclamator_I_Support", "Acclamator_Patrol_Refit", "Super_Transport_XI_Modified", "Victory_I_Star_Destroyer_Patrol", "Immobilizer_418_Refit", "Procursator_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Patrol", "Interdictor_Star_Destroyer", "Procurator_Battlecruiser", 
				"Communications_Battlecruiser", "Bellator_Star_Dreadnought", 
				-- Ground
				"Imperial_Navy_Trooper_Company", --[["Customs_Patrol_Company",]] "Combat_Probot_Company", "64_Y_Swift_Repulsorlift_Sled_Company",
				"TIE_Mauler_Company", "RTT_Company", "Chariot_LAV_Company",
				"TIE_Crawler_Company", "Imperial_A5RX_Company", "Imperial_LAAT_Company", "Imperial_Missile_Artillery_Company", 
				"B5_Juggernaut_Company", "Teklos_Company",
				-- Research
				"Bormea_Modernization", "Fouc_Naval_Transfer",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Rebel",
			StartYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_BORMEA",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Bormea",
		},
		["CARIDA"] = {
			FriendlyName = "Imperial Carida",
			Planets = {"CARIDA"},
			LeaderTable = {"Furgan"},
			LeaderEndingNames = {"Emperor Furgan"},
			HeroList = {""},
			UnlockList = {
				-- Space 
				
				-- Ground
				
				-- Research
				
			},
			FactionOverride = "Empire",
			StartYear = 4,
			LastYear = 11,
			IntroText = "TEXT_CONQUEST_PROTEUS_CARIDA",
			IntroHolo = "_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Carida",
		},
		["CENTRALITY"] = {
			FriendlyName = "Imperial Centrality",
			Planets = {"RINGNELDIA"},
			LeaderTable = {"LEHHETT_VAINGLORIOUS"},
			LeaderEndingNames = {"Emperor Lehhett"},
			HeroList = {"Lehhett_Vainglorious"},
			UnlockList = {
				-- Space 
				"Gozanti_Cruiser_Group", "Imperial_CR90", "Imperial_DP20", "Arquitens", "Starbolt", "Galleon", "Lancer_Frigate_PDF", "Carrack_Cruiser_Laser",
				"Hornet_Assault_Carrier", "Imperial_DHC", "DHC_Carrier", "DHC_Interdictor", "Acclamator_I_Assault", "Victory_I_Fleet_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Patrol", "Invincible_Cruiser", "Procurator_Battlecruiser",
				"Praetor_I_Battlecruiser", "Mandator_II_Dreadnought",
				-- Ground
				"Mercenary_Company", "Imperial_Army_Trooper_Company", "Heavy_PDF_Company",
				"SP9_Group", "Imperial_ULAV_Company", "Espo_Walker_91_Company", 
				"AV_7_Company", "Imperial_VAAT_Company", "T4A_Company", "Imperial_UT_AA_Company", "SPMAT_Company",
				"Imperial_A5_Juggernaut_Company", "Tracked_Mobile_Base_Company",
				-- Research
				"Dummy_Research_C_MDHC", "Dummy_Research_C_Hutt",
			},
			FactionOverride = "Independent_Forces",
			StartYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_CENTRALITY",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Centrality",
		},
		["COMPNOR"] = {
			FriendlyName = "COMPNOR",
			Planets = {"BRENTAAL", "ALSAKAN", "IXTLAR"},
			LeaderTable = {["CRUEYA_VANDRON_TEAM"] = {"CRUEYA_VANDRON"}},
			LeaderEndingNames = {"Emperor Vandron"},
			HeroList = {{"Crueya_Vandron_Team", "Pollux_Hax_Team", "Il_Raz_EmperorsDisciple"}, [6] = {"Crueya_Vandron_Team"}},
			UnlockList = {
				-- Space 
				"Gamma_Shuttle_B_Group", "IPV1", "CR92A", "Tartan_Patrol_Cruiser", "Star_Galleon", "Arquitens_Refit", "Ton_Falk_Escort_Carrier", "Strike_Cruiser",
				"Immobilizer_418_Refit", "Vindicator_Cruiser", "MTC_Sensor", "MTC_Support", "Imperial_II_Frigate", "Victory_II_Star_Destroyer", "Venator_8X",
				"Imperial_I_Star_Destroyer", "Imperial_II_Star_Destroyer", "Imperial_I_Star_Destroyer_Carrier",
				"Communications_Battlecruiser", "Praetor_II_Battlecruiser", "Executor_Star_Dreadnought",
				-- Ground
				"Compforce_Assault_Company", "ISB_Infiltrator_Company", "CSA_Destroyer_Droid_Company", "Imperial_74Z_Bike_Company",
				"PX10_Company", "AT_ST_A_Company", "Scorpenek_Company",
				"TIE_Crawler_Company", "Persuader_Company", "JX40_Company", "Nemesis_Gunship_Company", "AT_AA_Laser_Walker_Company", "SPMAG_Walker_Company",
				"A9_Floating_Fortress_Company", "Imperial_AT_AT_Walker_Company",
				-- Research
				-- Structures
				"ISB_HQ",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Rebel",
			StartYear = 4,
			LastYear = 11,
			IntroText = "TEXT_CONQUEST_PROTEUS_COMPNOR",
			IntroHolo = "_Loop",
			CustomFieldBasePad = "Field_Base_Pad_COMPNOR",
		},
        --[[
		["IMPERIAL_CORELLIA"] = {
		    FriendlyName = "Imperial Corellia",
		 	Planets = {"CORELLIA"},
		 	LeaderTable = {"PITTA_TORPEDO_SPHERE"},
		 	LeaderEndingNames = {"Emperor Pitta"},
		 	HeroList = {"Pitta_Torpedo_Sphere"},
		 	UnlockList = {
		 		 Space 
				
		 		 Ground
				
		 		 Research
				
		 	},
		 	FactionOverride = "Corellia",
		 	FactionOverride2 = "Empire",
		 	StartYear = 4,
		 	LastYear = 6,
		 	IntroText = "TEXT_CONQUEST_PROTEUS_CORELLIA",
		 	IntroHolo = "_Loop",
		 	CustomFieldBasePad = "Field_Base_Pad_Corellia", TODO
		 	RandomRosterTable = true,
		},
		]]
		["DROMMEL"] = {
			FriendlyName = "Oplovis Sector",
			Planets = {"KETARIS", "OPLOVIS", "SOULLEX"},
			LeaderTable = {"DROMMEL_WOLFS_CLAW"},
			LeaderEndingNames = {"Emperor Drommel"},
			HeroList = {"Reder_Krieger", "Niclara_Pulsars_Revenge", "Drommel_Wolfs_Claw", "Gastos_Niovi_Team"},
			UnlockList = {
				-- Space 
				"Gamma_Personnel_Carrier_Group", "Customs_Corvette", "CR92A", "Ipv1_Gunboat_Proteus",  "Tartan_Patrol_Cruiser", "Star_Galleon", "Carrack_Cruiser", "Ton_Falk_Escort_Carrier", "Strike_Cruiser",
				"Immobilizer_418", "Vindicator_Cruiser", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Imperial_II_Star_Destroyer",
				"Torpedo_Sphere", "Sorannan_Star_Destroyer", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Fleet_Commando_Company", "Navy_Commando_Company", "Imperial_Navy_Trooper_Company", "Imperial_Army_Guard_Company",
				"PX7_Company", "AT_ST_Company", "PX10_Company",
				"Swift_Assault_5_Company", "1HB_Tank_Company", "Deathhawk_Company", "Imperial_Dropship_Transport_Company", "AT_AA_Flak_Walker_Company", "Imperial_Light_Mobile_Artillery_Company",
				"PX4_Company", "A9_Floating_Fortress_Company",


				-- Research
				"Generic_Dummy_Research_Armored_Interceptor"
			},
			FactionOverride = "Empire",
			StartYear = 4,
			LastYear = 16,
			IntroText = "TEXT_CONQUEST_PROTEUS_DROMMEL",
			IntroHolo = "Drommel_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Drommel",
		},
		["EMPIRE_REBORN"] = {
			FriendlyName = "Empire Reborn",
			Planets = {"VJUN", "BESPIN", "ALZOC", "CHALCEDON", "RUUSAN"},
			LeaderTable = {"FYYAR_DOOMGIVER_EMPEROR", ["HETHRIR_TEAM"] = {"HETHRIR"}},
			LeaderEndingNames = {"Emperor Fyyar the First", "Omnipotent Master Hethrir"},
			HeroList = {"Hethrir_Team", "Fyyar_Doomgiver", "Desann_Team", "Antinnis_Tremayne_Team","Tavion_Axmis_Team", "Nobles_Team"}, 
			UnlockList = {
				-- Space 
				"Gozanti_Cruiser_Group", "Imperial_CR90", "Trenchant", "Class_C_Frigate", "Strike_Cruiser_Gorath", "Ton_Falk_Escort_Carrier", "Corona_Tender", 
				"Imperial_DHC", "Lictor", "Immobilizer_418", "Victory_II_Carrier", "Procursator_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Patrol", "Imperial_II_Star_Destroyer", "Secutor_Star_Destroyer",  
				"Allegiance_Battlecruiser", "Praetor_II_Battlecruiser", "Vengeance_Star_Dreadnought",
				-- Ground
				"Faux_Stormtrooper_Company", "Reborn_Dark_Jedi_Company", "Reborn_Shadowtrooper_Company", "64_Y_Swift_Repulsorlift_Sled_Company", 
				"AT_ST_A_Company", "Arrow_23_Company", "Scorpenek_Company", "Imperial_APC_Company",
				"TIE_Crawler_Company", "AV_7_Company", "Imperial_Shadow_LAAT_Company", "AT_AA_Flak_Walker_Company",
				"A9_Floating_Fortress_Company", "AT_AT_Walker_IC_Company", 
				-- Dummies
				"Fyyar_Regime_Dummy",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Rebel",
			FactionOverride3 = "Independent_Forces",
			StartYear = 11,
			LastYear = 14,
			IntroText = "TEXT_CONQUEST_PROTEUS_REBORN",
			IntroHolo = "Galak_Fyyar_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Empire_Reborn",
		},
		["FEL"] = {
			FriendlyName = "Imperial Brentaal",
			Planets = {"BRENTAAL"},
			LeaderTable = {"FEL_EVISCERATOR"},
			LeaderEndingNames = {"Emperor Fel"},
			HeroList = {"FEL_EVISCERATOR"},
			FighterHero = {{"PHENNIR_BETA_SQUADRON","FEL_EVISCERATOR"}},
			UnlockList = {"CR92A", "Phennir_Beta_Squadron_Location_Set"},
			--LockList = {"IPV1"},
			FactionOverride = "Empire",
			LastYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_BRENTAAL",
			IntroHolo = "",
			CustomFieldBasePad = "Field_Base_Pad_Fel",
		},
		["GRUNGER"] = {
			FriendlyName = "Grunger's Empire",
			Planets = {"GARGON", "ORDO"},
			LeaderTable= {"GRUNGER_MAHLER"},
			LeaderEndingNames = {"Emperor Grunger"},
			HeroList = {"Grunger_Mahler", "Roek_Reckoning", "Jaeffis_Punisher"},
			UnlockList = {
				-- Space
				"Pursuer_Enforcement_Ship_Group", "Crusader_Gunship", "Lancer_Frigate_PDF", "Arquitens_Refit", "Carrack_Cruiser", "Strike_Cruiser", "Ton_Falk_Escort_Carrier",
				"Immobilizer_Twin_Well", "Gladiator_II", "Vindicator_Carrier", "Lictor", "Victory_II_Star_Destroyer", "Venator_8X",
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer_Upgunned", "Imperial_II_Star_Destroyer", "Secutor_Star_Destroyer",
				"Praetor_Carrier_Battlecruiser", "Sorannan_Star_Destroyer", "Bellator_Star_Dreadnought", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Mandalorian_Commando_Company", "Imperial_Galactic_Marine_Company", "Imperial_Army_74Z_Bike_Company",
				"Imperial_AT_PT_Company", "AT_DP_Company", "AT_ST_A_Company", "RTT_Company",
				"AT_AA_Walker_Company", "Imperial_TX130S_Company", "MZ8_Tank_Company", "2M_Repulsor_Tank_Company", "AV_7_Company", "Imperial_LAAT_Company",
				"Canderous_Assault_Tank_Lasers_Company", "A9_Floating_Fortress_Company", "Imperial_AT_AT_Walker_Company",
				-- Research
				"GRU_Dummy_Research_Scimitar",
			},
			LastYear = 6,
			LockList = {"Mandalorian_Commando_Influence_Company"},
			FactionOverride = "Mandalorians",
			IntroText = "TEXT_CONQUEST_PROTEUS_GRUNGER",
			IntroHolo = "Grunger_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Grunger",
		},
		["LANOX"] = {
			FriendlyName = "Imperial Loyalists",
			Planets = {"MAKEM_TE", "OSSUS"},
		    LeaderTable = {"LANOX_HAZARD"},
			LeaderEndingNames = {"Imperial Regent Lanox"},
			HeroList = {"Lanox_Hazard", "Dunhausen_Espa", "Muzzer_Whaladon"}, 
			UnlockList = {
				-- Space 
				"YE_4_Group", "Imperial_CR90", "CR92A", "Lancer_Frigate", "Quasar", "Carrack_Cruiser_Laser", "Star_Galleon",
				"Broadside_Cruiser", "DHC_Interdictor", "DHC_Gunboat", "Vindicator_Cruiser", "Acclamator_I_Assault", "Venator_Star_Destroyer", "Victory_I_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Acclamator_Battleship", "Triumph_Star_Destroyer",
				"Allegiance_Battlecruiser", "Sorannan_Star_Destroyer", "Vengeance_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Guard_Company", "Imperial_Navy_Trooper_Company", "Imperial_Scout_Trooper_Company", "Imperial_Army_74Z_Bike_Company",
				"PX10_Company", "AT_ST_A_Company", "Imperial_Gaba18_Company", "Skyhopper_Primitive_Company",
				"Imperial_AT_AP_Walker_Company", "AT_AA_Walker_Company", "Imperial_TNT_Company", "Swift_Assault_5_Company", "Imperial_Missile_Artillery_Company",
				"Imperial_A4_Juggernaut_Company", "PX4_Company", "Tracked_Shield_Disabler_Company",
				-- Research
				"Dummy_Research_Lanox_Fighter",
			},
			FactionOverride = "Empire",
			StartYear = 11,
			IntroText = "",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Lanox",
		},
		["MINOS"] = {
			FriendlyName = "Minos Cluster",
			Planets = {"UTAPAU"},
			LeaderTable = {"TORSCH_APPROPRIATOR"},
			LeaderEndingNames = {"Emperor Torsch"},
			HeroList = {"Torsch_Appropriator", "Raas_Team"},
			UnlockList = {
				-- Space 
				"Guardian_Cruiser_Group", "Customs_Corvette", "Surveyor_Frigate", "Munifex", "Quasar", "Marauder_Picket_Cruiser", "Victory_I_Frigate",
				"Imperial_I_Frigate", "Neutron_Star", "Neutron_Star_Tender", "Imperial_DHC", "Victory_I_Star_Destroyer", "Immobilizer_418_Refit", "Acclamator_I_Assault",
				"Imperial_II_Star_Destroyer_Sentry", "Triumph_Star_Destroyer", "Imperial_I_Star_Destroyer_Patrol",
				"Communications_Battlecruiser", "Bellator_Star_Dreadnought",
				-- Ground
				"Imperial_Navy_Trooper_Company", "ISB_Infiltrator_Company", "Imperial_Army_Trooper_Company", "Imperial_74Z_Bike_Company",
				"Imperial_ISP_Company", "Chariot_LAV_Company", "Imperial_ULAV_Company", "PX7_Company",
				"008_Speeder_Company", "Imperial_Light_Mobile_Artillery_Company", "Imperial_Modified_LAAT_Company", "Imperial_UT_AA_Company", "HAET_Company", "Imperial_AT_AP_Walker_Company",
				"Imperial_A5_Juggernaut_Company", "PX4_Company", "Heavy_Recovery_Vehicle_Company",
				-- Research
				"Dummy_Research_C_MDHC"
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Eriadu_Authority",
			StartYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_MINOS",
			IntroHolo = "_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Minos",
		},
		["NIVERS"] = {
			FriendlyName = "Nivers' Empire",
			Planets = {"STENOS"},
		    LeaderTable = {["NIVERS_TEAM"] = {"NIVERS_AT_AT_WALKER"}},
			LeaderEndingNames = {"Emperor Nivers"},
			HeroList = {"Nivers_Team"}, 
			UnlockList = {
				-- Space
				"YZ_775_Freighter_Group", "Raider_I_Corvette", "Tartan_Patrol_Cruiser", "Corellian_Buccaneer", "Ion_Vigil", "Strike_Cruiser_Light", "Strike_Interdictor", "Carrack_Cruiser_Laser", "Starbolt_Tender", "Ton_Falk_Escort_Carrier", 
				"Neutron_Star_Mercenary", "Comms_DHC", "Broadside_Cruiser", "Gladiator_I", "Proficient_Tender", "Acclamator_I_Carrier", "Procursator_Star_Destroyer", 
				"Interdictor_Star_Destroyer", "Imperial_II_Star_Destroyer",
				"Mandator_II_Dreadnought",
				-- Ground
				"Army_Special_Missions_Company", "Stormtrooper_Commando_Company", "Republic_BARC_Company", 
				"Repulsor_Scout_Company", "RTT_Company", "1L_Tank_AV_Company", "Chariot_LAV_Company", 
				"AT_AA_Flak_Walker_Company", "SPMAG_Walker_Company", "HAET_Company", 
				"Imperial_AT_TE_Walker_Company", "Imperial_AT_AT_Walker_Company", 
				-- Research
				"Dummy_Research_Nivers_Missile_Fighters", "Dummy_Research_Nivers_Aggressor", 
			},
			FactionOverride = "Zsinj_Empire",
			LastYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_NIVERS",
			IntroHolo = "Nigel_Nivers_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Nivers",
		},
		["PRAJI"] = {
			FriendlyName = "Imperial Kaikielius",
			Planets = {"KAIKIELIUS", "AARGAU"},
			LeaderTable = {"PRAJI_SECUTOR"},
			LeaderEndingNames = {"Emperor Praji"},
			HeroList = {"Praji_Secutor", "Tannon_Praji_Team", "Collin_Praji_Team"}, 
			UnlockList = {
				-- Space 
				"Guardian_Cruiser_Group", "Customs_Corvette", "Strike_Cruiser_Gorath", "Ton_Falk_Escort_Carrier", "Trenchant",
				"Modernized_DHC", "Immobilizer_Twin_Well", "Gladiator_II", "Proteus_Cargo_Ship", "Vindicator_Carrier", "MTC_Sensor", "Victory_II_Carrier", "Vector_Star_Destroyer", 
				"Imperial_I_Star_Destroyer_Upgunned", "Imperial_II_Star_Destroyer", "Secutor_Star_Destroyer",
				"Sorannan_Star_Destroyer", "Praetor_Carrier_Battlecruiser", "Mandator_III_Dreadnought",
				-- Ground
				"Imperial_Galactic_Marine_Company", "Imperial_Scout_Trooper_Company", "Stormtrooper_Commando_Company", "64_Y_Swift_Repulsorlift_Sled_Company", 
				"AT_ST_A_Company", "AT_DP_Company", "Chariot_LAV_Company", "PX7_Company",
				"Imperial_Dropship_Transport_Company", "S_1_Firehawke_Company", "SPMAT_Company", "AT_AA_Missile_Walker_Company", "Imperial_Heavy_Mobile_Artillery_Company",
				"Imperial_AT_AT_Walker_Company", "A9_Floating_Fortress_Company", "Lancet_Air_Artillery_Company",
				-- Structure
				"Praji_Estates", "Bankofthecore",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Rebel",
			StartYear = 11,
			IntroText = "TEXT_CONQUEST_PROTEUS_PRAJI",
			IntroHolo = "Stormtrooper_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Praji",		
		},
		--[[
		["RHAMALAI"] = {
			FriendlyName = "Rhamalai Command",
			Planets = {"SKYE"},
			LeaderTable = {["YRROS_TEAM"] = {"YRROS_SA5"}},
			LeaderEndingNames = {"Emperor Fel"},
			HeroList = {"Yrros_Team", "Vedder_Team"},
			UnlockList = {
				Space 

				Ground



			},
			FactionOverride = "Rebel",
			IntroText = "TEXT_CONQUEST_PROTEUS_RHAMALAI",
			IntroHolo = "Imperial_Army_Officer_Loop",
		},
		]]
		["RENDILI"] = {
			FriendlyName = "Imperial Rendili",
			Planets = {"RENDILI"},
			LeaderTable = {"COMEG_OSTRANDER"},
			LeaderEndingNames = {"A new Emperor"},
			HeroList = {"Comeg_Ostrander"},
			UnlockList = {
				-- Space 
				"Gozanti_Cruiser_Group", "Customs_Corvette", "Tartan_Patrol_Cruiser", "Carrack_Cruiser", "CC7700", "Pelta_Support",
				"Triumph_Star_Destroyer", "Invincible_Cruiser",
				"Assertor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Guard_Company", "Heavy_PDF_Company", "Imperial_Fleet_Commando_Company", "64_Y_Swift_Repulsorlift_Sled_Company", 
				"SP9_Group", "ULAV_Early_Company",
				"008_Speeder_Company", "Imperial_VAAT_Company", "AV_7_Company", "AT_AA_Flak_Walker_Company", 
				"Teklos_Company",
				-- Research
				"Dummy_Recruit_Urlan_Rendili", "Dummy_Random_Unit_Rendili_VSD", "Dummy_Random_Unit_Rendili_DHC", "Dummy_Random_Unit_Rendili_NSBC", "Dummy_Random_Unit_Rendili_GSD",
			},
			FactionOverride = "Empire",
			StartYear = 4,
			LastYear = 9,
			IntroText = "TEXT_CONQUEST_PROTEUS_RENDILI",
			IntroHolo = "Daala_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Rendili",		
		},
		["SCREED"] = {
			FriendlyName = "Screed's Empire",
			Planets = {"PHINDAR"},
			LeaderTable= {"SCREED_DEMOLISHER"},
			LeaderEndingNames = {"Emperor Screed"},
			HeroList = {"Screed_Demolisher"},
			UnlockList = {
				-- Space
				"YZ_775_Freighter_Group", "LAC", "Class_C_Frigate", "Lancer_Frigate_Prototype", "Bayonet_Cruiser", "Arquitens_Refit", "Galleon_Minelayer",
				"Gladiator_II", "Acclamator_I_Support", "Gladiator_Demolisher", "Vector_Star_Destroyer", "Victory_II_Carrier", "Victory_I_Fleet_Star_Destroyer", 
				"Triumph_Star_Destroyer", "Imperial_II_Star_Destroyer_Sentry",
				"Sorannan_Star_Destroyer", "Imperial_Leviathan",
				-- Ground
				"Imperial_Navy_Trooper_Company", "ISB_Infiltrator_Company", "Imperial_Dwarf_Spider_Droid_Company",
				"Imperial_AT_PT_Company", "AT_XT_Company", "Imperial_Bantha_II_Skiff_Company", "AA70_Company", "Skyhopper_Company",
				"008_Speeder_Company", "HAET_Company", "AV_7_Company", 
				"A9_Floating_Fortress_Company", "Imperial_A5_Juggernaut_Company",
				-- Structure
				"Slave_Market", "Slave_Barracks"
			},
			LastYear = 6,
			FactionOverride = "Zsinj_Empire",
			IntroText = "TEXT_CONQUEST_SCREED",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Screed",		
		},
		["SECOND_IMPERIUM"] = {
			FriendlyName = "Second Imperium",
			Planets = {"EBAQ", "DATHOMIR"},
			LeaderTable = {},
			LeaderEndingNames = {"The Unseen Emperor"},
			HeroList = {"Brakiss_Team"}, 
			UnlockList = {
				-- Space 
				"Delta_JV7_Group", "IPV1", "Trenchant", "Active_Frigate", "Victory_II_Frigate", "Eidolon", 
				"Pursuit_Light_Cruiser", "DHC_Carrier", "Proteus_Cargo_Ship", "Acclamator_I_Assault", "Victory_II_Carrier", "Vector_Star_Destroyer",
				"Imperial_I_Star_Destroyer_Patrol", "Interdictor_Star_Destroyer", "Imperial_II_Star_Destroyer_Sentry", "Secutor_Star_Destroyer",  
				"Sorannan_Star_Destroyer", "Shadow_Vengeance_Star_Dreadnought",
				-- Ground
				"Compforce_Assault_Company", "Dark_Jedi_Company", "Shadow_EVO_Trooper_Company", "Imperial_Army_74Z_Bike_Company", 
				"Imperial_ISP_Company", "Chariot_LAV_Company", "AT_DP_Company", "RTT_Company", 
				"AT_AA_Flak_Walker_Company", "Imperial_Heavy_Mobile_Artillery_Company", "2M_Repulsor_Tank_Company", "MAAT_Company",
				"A9_Floating_Fortress_Company", "Imperial_AT_AT_Walker_Company",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Rebel",
			FactionOverride3 = "Neutral",
			StartYear = 12,
			--LastYear = 23,
			IntroText = "TEXT_CONQUEST_PROTEUS_SHADOW_ACADEMY",
			IntroHolo = "Generic_Sith_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Second_Imperium",		
		},
		["STORM_COMMANDOS"] = {
			FriendlyName = "Storm Commandos",
			Planets = {"TALUS_TRALUS"},
			LeaderTable= {["STRANG_TEAM"] = {"VICTOR_STRANG"}, "STRANG_IEC"},
			LeaderEndingNames = {"Emperor Strang"},
			HeroList = {"Strang_Team", "Weir_Team", "Irlyn_Team"},
			UnlockList = {
				-- Space
		    	"X4_Gunship_Group", "Imperial_CR90", "Tartan_Patrol_Cruiser", "CR92A", "CC7700", "Active_Frigate", "Imperial_Escort_Carrier",
		    	"Proficient", "Proficient_Tender", "Vindicator_Carrier", "Gladiator_II", "Victory_II_Star_Destroyer", 
				"Imperial_I_Star_Destroyer_Command", "Imperial_I_Star_Destroyer_Assault", 
				"Altor_Replenishment_Ship", "Communications_Battlecruiser",
				-- Ground
				"Storm_Commando_Company", "Imperial_Scout_Trooper_Company", "Imperial_74Z_Bike_Company",
				"Imperial_AT_PT_Company", "AT_ST_Company", "Chariot_LAV_Company",
				"1HB_Tank_Company", "Imperial_APC_Company", "AT_AA_Flak_Walker_Company", "Deathhawk_Company", "Imperial_Dropship_Transport_Company", 
				"A9_Floating_Fortress_Company", "Teklos_Company",
				-- Research
				"Dummy_Research_Conqueror"
			},
			LastYear = 4,
			FactionOverride = "Corellia",
			IntroText = "TEXT_CONQUEST_STORM_COMMANDOS",
			IntroHolo = "Stormtrooper_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Storm_Commandos",		
		},
		["TATOOINE"] = {
			FriendlyName = "Imperial Tatooine",
			Planets = {"TATOOINE"},
			LeaderTable = {["ALEXANDER_JULSTAAN_TEAM"] = {"ALEXANDER_JULSTAAN"}},
			LeaderEndingNames = {"Emperor Julstaan"},
			HeroList = {"Alexander_Julstaan_Team","Terro_Team", "Kosh_Team"},
			UnlockList = {
				-- Space 
				"YE_4_Group", "Customs_Corvette", "CR90B_Gunboat", "Marauder_Picket_Cruiser", "Ubrikkian_Frigate", "Victory_I_Frigate", "Ton_Falk_Escort_Carrier", "CC7700",
				"Neutron_Star_Tender", "Liberator_Cruiser", "Ubrikkian_Cruiser_GCW", "Victory_I_Star_Destroyer", "Victory_I_Star_Destroyer_Patrol", "Victory_II_Carrier",
				"Imperial_I_Star_Destroyer_Patrol", "Imperial_I_Star_Destroyer_Carrier", "Imperial_I_Star_Destroyer_Upgunned",
				"Torpedo_Sphere", "Praetor_I_Battlecruiser", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Guard_Company", "Faux_Stormtrooper_Company", "Incinerator_Stormtrooper_Company", 
				"AT_ST_Company", "RTT_Company", "Imperial_Bantha_II_Skiff_Company",
				"Imperial_Modified_LAAT_Company", "Imperial_TNT_Company", "MAL_Rocket_Vehicle_Company", "Skyhopper_Company",
				"Luxury_Barge_Company", "Imperial_AT_AT_Walker_Company", "Heavy_Recovery_Vehicle_Company",
				-- Research
				
			},
			FactionOverride = "Rebel",
			StartYear = 4,
			LastYear = 4,
			IntroText = "TEXT_CONQUEST_PROTEUS_TATOOINE",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Tatooine",		
		},
		["THORN"] = {
			FriendlyName = "Thorn's Empire",
			Planets = {"GHORMAN"},
			LeaderTable = {["THORN_TEAM"] = {"THORN"}},
			LeaderEndingNames = {"Emperor Thorn"},
			HeroList = {"Thorn_Team"},
			UnlockList = {
				-- Space
		    	"Gozanti_Cruiser_Group", "Raider_I_Corvette", "Lancer_Frigate", "Arquitens_Refit", "Strike_Cruiser", "Ton_Falk_Escort_Carrier",
		    	"Immobilizer_418_Refit", "Gladiator_Demolisher", "Proteus_Cargo_Ship", "Vindicator_Carrier", "Victory_I_Fleet_Star_Destroyer", "Victory_II_Carrier",
				"Aggressor_Star_Destroyer", "Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer_Carrier", "Imperial_II_Star_Destroyer",
				"Impellor_Carrier", "Sorannan_Star_Destroyer", "Assertor_Star_Dreadnought", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "Incinerator_Stormtrooper_Company", "Royal_Guard_Stormtrooper_Company", "Darksider_Company", "Imperial_74Z_Bike_Company",
				"PX10_Company", "AT_ST_A_Company", "PX7_Company",
				"AT_AA_Walker_Company", "TIE_Crawler_Company", "Imperial_TNT_Company", "SPMAG_Walker_Company", "Talon_Cloud_Car_Company", "Imperial_Dropship_Transport_Company", 
				"Luxury_Barge_Company", "A9_Floating_Fortress_Company", "Imperial_AT_AT_Walker_Company", "Heavy_Recovery_Vehicle_Company",
				-- Research
				"Generic_Dummy_Research_Armored_Interceptor"
			},
			FactionOverride = "Rebel",
			IntroText = "TEXT_CONQUEST_PROTEUS_THORN",
			IntroHolo = "Generic_Sith_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Thorn",		
		},
		["THARKUS"] = {
			FriendlyName = "Tharkus's Empire",
			Planets = {"CHANDRILA"},
			LeaderTable = {"THARKUS_GREED"},
			LeaderEndingNames = {"Emperor Tharkus"},
			HeroList = {"Tharkus_Greed", "Vaskor_Blitz", "Ghek_Patroller", "Dakova_Prefect", "Pollux_Team", "Kastor_Team", "Kantos_Team", "Voss_Team"},
			UnlockList = {
				-- Space
				"YZ_775_Freighter_Group", "Customs_Corvette","CR92A", "Carrack_Cruiser","Nebulon_B_Tender","Surveyor_Frigate", "Patrol_Nebulon_B", "Quasar", "Strike_Cruiser", 
				"Pursuit_Light_Cruiser", "Modernized_DHC", "Immobilizer_418", "Imperial_II_Frigate", "Victory_II_Star_Destroyer",
				"Imperial_I_Star_Destroyer", "Imperial_II_Star_Destroyer", "Interdictor_Star_Destroyer",
				"Allegiance_Battlecruiser", "Bellator_Star_Dreadnought",
				-- Ground
				"Imperial_Navy_Trooper_Company", "Army_Special_Missions_Company", "64_Y_Swift_Repulsorlift_Sled_Company",
				"Imperial_ULAV_Company", "RTT_Company", "Imperial_ISP_Company", 
				"Swift_Assault_5_Company", "Imperial_Missile_Artillery_Company", "Imperial_UT_AA_Company", "Imperial_LAAT_Company",
				"Imperial_A5_Juggernaut_Company", "PX4_Company",
				-- Research
				"Tharkus_Research_MissileTie",
			},
			LastYear = 4,
			FactionOverride = "Empire",
			IntroText = "TEXT_CONQUEST_PROTEUS_THARKUS",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Tharkus",		
		},
		["TRAX"] = {
			FriendlyName = "Trax Sector",
			Planets = {"RUUSAN"},
			LeaderTable = {"HEGGEL_TABAL"},
			LeaderEndingNames = {"Emperor Heggel"},
			HeroList = {"Heggel_Tabal", "Resner_Folly"},
			UnlockList = {
				-- Space 
				
				-- Ground
				
				-- Research
				
			},
			FactionOverride = "Neutral",
			StartYear = 4,
			LastYear = 10,
			IntroText = "TEXT_CONQUEST_PROTEUS_TRAX",
			IntroHolo = "Imperial_Naval_Officer_Loop",
			CustomFieldBasePad = "Field_Base_Pad_Trax",		
		},
		["VEERS"] = {
			FriendlyName = "Blizzard Force",
			Planets = {"FOLESS"},
			LeaderTable = {["VEERS_CHARIOT_TEAM"] = {"VEERS_CHARIOT"}, ["VEERS_AT_AT_TEAM"] = {"VEERS_AT_AT_WALKER"},},
			LeaderEndingNames = {"Emperor Veers"},
			HeroList = {"Veers_AT_AT_Team","Nyrox_Team","Grath_Stormtrooper_Team"},
			UnlockList = {
				-- Space 
				"Gamma_ATR_6_Group", "Crusader_Gunship", "CC7700", "Strike_Cruiser_Light", "Carrack_Cruiser", "Star_Galleon",
				"Rep_DHC", "Gladiator_II","Broadside_Cruiser", "Vindicator_Cruiser", "Victory_I_Fleet_Star_Destroyer", "Proficient_Tender",
				"Imperial_I_Star_Destroyer", "Imperial_I_Star_Destroyer_Command", "Interdictor_Star_Destroyer",
				"Sorannan_Star_Destroyer", "Assault_Sphere", "Executor_Star_Dreadnought",
				-- Ground
				"Army_Special_Missions_Company", "Imperial_Army_Commando_Company", "Imperial_Army_74Z_Bike_Company",
				"AT_ST_A_Company", "Imperial_AT_PT_Company", "AT_DP_Company", 
				"Imperial_AT_AP_Walker_Company", "AT_AA_Walker_Company", "SPMAG_Walker_Company", "Imperial_Modified_LAAT_Company",
				"Imperial_AT_TE_Walker_Support_Company", "Imperial_AT_AT_Walker_Company",
				-- Research
				"Dummy_Veers_Shielded_Walkers_Research",
			},
			FactionOverride = "Corellia",
			StartYear = 7,
			LastYear = 9,
			IntroText = "TEXT_CONQUEST_PROTEUS_VEERS",
			IntroHolo = "Veers_Loop",
			CustomRewardTable = true,
			CustomFieldBasePad = "Field_Base_Pad_Veers", 
		},
		["X1"] = {
			FriendlyName = "X1's Empire",
			Planets = {{"MUSTAFAR", "VJUN"}, [9] = {"MUSTAFAR", "VJUN", "DATHOMIR"}},
			LeaderTable = {["X1_TEAM"] = {"X1"}},
			LeaderEndingNames = {"High Emperor X1"},
			HeroList = {"X1_Team", "Meng_La_Team", "Hal_Razor_Team", "GK121_Team"},
			RemoveList = {"X1_Executor"},
			UnlockList = {
				-- Space
				"Gamma_ATR_6_Group", "IPV1", "Lancer_Frigate", "Adz_Patrol_Destroyer", "Carrack_Cruiser", "Ton_Falk_Escort_Carrier", "Star_Galleon", "Victory_I_Frigate", 
				"Imperial_DHC", "Vindicator_Cruiser", "Acclamator_II", "Immobilizer_418", "Victory_I_Star_Destroyer", "Victory_II_Star_Destroyer", "Providence_Carrier_Destroyer", 
				"Interdictor_Star_Destroyer", "Imperial_I_Star_Destroyer_Carrier", "Imperial_II_Star_Destroyer",
				"Allegiance_Battlecruiser", "Executor_Star_Dreadnought",
				-- Ground
				"Imperial_Army_Trooper_Company", "B2_Droid_Company", "Imperial_Army_74Z_Bike_Company",
				"Imperial_AT_PT_Company", "Chariot_LAV_Company", "AT_ST_Company",
				"AT_AA_Walker_Company", "Imperial_TX130T_Company", "SPMAG_Walker_Company", "Deathhawk_Company", "Imperial_Dropship_Transport_Company",
				"Imperial_A5_Juggernaut_Company", "Imperial_AT_AT_Walker_Company", "Imperial_AT_TE_Walker_Company",
			},
			FactionOverride = "Empire",
			FactionOverride2 = "Zsinj_Empire",
			FactionOverride3 = "Rebel",
			--StartYear = 11, (implement later once the map situation is clear)
			IntroText = "TEXT_CONQUEST_PROTEUS_X1_FACTION",
			IntroHolo = "",
			CustomFieldBasePad = "Field_Base_Pad_X1", 
		},
	
		-- Secret Dev Faction
		--[[
		["SECRET"] = {
			FriendlyName = "The Coruscant Proteus you were asking for",
			Planets = {"CORUSCANT"},
		 	LeaderTable = {"TAXEVADER_SYNTAX_ERROR"},
		 	LeaderEndingNames = {"The Ever Brilliant TaxEvader"},
		 	HeroList = {"TaxEvader_SynTax_Error", "Destruction1214","Rook_Frostfire", "Supernova_Vibes", "Eleian_BlackHoleSun", "Michael_Team", "coyotetgt_Team"},
		 	UnlockList = {
		 		Space
				"Customs_Corvette", "Consular_Refit", "Carrack_Cruiser_Zeta", "Class_C_Frigate", "Corona_Tender", "Quasar", "Strike_Cruiser",
				"DHC_Interdictor", "Modernized_DHC", "Acclamator_I_Support", "Hornet_Assault_Carrier", "Victory_I_Star_Destroyer_Patrol", "Vector_Star_Destroyer", "Venator_8X",
				"Triumph_Star_Destroyer", "Shadow_Imperial_I_Star_Destroyer_Carrier", "Nebula_Star_Destroyer", "Vontor_Destroyer",
				"Modernized_Procurator", "Mediator", "Sovereign_Star_Dreadnought",
		 		Ground
				"Security_Trooper_Company", "Clonetrooper_Phase_Two_Company", "Nova_Stormtrooper_Company", "Reborn_Dark_Jedi_Company",
				"PX7_Company", "AT_KT_Company", "Chariot_LAV_Company","INT4_Company",
				"Imperial_TNT_Company", "MAL_Rocket_Vehicle_Company", "Swift_Assault_5_Company", "AT_AA_Missile_Walker_Company", "Shadow_Imperial_TX130T_Company", "Nemesis_Gunship_Company",
				"Shielded_Imperial_AT_AT_Walker_Company", "Sith_Slayer_Company", "Heavy_Recovery_Vehicle_Company", "XR85_Company",
			},
		 	FactionOverride = "Empire",
		 	FactionOverride2 = "Rebel",
		 	IntroText = "",
		 	IntroHolo = "",
			CustomFieldBasePad = "Field_Base_Pad_Secret", 
		},
		]]
}
