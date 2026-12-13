include("entities/npc_vj_cofr_crawler/init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")
/*-----------------------------------------------
    *** Copyright (c) 2012-2026 by DrVrej, All rights reserved. ***
    No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
    without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/vj_cofr/cofce/crawler2.mdl"

ENT.SoundTbl_FootStep = {
    "vj_cofr/cofce/slower/k_crawl1.wav",
    "vj_cofr/cofce/slower/k_crawl2.wav",
    "vj_cofr/cofce/slower/k_crawl3.wav",
    "vj_cofr/cofce/slower/k_crawl4.wav",
    "vj_cofr/cofce/slower/k_crawl5.wav",
    "vj_cofr/cofce/slower/k_crawl6.wav",
    "vj_cofr/cofce/slower/k_crawl7.wav"
}
local attHammerHit = {
    "vj_cofr/cofce/slower/hammer_strike1.wav",
    "vj_cofr/cofce/slower/hammer_strike2.wav",
    "vj_cofr/cofce/slower/hammer_strike3.wav"
}
local attHammerHitWall = {
    "vj_cofr/cofce/slower/hammer_strike_wall1.wav",
    "vj_cofr/cofce/slower/hammer_strike_wall2.wav",
    "vj_cofr/cofce/slower/hammer_strike_wall3.wav"
}
local attHammerMiss = {
    "vj_cofr/cofce/slower/hammer_miss1.wav",
    "vj_cofr/cofce/slower/hammer_miss2.wav"
}
local math_random = math.random
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Slower_Init()
    local slowerBody = math_random(1,6)
    if slowerBody == 1 then
        self.Slower_Skin = 0
        self:SetBodygroup(0,0)
    elseif slowerBody == 2 then
        self.Slower_Skin = 1
        self:SetBodygroup(0,1)
    elseif slowerBody == 3 then
        self.Slower_Skin = 2
        self:SetBodygroup(0,2)
    elseif slowerBody == 4 then
        self.Slower_Skin = 4
        self:SetBodygroup(0,3)
    elseif slowerBody == 5 then
        self.Slower_Skin = 5
        self:SetBodygroup(0,4)
    elseif slowerBody == 6 then
        self.Slower_Skin = 6
        self:SetBodygroup(0,5)
    end
    self.SoundTbl_Alert = {
        "vj_cofr/cofce/slower/slower_alert10.wav",
        "vj_cofr/cofce/slower/slower_alert20.wav",
        "vj_cofr/cofce/slower/slower_alert30.wav"
    }
    self.SoundTbl_BeforeMeleeAttack = {
        "vj_cofr/cofce/slower/slower_attack1.wav",
        "vj_cofr/cofce/slower/slower_attack2.wav"
    }
    self.SoundTbl_Pain = {
        "vj_cofr/cofce/slower/slower_pain1.wav",
        "vj_cofr/cofce/slower/slower_pain2.wav"
    }
    self.SoundTbl_Death = {
        "vj_cofr/cofce/slower/slower_pain1.wav",
        "vj_cofr/cofce/slower/slower_pain2.wav"
    }
    self:SetCollisionBounds(Vector(13, 13, 35), Vector(-13, -13, 0))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAlert(ent)
    if math_random(1,3) == 1 then
        self:PlaySoundSystem("Alert", "vj_cofr/cofce/slower/scream1.wav")
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnMeleeAttack(status, enemy)
    if status == "Init" then
        local myBG = self:GetBodygroup(0)
        if myBG == 0 then
            self.MeleeAttackDamageType = DMG_SLASH
            self.SoundTbl_MeleeAttackExtra =
                "vj_cofr/aom/weapons/axe/Axe_hitbody.wav"

            self.SoundTbl_MeleeAttackMiss =
                "vj_cofr/aom/weapons/axe/Axe_swing.wav"

        elseif myBG == 1 or myBG == 2 or myBG == 3 or myBG == 4 or myBG == 5 then
            self.MeleeAttackDamageType = DMG_CLUB
            self.SoundTbl_MeleeAttackExtra = attHammerHit
            self.SoundTbl_MeleeAttackMiss = attHammerMiss
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnMeleeAttackExecute(status, ent, isProp)
    if status == "PreDamage" then
        local myBG = self:GetBodygroup(0)
        if myBG == 0 then
            if self.MeleeAttack_IsPropAttack && (ent.VJ_ID_Prop or VJ.IsProp(ent)) then
                self.SoundTbl_MeleeAttackExtra = "vj_cofr/aom/weapons/axe/Axe_hit.wav"
            else
                self.SoundTbl_MeleeAttackExtra = "vj_cofr/aom/weapons/axe/Axe_hitbody.wav"
            end
        elseif myBG == 1 or myBG == 2 or myBG == 3 or myBG == 4 or myBG == 5 then
            if self.MeleeAttack_IsPropAttack && (ent.VJ_ID_Prop or VJ.IsProp(ent)) then
                self.SoundTbl_MeleeAttackExtra = attHammerHitWall
            else
                self.SoundTbl_MeleeAttackExtra = attHammerHit
            end
        end
    end
end