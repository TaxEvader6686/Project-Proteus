require("eawx-util/MissionUtil")

function Definitions()

	DebugMessage("%s -- In Definitions", tostring(Script))

	Define_State("State_Init", State_Init)

end

function State_Init(message)
	if message == OnEnter then

		if Get_Game_Mode() == "Galactic" then
			ScriptExit()
		end
        local value_now = GlobalValue.Get("LANDING_ANIM")
        if value_now then 
            GlobalValue.Set("LANDING_ANIM", false)
        else
            GlobalValue.Set("LANDING_ANIM", true)
        end
	end
end