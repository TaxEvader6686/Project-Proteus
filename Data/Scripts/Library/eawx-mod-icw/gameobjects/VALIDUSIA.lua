return {
	Fighters = {
		["TIE_AGGRESSOR_SQUADRON_DOUBLE"] = {
			ZSINJ_EMPIRE = {Initial = 1, Reserve = 5}
		},
		["TIE_INTERCEPTOR_SQUADRON_DOUBLE"] = {
			EMPIRE = {Initial = 1, Reserve = 5},
			ERIADU_AUTHORITY = {Initial = 1, Reserve = 5, ResearchType = "~EATIEShields"},
			GREATER_MALDROOD = {Initial = 1, Reserve = 5},
			INDEPENDENT_FORCES = {Initial = 1, Reserve = 5},
			-- IMPERIAL_PROTEUS = {Initial = 1, Reserve = 5},
			WARLORDS = {Initial = 1, Reserve = 5}
		},
		["INTERCEPTOR_DOUBLE"] = {
			IMPERIAL_PROTEUS = {Initial = 1, Reserve = 5},
			SELLASAS = {Initial = 1, Reserve = 5, TechLevel = GreaterOrEqualTo(99)},
			TIERFON = {Initial = 1, Reserve = 1, TechLevel = GreaterOrEqualTo(99)},
			BALMORRA = {Initial = 1, Reserve = 1, TechLevel = GreaterOrEqualTo(99)},
		},
		["LIGHT_FIGHTERBOMBER_DOUBLE"] = {
			SELLASAS = {Initial = 1, Reserve = 5},
			TIERFON = {Initial = 1, Reserve = 5},
			BALMORRA = {Initial = 1, Reserve = 5},
		},
		["SHIELDED_TIE_INTERCEPTOR_SQUADRON_DOUBLE"] = {
			ERIADU_AUTHORITY = {Initial = 1, Reserve = 5, ResearchType = "EATIEShields"}
		},
		["TIE_X2_SQUADRON_DOUBLE"] = {
			PENTASTAR = {Initial = 1, Reserve = 5}
		},
		["ADVANCED_SKIPRAY_SQUADRON"] = {
			PENTASTAR = {Initial = 1, Reserve = 5}
		},
		["EARLY_SKIPRAY_SQUADRON"] = {
			ERIADU_AUTHORITY = {Initial = 1, Reserve = 5}
		},
		["TIE_DEFENDER_SQUADRON"] = {
			EMPIRE	= {Initial = 1, Reserve = 5},
			INDEPENDENT_FORCES = {Initial = 1, Reserve = 5},
			-- IMPERIAL_PROTEUS	= {Initial = 1, Reserve = 5},
			WARLORDS = {Initial = 1, Reserve = 5}
		},
		["ELITE_FIGHTERBOMBER"] = {
			IMPERIAL_PROTEUS = {Initial = 1, Reserve = 5}
		},
		["TIE_OPPRESSOR_SQUADRON"] = {
			GREATER_MALDROOD = {Initial = 1, Reserve = 5}
		},
		["TIE_RAPTOR_SQUADRON"] = {
			ZSINJ_EMPIRE = {Initial = 1, Reserve = 5}
		},
		["STARWING_SQUADRON_DOUBLE"] = {
			ZSINJ_EMPIRE = {Initial = 1, Reserve = 5}
		},
		["TIE_BOMBER_SQUADRON_DOUBLE"] = {
			EMPIRE = {Initial = 1, Reserve = 5, TechLevel = IsOneOf({1, 2, 4, 5, 6, 7, 8, 9, 10, 11})},
			ERIADU_AUTHORITY = {Initial = 1, Reserve = 5},
			GREATER_MALDROOD = {Initial = 1, Reserve = 5},
			PENTASTAR = {Initial = 1, Reserve = 5},
			INDEPENDENT_FORCES = {Initial = 1, Reserve = 5},
			-- IMPERIAL_PROTEUS = {Initial = 1, Reserve = 5},
			WARLORDS = {Initial = 1, Reserve = 5},
			BALMORRA = {Initial = 1, Reserve = 5},
		},
		["BOMBER_DOUBLE"] = {
			IMPERIAL_PROTEUS = {Initial = 1, Reserve = 5},
			NIVERS = {Initial = 1, Reserve = 5, TechLevel = GreaterOrEqualTo(99)},
			SELLASAS = {Initial = 1, Reserve = 5, TechLevel = GreaterOrEqualTo(99)},
			RENDILI = {Initial = 1, Reserve = 5, TechLevel = GreaterOrEqualTo(99)},
			TIERFON = {Initial = 1, Reserve = 5, TechLevel = GreaterOrEqualTo(99)},
		--	DASTA = {Initial = 1, Reserve = 5, TechLevel = GreaterOrEqualTo(99)},
			BALMORRA = {Initial = 1, Reserve = 5, TechLevel = GreaterOrEqualTo(99)},
		},
		["HEAVY_BOMBER_DOUBLE"] = {
			NIVERS = {Initial = 1, Reserve = 5},
			RENDILI = {Initial = 1, Reserve = 5},
		--	DASTA = {Initial = 1, Reserve = 5},--Need to give random bomber pool in this slot
		},
		["BOMBER2_DOUBLE"] = {
			SELLASAS = {Initial = 1, Reserve = 5},
			TIERFON = {Initial = 1, Reserve = 5},
		},
		["SCIMITAR_SQUADRON_DOUBLE"] = {
			EMPIRE = {Initial = 1, Reserve = 5, TechLevel = EqualTo(3)}
		},
		["SKIRMISH_CUSTOMS_CORVETTE"] = {
			GREATER_MALDROOD = {Initial = 3, Reserve = 3}
		},
		["SKIRMISH_IPV1"] = {
			EMPIRE = {Initial = 3, Reserve = 3, TechLevel = LessThan(6)},
			ERIADU_AUTHORITY = {Initial = 3, Reserve = 3},
			INDEPENDENT_FORCES = {Initial = 3, Reserve = 3},
			-- IMPERIAL_PROTEUS = {Initial = 3, Reserve = 3},
			WARLORDS = {Initial = 3, Reserve = 3}
		},
		["CORVETTE"] = {
			IMPERIAL_PROTEUS = {Initial = 3, Reserve = 3}
		},
		["SKIRMISH_CRUSADER"] = {
			EMPIRE = {Initial = 3, Reserve = 3, TechLevel = GreaterOrEqualTo(6)}
		},
		["SKIRMISH_RAIDER_I_CORVETTE"] = {
			PENTASTAR = {Initial = 3, Reserve = 3}
		},
		["SKIRMISH_IMPERIAL_CR90"] = {
			ZSINJ_EMPIRE = {Initial = 3, Reserve = 3}
		}
	},
	FighterFlags = {"GARRISON"},
	Scripts = {"fighter-spawn"}
}