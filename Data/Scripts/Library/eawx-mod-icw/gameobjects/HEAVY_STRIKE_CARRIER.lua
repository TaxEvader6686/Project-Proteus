return {
    Ship_Crew_Requirement = 110,
    Fighters = {
        ["LIGHT_FIGHTERBOMBER"] = {
            DEFAULT = {Initial = 1, Reserve = 2}
        },
        ["INTERCEPTOR"] = {
            DEFAULT = {Initial = 1, Reserve = 2}
        },
		["BOMBER"] = {
			DEFAULT = {Initial = 1, Reserve = 2}
		},
        ["BOMBER2_HALF"] = {
            DEFAULT = {Initial = 1, Reserve = 1}
        }
    },
	Native = "IMPERIAL",
    Scripts = {"multilayer", "single-unit-retreat", "fighter-spawn"}
}
