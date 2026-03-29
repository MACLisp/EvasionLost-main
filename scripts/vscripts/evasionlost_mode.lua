if EvasionLostMode == nil then
	EvasionLostMode = class({})
end


function EvasionLostMode:InitGameMode()
	
    GameRules:SetCustomGameTeamMaxPlayers( DOTA_TEAM_GOODGUYS, 3 )
	GameRules:SetCustomGameTeamMaxPlayers( DOTA_TEAM_BADGUYS, 3)
	GameRules:SetStartingGold(1000)
	GameRules:SetPreGameTime(10)
	GameRules:SetStrategyTime(0.0)
	GameRules:SetShowCaseTime(0.0)
	
	

	GameRules:GetGameModeEntity():SetThink( "OnThink", self, "GlobalThink", 2 )
end

-- Evaluate the state of the game
function EvasionLostMode:OnThink()
	if GameRules:State_Get() == DOTA_GAMERULES_STATE_GAME_IN_PROGRESS then
		--print( "Template addon script is running." )
	elseif GameRules:State_Get() >= DOTA_GAMERULES_STATE_POST_GAME then
		return nil
	end
	return 1
end