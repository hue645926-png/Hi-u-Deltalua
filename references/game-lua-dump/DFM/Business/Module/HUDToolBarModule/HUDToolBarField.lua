-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.HUDToolBarField
-- Debug sources: @HUDToolBarField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HUDToolBarField = {}

-- Original source @HUDToolBarField.lua, lines 14-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:Ctor]
HUDToolBarField.Ctor = function(self)
  self:ResetField()
  self.cachedRouletteMainView = nil
end

-- Original source @HUDToolBarField.lua, lines 19-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:ResetField]
HUDToolBarField.ResetField = function(self)
  self._curSelectMedkitItemWrap = nil
  self.MedItems = {}
  self._cacheMedItemsInOrder = {}
  self._bCacheDirty = true
  self.rouletteMedList = nil
  self.rouletteMedListHandle = nil
  self._operateRouletteTimestamp = -1
  self._flagDisableCommendInGuide = false
  self.bIsLiveSpectating = false
  self._cacheAllMedItems = {}
  self._boundCharacter = nil
  self._onHealthChangeHandle = nil
  self._onArmorChangeHandle = nil
  self._onHelmetArmorChangeHandle = nil
  local defaultRouletteInnerRadius = DFMGlobalConst.GetGlobalConstNumber("RouletteInnerRadius", 10)
  local defaultRouletteOuterRadius = DFMGlobalConst.GetGlobalConstNumber("RouletteOuterRadius", 20)
  local defaultRouletteLongPressDuration = DFMGlobalConst.GetGlobalConstNumber("RouletteLongPressTriggerDuration", 0.2)
  self._bShowRouletteDebugInfo = false
  self._rouletteInnerRadius = Facade.ConfigManager:GetNumber("RouletteInnerRadius", defaultRouletteInnerRadius)
  self._rouletteOuterRadius = Facade.ConfigManager:GetNumber("RouletteOuterRadius", defaultRouletteOuterRadius)
  self._rouletteLongPressDuration = Facade.ConfigManager:GetNumber("RouletteLongPressDuration", defaultRouletteLongPressDuration)
  local defaultBlockHealthRecommendTimeStep = 10
  self._blockHealthRecommendTimeStep = Facade.ConfigManager:GetNumber("BlockHealthRecommendTimeStep", defaultBlockHealthRecommendTimeStep)
  loginfo("HUDToolBarField.ResetField ")
end

-- Original source @HUDToolBarField.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetCurSelectMedkitItemWrap]
HUDToolBarField.GetCurSelectMedkitItemWrap = function(self)
  return self._curSelectMedkitItemWrap
end

-- Original source @HUDToolBarField.lua, lines 78-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetCurSelectMedkitItemWrap]
HUDToolBarField.SetCurSelectMedkitItemWrap = function(self, curSelectMedkitItemWrap)
  self._curSelectMedkitItemWrap = curSelectMedkitItemWrap
  if curSelectMedkitItemWrap then
    loginfo("HUDToolBarLogic.SetCurSelectMedkitItemWrap ", curSelectMedkitItemWrap.id)
  else
    loginfo("HUDToolBarLogic.SetCurSelectMedkitItemWrap nil")
  end
  HUDToolBarConfig.Events.evtOnSelectMedItemWrapChanged:Invoke(curSelectMedkitItemWrap)
end

-- Original source @HUDToolBarField.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:OnCharacterStatChanged]
HUDToolBarField.OnCharacterStatChanged = function(self, ChangedHealth)
  self:SetCacheDirty(true)
end

-- Original source @HUDToolBarField.lua, lines 109-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:BindCharacterDirtyDelegates]
HUDToolBarField.BindCharacterDirtyDelegates = function(self, character)
  self:UnbindCharacterDirtyDelegates()
  if not isvalid(character) or not character.GetHealthComp then
    return
  end
  local healthCom = character:GetHealthComp()
  if not isvalid(healthCom) then
    return
  end
  self._boundCharacter = character
  self._onHealthChangeHandle = healthCom.OnHealthChanged:Add(CreateCPlusCallBack(self.OnCharacterStatChanged, self))
  self._onArmorChangeHandle = healthCom.OwnerArmorChanged:Add(CreateCPlusCallBack(self.OnCharacterStatChanged, self))
  self._onHelmetArmorChangeHandle = healthCom.OwnerHelmetArmorChanged:Add(CreateCPlusCallBack(self.OnCharacterStatChanged, self))
  loginfo("HUDToolBarField.BindCharacterDirtyDelegates: HP/Armor/HelmetArmor delegates bound")
end

-- Original source @HUDToolBarField.lua, lines 128-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:UnbindCharacterDirtyDelegates]
HUDToolBarField.UnbindCharacterDirtyDelegates = function(self)
  if isvalid(self._boundCharacter) then
    local healthCom = self._boundCharacter:GetHealthComp()
    if isvalid(healthCom) then
      if self._onHealthChangeHandle then
        healthCom.OnHealthChanged:Remove(self._onHealthChangeHandle)
      end
      if self._onArmorChangeHandle then
        healthCom.OwnerArmorChanged:Remove(self._onArmorChangeHandle)
      end
      if self._onHelmetArmorChangeHandle then
        healthCom.OwnerHelmetArmorChanged:Remove(self._onHelmetArmorChangeHandle)
      end
    end
  end
  self._boundCharacter = nil
  self._onHealthChangeHandle = nil
  self._onArmorChangeHandle = nil
  self._onHelmetArmorChangeHandle = nil
