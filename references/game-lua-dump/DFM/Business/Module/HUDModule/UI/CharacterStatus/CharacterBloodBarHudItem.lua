-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem
-- Debug sources: @CharacterBloodBarHudItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CharacterBloodBarHudItem = {}

-- Original source @CharacterBloodBarHudItem.lua, lines 11-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:Ctor]
CharacterBloodBarHudItem.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  if isvalid(self._cppIns) then
    if DFHD_LUA == 1 then
      self._LowHealth = 0.5
      self.Anim_HealthDown = nil
      self.CurPercent_Sub = 1
      self.HealthDownSpeed = 0
      self._timerHealthDownHandler = nil
      self._HitAnimSpeed = 1 / cppIns.BPHitAnimTime
      self._HitAnimHesitateTime = cppIns.BPHitAnimHesitateTime
      self.ProcessBar_Front = cppIns.wtProgressBar_Front
      self.ProgressBar_Add = cppIns.wtProgressBar_Add
      self.ProgressBar_Sub = cppIns.wtProgressBar_Sub
      self.ProgressBar_Add:SetVisibility(ESlateVisibility.Collapsed)
      self.ProgressBar_Sub:SetVisibility(ESlateVisibility.Collapsed)
      if UDFMGameplayDelegates ~= nil then
        local fHealPreview = CreateCallBack(self.TryHealPreview, self)
        UDFMGameplayDelegates.Get(GetWorld()).OnHealPreview:Add(fHealPreview)
      end
    else
      self._wtProcessBar_Front = cppIns.wtProgressBar_Front
      self._wtValueTxt = cppIns.wtHealthValue
      CharacterBloodBase.BindWidget(self, self._wtProcessBar_Front:GetDynamicMaterial())
      self._NormalColor = self._cppIns.RefColor[1]
      self._LowHealthColor = self._cppIns.RefColor[2]
      self._IncreaseColor = self._cppIns.RefColor[4]
      self._DecreaseColor = self._cppIns.RefColor[5]
    end
    self._bLastAddHealth = false
    self._bLastColorType = -1
  end
end

-- Original source @CharacterBloodBarHudItem.lua, lines 50-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:SetHealthValue]
CharacterBloodBarHudItem.SetHealthValue = function(self, value, maxValue)
  if isvalid(self._cppIns) then
    local percent = value / (maxValue + 1.0E-6)
    if DFHD_LUA == 1 then
      self:SetHealStatus_PC(percent)
      self:SetHealthValue_PC(value, maxValue)
    end
  end
end

-- Original source @CharacterBloodBarHudItem.lua, lines 64-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:SetHealStatus]
CharacterBloodBarHudItem.SetHealStatus = function(self, percent)
  if isvalid(self._cppIns) and isvalid(self._curFrontMaterial) then
    if percent <= 0.2 then
      self._curFrontMaterial:SetVectorParameterValue("Color", self._LowHealthColor)
      self._wtValueTxt:SetColorAndOpacity(FSlateColor(self._LowHealthColor))
      self._wtHealthImage:SetColorAndOpacity(self._LowHealthColor)
    else
      self._curFrontMaterial:SetVectorParameterValue("Color", self._NormalColor)
      self._wtValueTxt:SetColorAndOpacity(FSlateColor(self._NormalColor))
      self._wtHealthImage:SetColorAndOpacity(self._NormalColor)
    end
    self._bLastAddHealth = self._bAddHealth
  end
end

-- Original source @CharacterBloodBarHudItem.lua, lines 84-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:TickAnimation]
CharacterBloodBarHudItem.TickAnimation = function(self, delta)
  CharacterBloodBase.TickAnimation(self, delta)
  if isvalid(self._cppIns) and DFHD_LUA == 1 and self.bTickAnim then
    self.CurPercent_Sub = self.CurPercent_Sub + self.HealthDownSpeed * delta
    local HealthDiff = self.CurPercent_Sub * self.maxHealth - self.currentValue
    if HealthDiff < 0 then
      self:ReleaseHitAnimTimer()
      self.ProgressBar_Sub:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.ProgressBar_Sub:SetPercent(self.CurPercent_Sub)
  end
end

