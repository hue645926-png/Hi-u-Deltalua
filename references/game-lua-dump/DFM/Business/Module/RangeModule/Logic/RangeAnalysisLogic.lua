-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic
-- Debug sources: @RangeAnalysisLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeAnalysisLogic = {}

-- Original source @RangeAnalysisLogic.lua, lines 28-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:ResetData]
RangeAnalysisLogic.ResetData = function()
  self.fireNum = 0
  self.hitNum = 0
  self.headShotNum = 0
  self.hpDamage = 0
  self.armorDamage = 0
  self.firstShotTS = 0
  self.lastTTK = 0
  self.currentHitTargetIndex = 0
  self.delayHandle = nil
  self.delayProcessHitInfos = {}
  RangeAnalysisLogic.NotifyUpdateView()
end

-- Original source @RangeAnalysisLogic.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:ProcessRangeTargetHit].<upvalue:fIsMeleeOrEmpty>
RangeAnalysisLogic.ProcessRangeTargetHit = function(weapon)
  return weapon and (weapon:IsMeleeWeapon() or weapon:IsEmptyHand())
end

-- Original source @RangeAnalysisLogic.lua, lines 48-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:OnWeaponPostFire]
RangeAnalysisLogic.OnWeaponPostFire = function(weapon, fireId, ammoCost)
  if fIsMeleeOrEmpty(weapon) then
    return
  end
  self.fireNum = self.fireNum + ammoCost
  if self.PROCESS_RANGE_TARGET_HIT_DELAY > 0 then
    if self.delayHandle then
      Timer.CancelDelay(self.delayHandle)
      self.delayHandle = nil
    end
    self.delayHandle = Timer.DelayCall(self.PROCESS_RANGE_TARGET_HIT_DELAY, RangeAnalysisLogic.DelayProcessAnalysisDataUpdate, nil)
  else
    RangeAnalysisLogic.NotifyUpdateView()
  end
end

-- Original source @RangeAnalysisLogic.lua, lines 67-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:OnRangeTargetHit]
RangeAnalysisLogic.OnRangeTargetHit = function(rt, hitInfo)
  if self.PROCESS_RANGE_TARGET_HIT_DELAY > 0 then
    if self.delayHandle then
      Timer.CancelDelay(self.delayHandle)
      self.delayHandle = nil
    end
    local copyHitInfo = ULuautils.CopyStruct(hitInfo)
    table.insert(self.delayProcessHitInfos, {target = rt, hitInfo = copyHitInfo})
    self.delayHandle = Timer.DelayCall(self.PROCESS_RANGE_TARGET_HIT_DELAY, RangeAnalysisLogic.DelayProcessAnalysisDataUpdate, nil)
  else
    RangeAnalysisLogic.ProcessRangeTargetHit(rt, hitInfo, true)
  end
end

-- Original source @RangeAnalysisLogic.lua, lines 90-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:DelayProcessAnalysisDataUpdate]
RangeAnalysisLogic.DelayProcessAnalysisDataUpdate = function()
  for _, entry in ipairs(self.delayProcessHitInfos) do
    RangeAnalysisLogic.ProcessRangeTargetHit(entry.target, entry.hitInfo, false)
  end
  self.delayProcessHitInfos = {}
  RangeAnalysisLogic.NotifyUpdateView()
end

-- Original source @RangeAnalysisLogic.lua, lines 99-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:ProcessRangeTargetHit]
RangeAnalysisLogic.ProcessRangeTargetHit__L99_133 = function(rt, hitInfo, bRefreshView)
  if RangeAnalysisLogic.delayHandle then
    Timer.CancelDelay(RangeAnalysisLogic.delayHandle)
    RangeAnalysisLogic.delayHandle = nil
  end
  local weapon = hitInfo.EffectWeapon
  if fIsMeleeOrEmpty(weapon) then
  else
    self.hitNum = self.hitNum + 1
  end
  self.hpDamage = self.hpDamage + hitInfo.HPDamage
  self.armorDamage = self.armorDamage + hitInfo.ArmorDamage
  local hitBoneName = hitInfo.HitResult.BoneName
  if not fIsMeleeOrEmpty(weapon) and RangeAnalysisLogic.HEAD_BONE_NAMES[hitBoneName] then
    self.headShotNum = self.headShotNum + 1
  end
  local index = rt.Index
  if index ~= self.currentHitTargetIndex or self.firstShotTS == 0 then
    self.currentHitTargetIndex = index
    self.firstShotTS = hitInfo.HitTimeStamp
  end
  if hitInfo.bLivingChange then
    self.lastTTK = hitInfo.HitTimeStamp - self.firstShotTS
    self.firstShotTS = 0
  end
  if bRefreshView then
    RangeAnalysisLogic.NotifyUpdateView()
  end
end

-- Original source @RangeAnalysisLogic.lua, lines 135-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:GetHitRate]
RangeAnalysisLogic.GetHitRate = function()
  if self.fireNum > 0 then
    return self.hitNum / self.fireNum
  else
    return 0
  end
end

-- Original source @RangeAnalysisLogic.lua, lines 143-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:GetHeadShotRate]
RangeAnalysisLogic.GetHeadShotRate = function()
  if self.fireNum > 0 then
    return self.headShotNum / self.fireNum
  else
    return 0
  end
end

-- Original source @RangeAnalysisLogic.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:GetTotalHPDamage]
RangeAnalysisLogic.GetTotalHPDamage = function()
  return self.hpDamage
end

-- Original source @RangeAnalysisLogic.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:GetTotalArmorDamage]
RangeAnalysisLogic.GetTotalArmorDamage = function()
  return self.armorDamage
end

-- Original source @RangeAnalysisLogic.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:GetLastTTK]
RangeAnalysisLogic.GetLastTTK = function()
  return self.lastTTK
end

-- Original source @RangeAnalysisLogic.lua, lines 163-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeAnalysisLogic][string:NotifyUpdateView]
RangeAnalysisLogic.NotifyUpdateView = function()
  if IsInEditor() and RangeAnalysisLogic.PRINT_DEBUG_SCREEN then
    local hitRate = RangeAnalysisLogic.GetHitRate()
    local headShotRate = RangeAnalysisLogic.GetHeadShotRate()
    local totalHpDamage = RangeAnalysisLogic.GetTotalHPDamage()
    local totalArmorDamage = RangeAnalysisLogic.GetTotalArmorDamage()
    local lastTTK = RangeAnalysisLogic.GetLastTTK()
    local debugStr = string.format("RangeTarget(%d) hit, analysis info = (%f|%f|%f|%f|%f).", self.currentHitTargetIndex, hitRate, headShotRate, totalHpDamage, totalArmorDamage, lastTTK)
    UKismetSystemLibrary.PrintString(GetWorld(), debugStr, true, true, ColorUtil.GetLinearColorByHex(ColorUtil.TxtRedHex01), 10)
  end
  RangeConfig.evtUpdateRangeAnalysisView:Invoke()
end

return RangeAnalysisLogic