end

-- Original source @HUDToolBarField.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetCacheMedItemsInOrder]
HUDToolBarField.GetCacheMedItemsInOrder = function(self)
  return self._cacheMedItemsInOrder
end

-- Original source @HUDToolBarField.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetCacheMedItemsInOrder]
HUDToolBarField.SetCacheMedItemsInOrder = function(self, cacheMedItemsInOrder)
  self._cacheMedItemsInOrder = cacheMedItemsInOrder
end

-- Original source @HUDToolBarField.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetCacheDirty]
HUDToolBarField.GetCacheDirty = function(self)
  return self._bCacheDirty
end

-- Original source @HUDToolBarField.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetCacheDirty]
HUDToolBarField.SetCacheDirty = function(self, bCacheDirty)
  self._bCacheDirty = bCacheDirty
end

-- Original source @HUDToolBarField.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetShowRouletteDebugInfo]
HUDToolBarField.GetShowRouletteDebugInfo = function(self)
  return self._bShowRouletteDebugInfo
end

-- Original source @HUDToolBarField.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetShowRouletteDebugInfo]
HUDToolBarField.SetShowRouletteDebugInfo = function(self, bShowRouletteDebugInfo)
  self._bShowRouletteDebugInfo = bShowRouletteDebugInfo
end

-- Original source @HUDToolBarField.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetRouletteInnerRadius]
HUDToolBarField.GetRouletteInnerRadius = function(self)
  return self._rouletteInnerRadius
end

-- Original source @HUDToolBarField.lua, lines 190-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetRouletteInnerRadius]
HUDToolBarField.SetRouletteInnerRadius = function(self, rouletteInnerRadius)
  self._rouletteInnerRadius = rouletteInnerRadius
  Facade.ConfigManager:SetNumber("RouletteInnerRadius", rouletteInnerRadius)
end

-- Original source @HUDToolBarField.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetRouletteOuterRadius]
HUDToolBarField.GetRouletteOuterRadius = function(self)
  return self._rouletteOuterRadius
end

-- Original source @HUDToolBarField.lua, lines 199-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetRouletteOuterRadius]
HUDToolBarField.SetRouletteOuterRadius = function(self, rouletteOuterRadius)
  self._rouletteOuterRadius = rouletteOuterRadius
  Facade.ConfigManager:SetNumber("RouletteOuterRadius", rouletteOuterRadius)
end

-- Original source @HUDToolBarField.lua, lines 205-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetRouletteLongPressDuration]
HUDToolBarField.GetRouletteLongPressDuration = function(self)
  local clientSolSetting = UClientSolSetting.Get(GetWorld())
  if clientSolSetting then
    return clientSolSetting.OpenRouletteTime * 0.001
  end
  return self._rouletteLongPressDuration
end

-- Original source @HUDToolBarField.lua, lines 213-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetRouletteLongPressDuration]
HUDToolBarField.SetRouletteLongPressDuration = function(self, rouletteLongPressDuration)
  self._rouletteLongPressDuration = rouletteLongPressDuration
  Facade.ConfigManager:SetNumber("RouletteLongPressDuration", rouletteLongPressDuration)
end

-- Original source @HUDToolBarField.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:UpdateRouletteTimestamp]
HUDToolBarField.UpdateRouletteTimestamp = function(self)
  self._operateRouletteTimestamp = Facade.ClockManager:GetLocalTimestamp() + self._blockHealthRecommendTimeStep
end

-- Original source @HUDToolBarField.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetBlockHealthRecommendTimeStep]
HUDToolBarField.GetBlockHealthRecommendTimeStep = function(self)
  return self._blockHealthRecommendTimeStep
end

-- Original source @HUDToolBarField.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:CheckHealthRecommendBlock]
HUDToolBarField.CheckHealthRecommendBlock = function(self)
  return Facade.ClockManager:GetLocalTimestamp() < self._operateRouletteTimestamp or self._flagDisableCommendInGuide
end

-- Original source @HUDToolBarField.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetFlagDisableCommendInGuide]
HUDToolBarField.SetFlagDisableCommendInGuide = function(self, bDisable)
  self._flagDisableCommendInGuide = bDisable
end

-- Original source @HUDToolBarField.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetAllMedItems]
HUDToolBarField.GetAllMedItems = function(self)
  return self._cacheAllMedItems
end

-- Original source @HUDToolBarField.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:SetAllMedItems]
HUDToolBarField.SetAllMedItems = function(self, InAllMedItems)
  self._cacheAllMedItems = InAllMedItems
end

-- Original source @HUDToolBarField.lua, lines 246-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarField][string:GetIsEnableTreat]
HUDToolBarField.GetIsEnableTreat = function(self)
  if isvalid(self.clientSolSetting) then
    return self.clientSolSetting.bEnableTreat
  end
  local clientSolSetting = UClientSolSetting.Get(GetWorld())
  if isvalid(clientSolSetting) then
    self.clientSolSetting = clientSolSetting
  end
  return clientSolSetting.bEnableTreat
end

return HUDToolBarField
