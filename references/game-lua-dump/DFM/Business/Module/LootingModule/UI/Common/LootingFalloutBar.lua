-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar
-- Debug sources: @LootingFalloutBar.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingFalloutBar = {}

-- Original source @LootingFalloutBar.lua, lines 21-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:Ctor]
LootingFalloutBar.Ctor = function(self)
  self._wtButtonHover = self:Wnd("Button_Hover", UILightWidget)
  self._wtDFTipsAnchor = self:Wnd("wtDFTipsAnchor", UILightWidget)
  self._wtBackImage = self:Wnd("BackImage", UIImage)
  self._wtProgressImage = self:Wnd("ProgressImage", UIImage)
  self._matBack = isvalid(self._wtBackImage) and self._wtBackImage:GetDynamicMaterial() or nil
  self._matProgress = isvalid(self._wtProgressImage) and self._wtProgressImage:GetDynamicMaterial() or nil

  local function ReadFloatFromBP(field, defaultVal)
    local v = self[field]
    if type(v) == "number" and 0 <= v then
      return v
    end
    return defaultVal
  end

  self._ghostCatchupSeconds = ReadFloatFromBP("GhostCatchupSeconds", kDefaultGhostCatchupSeconds)
  self._ghostDecayDelaySeconds = ReadFloatFromBP("GhostDecayDelaySeconds", kDefaultGhostDecayDelaySeconds)
  loginfo("[LootingFalloutBar] ghost params: catchup=%s decayDelay=%s", tostring(self._ghostCatchupSeconds), tostring(self._ghostDecayDelaySeconds))
  self._ghostPercent = 0
  self._lastUpdateTimeSec = 0
  self._ghostHoldElapsedSec = 0
  if IsHD() then
    if isvalid(self._wtButtonHover) then
      self._wtButtonHover:Event("OnHovered", self._OnShowInstruction, self)
      self._wtButtonHover:Event("OnUnhovered", self._OnHideInstruction, self)
      loginfo("[LootingFalloutBar] PC - OnHovered/OnUnhovered events registered on DFImage_Icon")
    end
  else
    self._wtMobileBtn = self:Wnd("wtMobileBtn", DFCommonCheckButtonOnly)
  end
  self._recoveredTime = 0
  self._childHandle = nil
  local character = UGameplayBlueprintHelper.GetLocalFocusCharacterBase(GetWorld())
  loginfo("[LootingFalloutBar] character: %s : %d", character, isvalid(character))
  if isvalid(character) then
    self._healthComp = character:GetComponentByClass(UDFMHealthDataComponent)
    self._falloutComp = character:GetComponentByClass(UCharacterFalloutComponent)
    if not isvalid(self._falloutComp) then
      logwarning("[LootingFalloutBar] No CharacterFalloutComponent, fallout bar disabled")
      self._falloutDisabled = true
      return
    end
    self._falloutLowerlimits = {}
    local lowerlimits = self._falloutComp:GetCurrentFalloutLowerlimits()
    if lowerlimits and lowerlimits:Num() >= 2 then
      for i = 1, lowerlimits:Num() do
        self._falloutLowerlimits[i] = lowerlimits[i]
      end
      self.maxFalloutValue = self._falloutComp:GetCurrentMaxFalloutValue()
      loginfo("[LootingFalloutBar] lowerlimits Num=%d max=%s", #self._falloutLowerlimits, tostring(self.maxFalloutValue))
    else
      logwarning("[LootingFalloutBar] GetCurrentFalloutLowerlimits invalid, fallback to default")
      self._falloutLowerlimits = {
        0,
        20,
        40,
        80
      }
      self.maxFalloutValue = 80
    end
    loginfo("[LootingFalloutBar] _falloutComp:", self._falloutComp, isvalid(self._falloutComp))
    self:_ApplyFalloutThresholdsToMaterial()
  end
end

-- Original source @LootingFalloutBar.lua, lines 99-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:OnShow]
LootingFalloutBar.OnShow = function(self)
  loginfo("[LootingFalloutBar][DBG] OnShow IsHD=%s healthComp=%s falloutDisabled=%s", tostring(IsHD()), tostring(isvalid(self._healthComp)), tostring(self._falloutDisabled))
  self:SetType(1)
  self._ghostPercent = 0
  self._lastUpdateTimeSec = 0
  self._ghostHoldElapsedSec = 0
  LuaTickController:Get():RegisterTick(self)
  if IsHD() then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
    loginfo("[LootingFalloutBar][DBG] OnShow PC -> RegisterTick(self)")
  else
    loginfo("[LootingFalloutBar][DBG] OnShow Mobile -> NOT register tick (Update needs outer mobile shell to drive)")
  end
