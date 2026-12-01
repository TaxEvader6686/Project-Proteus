return {
	Ship_Crew_Requirement = 75,
	Fighters = {
		["INTERCEPTOR"] = {
			DEFAULT = {Initial = 1, Reserve = 2}
		},
		["LIGHT_FIGHTERBOMBER"] = {
		    DEFAULT = {Initial = 1, Reserve = 2}
		},
		["BOMBER"] = {
		    DEFAULT = {Initial = 1, Reserve = 2}
		},
		["BOMBER2_HALF"] = {
			DEFAULT = {Initial = 1, Reserve = 4}
		}
	},
	Native = "IMPERIAL",
	Scripts = {"multilayer", "fighter-spawn", "single-unit-retreat"}
}