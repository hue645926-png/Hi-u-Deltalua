-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.HUDToolBarModule
-- Debug sources: @HUDToolBarModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HUDToolBarModule = {}

-- Original source @HUDToolBarModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:SetShowRouletteDebugInfo].<upvalue:getField>
HUDToolBarModule.SetShowRouletteDebugInfo = function()
  return Module.HUDToolBar.Field
end

-- Original source @HUDToolBarModule.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:Ctor]
HUDToolBarModule.Ctor = function(self)
  self._bBindLuaEvent = false
  HUDToolBarLogic.BindLuaEvents()
  self._bBindLuaEvent = true
end

-- Original source @HUDToolBarModule.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:Destroy]
HUDToolBarModule.Destroy = function(self)
  if self._bBindLuaEvent then
    self._bBindLuaEvent = false
    HUDToolBarLogic.UnBindLuaEvents()
  end
end

-- Original source @HUDToolBarModule.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:OnDestroyModule]
HUDToolBarModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @HUDToolBarModule.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:OnGameFlowChangeLeave]
HUDToolBarModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
  end
end

-- Original source @HUDToolBarModule.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:OnGameFlowChangeEnter]
HUDToolBarModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    loginfo("HUDToolBarLogic OnGameFlowChangeEnter ", gameFlowType)
    getField():ResetField()
    HUDToolBarLogic.OnPlayerItemsFetched()
  end
end

-- Original source @HUDToolBarModule.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:GetShowRouletteDebugInfo]
HUDToolBarModule.GetShowRouletteDebugInfo = function(self)
  return getField():GetShowRouletteDebugInfo()
end

-- Original source @HUDToolBarModule.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:SetShowRouletteDebugInfo]
HUDToolBarModule.SetShowRouletteDebugInfo__L56_58 = function(self, bShowRouletteDebugInfo)
  getField():SetShowRouletteDebugInfo(bShowRouletteDebugInfo)
end

-- Original source @HUDToolBarModule.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:GetRouletteInnerRadius]
HUDToolBarModule.GetRouletteInnerRadius = function(self)
  return getField():GetRouletteInnerRadius()
end

-- Original source @HUDToolBarModule.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:SetRouletteInnerRadius]
HUDToolBarModule.SetRouletteInnerRadius = function(self, rouletteInnerRadius)
  getField():SetRouletteInnerRadius(tonumber(rouletteInnerRadius))
end

-- Original source @HUDToolBarModule.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:GetRouletteOuterRadius]
HUDToolBarModule.GetRouletteOuterRadius = function(self)
  return getField():GetRouletteOuterRadius()
end

-- Original source @HUDToolBarModule.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:SetRouletteOuterRadius]
HUDToolBarModule.SetRouletteOuterRadius = function(self, rouletteOuterRadius)
  getField():SetRouletteOuterRadius(tonumber(rouletteOuterRadius))
end

-- Original source @HUDToolBarModule.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:GetRouletteLongPressDuration]
HUDToolBarModule.GetRouletteLongPressDuration = function(self)
  return getField():GetRouletteLongPressDuration()
end

-- Original source @HUDToolBarModule.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:SetRouletteLongPressDuration]
HUDToolBarModule.SetRouletteLongPressDuration = function(self, rouletteLongPressDuration)
  getField():SetRouletteLongPressDuration(tonumber(rouletteLongPressDuration))
end

-- Original source @HUDToolBarModule.lua, lines 82-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:ShowRouletteMedList]
HUDToolBarModule.ShowRouletteMedList = function(self)
  local medList = getField().rouletteMedList
  if not isvalid(medList) then
    if not getField().rouletteMedListHandle then
      local function fOnMedListLoaded(medList)
        getField().rouletteMedList = medList
      end
      
      getField().rouletteMedListHandle = Facade.UIManager:AsyncShowUI(UIName2ID.RouletteMedList, fOnMedListLoaded)
    end
  else
    medList:Show()
  end
end

-- Original source @HUDToolBarModule.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:HideRouletteMedList]
HUDToolBarModule.HideRouletteMedList = function(self)
  local medList = getField().rouletteMedList
  if medList then
    medList:Hide()
  end
end

-- Original source @HUDToolBarModule.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:GetMedItemsInOrder]
HUDToolBarModule.GetMedItemsInOrder = function(self)
  return HUDToolBarLogic.GetMedItemsInOrder()
end

-- Original source @HUDToolBarModule.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:SetCurSelectMedkitItemWrap]
HUDToolBarModule.SetCurSelectMedkitItemWrap = function(self, curSelectMedkitItemWrap)
  return self.Field:SetCurSelectMedkitItemWrap(curSelectMedkitItemWrap)
end

-- Original source @HUDToolBarModule.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.HUDToolBarModule][string:SetFlagDisableCommendInGuide]
HUDToolBarModule.SetFlagDisableCommendInGuide = function(self, bDisable)
  return self.Field:SetFlagDisableCommendInGuide(bDisable)
end

return HUDToolBarModule
