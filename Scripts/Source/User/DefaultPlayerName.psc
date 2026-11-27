ScriptName DefaultPlayerName extends Quest

ActorBase Property Player auto const mandatory
Quest Property MQ101 auto const mandatory

Event OnQuestInit()
	; Stop if not a new game.
	if (MQ101.IsCompleted() || MQ101.GetStage() >= 20)
		Stop()
		return
	endif

	; Stop when MQ101 shuts down.
	RegisterForRemoteEvent(MQ101, "OnQuestShutdown")

	; Set player name when LooksMenu closes.
	RegisterForMenuOpenCloseEvent("LooksMenu")
EndEvent

Event Quest.OnQuestShutdown(Quest akSender)
	Stop()
EndEvent

Event OnMenuOpenCloseEvent(string asMenuName, bool abOpening)
	if (!abOpening)
		SetPlayerName()
		Stop()
	endif
EndEvent

Function SetPlayerName()
	string name

	int sex = Player.GetSex()
	if (sex == 0)
		name = TryGetModSetting("sDefaultMaleName:DefaultPlayerName", "Nate")
	elseif (sex == 1)
		name = TryGetModSetting("sDefaultFemaleName:DefaultPlayerName", "Nora")
	else
		Debug.TraceAndBox("Unexpected player sex: " + sex)
		return
	endif

	Player.SetName(name)
EndFunction

string Function TryGetModSetting(string asSetting, string asDefault)
	Var[] args = new Var[2]
	args[0] = "DefaultPlayerName"
	args[1] = asSetting
	Var setting = Utility.CallGlobalFunction("MCM", "GetModSettingString", args)
	if (setting is string)
		return setting as string
	endif
	return asDefault
EndFunction