-- Original source @CharacterBloodBarHudItem.lua, lines 101-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:SetHealthValue_PC]
CharacterBloodBarHudItem.SetHealthValue_PC = function(self, Value, MaxValue)
  if isvalid(self._cppIns) then
    self.cacheLastHealth = self.currentValue
    self.currentValue = Value
    self.maxHealth = MaxValue
    local percent = Value / (MaxValue + 1.0E-6)
    local lastPercent = self.cacheLastHealth / (MaxValue + 1.0E-6)
    self.bLowHeath = false
    if percent < self._LowHealth then
      self.bLowHeath = true
      self._bLowHealthFlash = true
      self:UpdateFlashAnim()
    else
      self.bLowHeath = false
      self._bLowHealthFlash = false
      self:UpdateFlashAnim()
    end
    self.ProcessBar_Front:SetPercent(percent)
    if self.currentValue >= self.cacheLastHealth then
      self._bAddHealth = true
      self.ProgressBar_Add:SetVisibility(ESlateVisibility.Collapsed)
    else
      self._bAddHealth = false
      if self._timerHealthDownHandler == nil then
        self.ProgressBar_Sub:SetVisibility(ESlateVisibility.Visible)
      else
        self:ReleaseHitAnimTimer()
      end
      if self._timerHealthDownHandler == nil then
        self._timerHealthDownHandler = Timer.DelayCall(1, self.ResetHitAnimState, self)
      end
    end
  end
end

-- Original source @CharacterBloodBarHudItem.lua, lines 144-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:ReleaseHitAnimTimer]
CharacterBloodBarHudItem.ReleaseHitAnimTimer = function(self)
  Timer.CancelDelay(self._timerHealthDownHandler)
  self._timerHealthDownHandler = nil
  self.bTickAnim = false
end

-- Original source @CharacterBloodBarHudItem.lua, lines 150-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:ResetHitAnimState]
CharacterBloodBarHudItem.ResetHitAnimState = function(self)
  local percent = self.currentValue / (self.maxHealth + 1.0E-6)
  local HealthDiff = percent - self.CurPercent_Sub
  self.HealthDownSpeed = HealthDiff * self._HitAnimSpeed
  self.bTickAnim = true
end

-- Original source @CharacterBloodBarHudItem.lua, lines 159-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:UpdateHealthChangeAnim]
CharacterBloodBarHudItem.UpdateHealthChangeAnim = function(self, lastPercent, newPercent)
  if isvalid(self._cppIns) then
    if self._bAddHealth == true then
      self.ProgressBar_Add:SetVisibility(ESlateVisibility.Collapsed)
    else
      self.ProgressBar_Sub:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      if self.Anim_HealthDown then
        self._cppIns:StopAnimation(self.Anim_HealthDown)
        self.Anim_HealthDown = nil
      end
      local anim = UWidgetAnimationUtil.CopyWidgetAnimation(self._cppIns.Health_Down)
      local bBindSuccess1 = UWidgetAnimationUtil.ModifyAnimationByTag(anim, "OriginPercent1", lastPercent)
      local bBindSuccess2 = UWidgetAnimationUtil.ModifyAnimationByTag(anim, "OriginPercent2", lastPercent)
      local bBindSuccess3 = UWidgetAnimationUtil.ModifyAnimationByTag(anim, "NewPercent", newPercent)
      loginfo("viktorhe2 :", lastPercent, newPercent, bBindSuccess1, bBindSuccess2, bBindSuccess3)
      self.Anim_HealthDown = anim
      self._cppIns:PlayAnimation(self.Anim_HealthDown, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  end
end

-- Original source @CharacterBloodBarHudItem.lua, lines 182-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:SetHealStatus_PC]
CharacterBloodBarHudItem.SetHealStatus_PC = function(self, percent)
  if isvalid(self._cppIns) then
    local colorType = 0
    if percent <= 0.2 then
      colorType = 1
    else
      colorType = 0
    end
    if colorType ~= self._bLastColorType or self._bLastAddHealth ~= self._bAddHealth then
      self._cppIns:BPSetBloodStyle(colorType, self._bAddHealth)
    end
    self._bLastAddHealth = self._bAddHealth
    self._bLastColorType = colorType
  end
end

-- Original source @CharacterBloodBarHudItem.lua, lines 198-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBloodBarHudItem][string:TryHealPreview]
CharacterBloodBarHudItem.TryHealPreview = function(self, HealValue)
  if isvalid(self._cppIns) then
    if HealValue <= 0 then
      self.ProgressBar_Add:SetVisibility(ESlateVisibility.Collapsed)
      loginfo("viktorhe CharacterBloodBarHudItem:TryHealPreview->TryStopHealPreview")
    else
      self.ProgressBar_Add:SetVisibility(ESlateVisibility.Visible)
      local PreviewPercent = (self.currentValue + HealValue) / (self.maxHealth + 1.0E-6)
      self.ProgressBar_Add:SetPercent(PreviewPercent)
      loginfo("viktorhe CharacterBloodBarHudItem:TryHealPreview->TryHealPreview")
    end
  end
end

return CharacterBloodBarHudItem
