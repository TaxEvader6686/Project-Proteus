return {
	Ship_Crew_Requirement = 600,
	Fighters = {
		["INTERCEPTOR"] = {
			DEFAULT = {Initial = 1, Reserve = 2},
		},
		["HEAVY_FIGHTER"] = {
			DEFAULT = {Initial = 1, Reserve = 3},
		},
		["HEAVY_BOMBER"] = {
			DEFAULT = {Initial = 1, Reserve = 3}
		},
	},
	Native = "EMPIRE",
	Scripts = {"multilayer", "fighter-spawn"}
}