end

-- Original source @LootingFalloutBar.lua, lines 116-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:OnHide]
LootingFalloutBar.OnHide = function(self)
  loginfo("[LootingFalloutBar][DBG] OnHide IsHD=%s", tostring(IsHD()))
  LuaTickController:Get():RemoveTick(self)
  if IsHD() then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
  end
  self:_OnHideInstruction()
  self:StopWidgetAnim(self.WBP_LootingBreathingBar_loop)
end

-- Original source @LootingFalloutBar.lua, lines 127-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:Update]
LootingFalloutBar.Update = function(self)
  if self._falloutDisabled then
    return
  end
  if not isvalid(self._healthComp) then
    return
  end
  local curFalloutValue = self._healthComp:GetFalloutValue()
  local rawPercent = self.maxFalloutValue > 0 and curFalloutValue / self.maxFalloutValue or 0
  local falloutPercent = math.min(rawPercent + 1.0E-6, 1)
  local nowSec = TimeUtil.GetCurrentTimeMillis()
  if self._lastUpdateTimeSec == nil or 0 >= self._lastUpdateTimeSec then
    self._ghostPercent = falloutPercent
    self._ghostHoldElapsedSec = 0
  else
    local dtSec = nowSec - self._lastUpdateTimeSec
    if dtSec < 0 then
      dtSec = 0
    end
    if 0.5 < dtSec then
      dtSec = 0.5
    end
    if falloutPercent >= self._ghostPercent then
      self._ghostPercent = falloutPercent
      self._ghostHoldElapsedSec = 0
    else
      self._ghostHoldElapsedSec = (self._ghostHoldElapsedSec or 0) + dtSec
      if self._ghostHoldElapsedSec >= self._ghostDecayDelaySeconds and 0 < self._ghostCatchupSeconds and 0 < dtSec then
        local step = dtSec / self._ghostCatchupSeconds
        self._ghostPercent = math.max(self._ghostPercent - step, falloutPercent)
      end
    end
  end
  self._lastUpdateTimeSec = nowSec
  if curFalloutValue <= 0 then
    self._ghostPercent = falloutPercent
    self._ghostHoldElapsedSec = 0
  end
  self:_ApplyProgressToMaterial(falloutPercent, self._ghostPercent)
  local degree = 0
  if self._falloutLowerlimits then
    for i = #self._falloutLowerlimits, 1, -1 do
      if curFalloutValue >= self._falloutLowerlimits[i] then
        degree = i - 1
        break
      end
    end
  end
  self:SetDegree(degree)
  if 0 < degree then
    if not self:IsAnimationPlayingExactly(self.WBP_LootingBreathingBar_loop) then
      self:PlayWidgetAnim(self.WBP_LootingBreathingBar_loop, 0)
    end
  elseif self:IsAnimationPlayingExactly(self.WBP_LootingBreathingBar_loop) then
    self:StopWidgetAnim(self.WBP_LootingBreathingBar_loop)
  end
  if curFalloutValue <= 0 then
    if self._recoveredTime == 0 then
      self._recoveredTime = TimeUtil.GetCurrentTimeMillis()
    end
  elseif self._recoveredTime ~= 0 then
    self._recoveredTime = 0
  end
  if self:CheckTimePassAway() then
    self._recoveredTime = 0
    LootingConfig.Events.evtHideFalloutBar:Invoke()
  end
  if not IsHD() then
    return math.max(curFalloutValue, 0), self.maxFalloutValue, degree
  end
