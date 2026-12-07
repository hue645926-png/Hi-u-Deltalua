-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase
-- Debug sources: @CharacterBloodBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CharacterBloodBase = {}

-- Original source @CharacterBloodBase.lua, lines 10-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:Ctor]
CharacterBloodBase.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  self._mKey_percent = "Progress"
  self._mKey_percent_down = "Progress_Down"
  self.bTickAnim = false
  self._HitAnimSpeed = 3
  self._LowHealth = 0.2
  self.cacheLastHealth = 0
  self.currentValue = 0
  self.currentValuePrecent = 1
  self.maxHealth = 0
  self._bFlash = false
  self._bLowHealthFlash = false
  self._bAddHealth = false
  if isvalid(self._cppIns) then
    self._wtProcessBar_Front = self._cppIns.wtProgressBar_Front
    self._wtHealthImage = self._cppIns.Image_270
    if self._wtProcessBar_Front ~= nil then
      self._curFrontMaterial = self._wtProcessBar_Front:GetDynamicMaterial()
    end
    self._IncreaseColor = self._cppIns.RefColor[3]
    self._DecreaseColor = self._cppIns.RefColor[4]
  end
  self.viewData = FBloodBarDataView()
end

-- Original source @CharacterBloodBase.lua, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:BindWidget]
CharacterBloodBase.BindWidget = function(self, _dynamicMataterialFront, _dynamicMataterialBack)
end

-- Original source @CharacterBloodBase.lua, lines 50-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:Show]
CharacterBloodBase.Show = function(self)
  if isvalid(self._cppIns) then
    self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @CharacterBloodBase.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:Hide]
CharacterBloodBase.Hide = function(self)
  if isvalid(self._cppIns) then
    self._cppIns:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @CharacterBloodBase.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:InitCharacter]
CharacterBloodBase.InitCharacter = function(self, character)
  self.cacheCharacter = character
  self._cppIns:BindCharacter(character)
end

-- Original source @CharacterBloodBase.lua, lines 65-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:SetHealthValue]
CharacterBloodBase.SetHealthValue = function(self, Value, MaxValue)
end

-- Original source @CharacterBloodBase.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:PlayHitAnim]
CharacterBloodBase.PlayHitAnim = function(self)
  self.bTickAnim = true
end

-- Original source @CharacterBloodBase.lua, lines 121-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:UpdateFlashAnim]
CharacterBloodBase.UpdateFlashAnim = function(self)
  self._bFlash = self.viewData.bFlash
  local bPlayAnim = self._bFlash or self._bLowHealthFlash
  if bPlayAnim == self.bPlayFlashAnim then
    return
  end
  self.bPlayFlashAnim = bPlayAnim
  if self.bPlayFlashAnim then
    if not self.bPlayingFlash and isvalid(self._cppIns) then
      self._cppIns:PlayAnimation(self._cppIns.Light_Loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
      self.bPlayingFlash = true
    end
  elseif isvalid(self._cppIns) then
    self._cppIns:StopAnimation(self._cppIns.Light_Loop)
    self.bPlayingFlash = false
  end
end

-- Original source @CharacterBloodBase.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:SetListenBuffEventTag]
CharacterBloodBase.SetListenBuffEventTag = function(self, character, eventTag)
  self._cppIns:SetListenBuffEventTag(character, eventTag)
end

-- Original source @CharacterBloodBase.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBase][string:TickAnimation]
CharacterBloodBase.TickAnimation = function(self, delta)
end

return CharacterBloodBase
