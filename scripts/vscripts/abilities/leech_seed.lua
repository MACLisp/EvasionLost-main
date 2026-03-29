LinkLuaModifier ("modifier_leech_seed", "abilities/leech_seed", LUA_MODIFIER_MOTION_NONE )

leech_seed = {}

function leech_seed:OnSpellStart()
	local caster = self:GetCaster()
	local heal = self:GetSpecialValueFor("heal")
	local radius = self:GetSpecialValueFor("radius")
	local allies = FindUnitsInRadius(caster:GetTeamNumber(), caster:GetAbsOrigin(), nil, radius, DOTA_UNIT_TARGET_TEAM_FRIENDLY , DOTA_UNIT_TARGET_HERO , DOTA_UNIT_TARGET_FLAG_NOT_ILLUSIONS, FIND_ANY_ORDER, false)
	for _, ally in ipairs(allies) do 
	ally:Heal(heal,self)
	SendOverheadEventMessage(nil, OVERHEAD_ALERT_HEAL, ally, heal, nil)
	ally:AddNewModifier(ally,self,"modifier_leech_seed",{duration = self:GetSpecialValueFor("duration")})
end
end

modifier_leech_seed = {}

function modifier_leech_seed:IsHidden()
	return false
end

function modifier_leech_seed:GetEffectName()
	return "particles/units/heroes/hero_witchdoctor/witchdoctor_voodoo_restoration_aura.vpcf"
end

function modifier_leech_seed:DeclareFunctions()
	return {MODIFIER_PROPERTY_HEALTH_REGEN_CONSTANT}
end

function modifier_leech_seed:GetModifierConstantHealthRegen()
	return self:GetAbility():GetSpecialValueFor("hp_regen")
end