end

-- Original source @LootingFalloutBar.lua, lines 227-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:CheckTimePassAway]
LootingFalloutBar.CheckTimePassAway = function(self)
  local autoHideTime = 3000
  if self._recoveredTime > 0 and autoHideTime < TimeUtil.GetCurrentTimeMillis() - self._recoveredTime then
    return true
  end
  return false
end

-- Original source @LootingFalloutBar.lua, lines 236-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:Destroy]
LootingFalloutBar.Destroy = function(self)
end

-- Original source @LootingFalloutBar.lua, lines 243-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:_ApplyFalloutThresholdsToMaterial]
LootingFalloutBar.ApplyFalloutThresholdsToMaterial = function(self)
  if not self._falloutLowerlimits or #self._falloutLowerlimits < 4 then
    return
  end
  local maxVal = self.maxFalloutValue or 0
  if maxVal <= 0 then
    return
  end

  local function NormalizeOrZero(v)
    local n = v / maxVal
    if 0.999999 <= n then
      return 0
    end
    return n
  end

  local r = NormalizeOrZero(self._falloutLowerlimits[2])
  local g = NormalizeOrZero(self._falloutLowerlimits[3])
  local b = NormalizeOrZero(self._falloutLowerlimits[4])
  local thresholdColor = FLinearColor(r, g, b, 0)
  if isvalid(self._matBack) then
    self._matBack:SetVectorParameterValue("Thresholds", thresholdColor)
  end
  if isvalid(self._matProgress) then
    self._matProgress:SetVectorParameterValue("Thresholds", thresholdColor)
  end
end

-- Original source @LootingFalloutBar.lua, lines 278-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:_ApplyProgressToMaterial]
LootingFalloutBar.ApplyProgressToMaterial = function(self, progress, ghostProgress)
  if isvalid(self._matBack) then
    self._matBack:SetScalarParameterValue("Progress", progress)
    self._matBack:SetScalarParameterValue("GhostProgress", ghostProgress)
  end
  if isvalid(self._matProgress) then
    self._matProgress:SetScalarParameterValue("Progress", progress)
    self._matProgress:SetScalarParameterValue("GhostProgress", ghostProgress)
  end
end

-- Original source @LootingFalloutBar.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:Imp_HideView]
LootingFalloutBar.Imp_HideView = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @LootingFalloutBar.lua, lines 295-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:_OnShowInstruction]
LootingFalloutBar.OnShowInstruction = function(self)
  loginfo("LootingFalloutBar:_OnShowInstruction")
  if not self._childHandle then
    self._childHandle = CommonTipsLogic.ShowLootingRadiationTipsWithAnchor(self._wtDFTipsAnchor)
  end
end

-- Original source @LootingFalloutBar.lua, lines 302-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:_OnHideInstruction]
LootingFalloutBar.OnHideInstruction = function(self)
  loginfo("LootingFalloutBar:_OnHideInstruction")
  CommonTipsLogic.RemoveCommonMessageWithAnchor(self._childHandle, self._wtDFTipsAnchor)
  self._childHandle = nil
end

-- Original source @LootingFalloutBar.lua, lines 308-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:_OnCheckedBoxStateChangedNative]
LootingFalloutBar.OnCheckedBoxStateChangedNative = function(self, bChecked)
  if bChecked then
    self:_OnShowInstruction()
  else
    self:_OnHideInstruction()
  end
  if self._wtBtn then
    self._wtBtn:SetIsChecked(bChecked, false)
  end
end

-- Original source @LootingFalloutBar.lua, lines 319-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingFalloutBar][string:_OnHandleMouseButtonUpEvent]
LootingFalloutBar.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if IsHD() and self._childHandle then
    local absolutePoint = mouseEvent:GetScreenSpacePosition()
    local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtBtn, absolutePoint)
    if not bInside then
      self:_OnHideInstruction()
    end
  end
end

return LootingFalloutBar
