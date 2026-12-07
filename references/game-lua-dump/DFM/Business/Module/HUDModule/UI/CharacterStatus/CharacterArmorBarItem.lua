-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterArmorBarItem
-- Debug sources: @CharacterArmorBarItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CharacterArmorBarItem = {}

-- Original source @CharacterArmorBarItem.lua, lines 12-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterArmorBarItem][string:Ctor]
CharacterArmorBarItem.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  if isvalid(self._cppIns) then
    self.BFGameState = UGameplayStatics.GetGameState(GetWorld())
    if self.BFGameState and self.BFGameState.DFMGamePlayerMode == 3 then
      self._cppIns:SetVisibility(ESlateVisibility.Collapsed)
    end
    self._wtProcessBar_Front = cppIns.ProgressBar_Fore
    self._wtValueTxt = cppIns.wtArmorValueTxt
    self._wtArmorImage = cppIns.Image_141
    self._wtArmorDamageImage = cppIns.DFImage_103
    if self._wtProcessBar_Front ~= nil then
      self._dynamicMataterialFront = self._wtProcessBar_Front:GetDynamicMaterial()
    end
    self._mKey_split = "Number"
    self._mKey_progress = "Progress"
    self._mKey_progress_down = "Progress_Down"
    self._cacheLastHealthPercent = 1
    self._currentHealthPercent = 1
    self._LowHealth = 0
    self.split = 5
    self._HealthChangeSpeed = 5
    self._bTickAnim = false
    self._bPlayHealthChange = true
    self._bStartBackCountdown = false
    self._backCountdownTime = 0.2
    self._backCountdownTimeLeft = self._backCountdownTime
    self._bStartFrontCountdown = false
    self._playHealthChangeFlushThreshold = 0.03
    self._ArmourEachSection = 10
    self._bArmourDamageInit = false
    self._bIsDamageCache = true
    self._NormalColor = self._cppIns.RefColor[1]
    self._LowArmorColor = self._cppIns.RefColor[2]
    self._IncreaseColor = self._cppIns.RefColor[3]
    self._DecreaseColor = self._cppIns.RefColor[4]
    self.viewData = FCharacterArmorBarItemView()
  end
end

-- Original source @CharacterArmorBarItem.lua, lines 58-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterArmorBarItem][string:SetEmpty]
CharacterArmorBarItem.SetEmpty = function(self, bEmpty)
  if isvalid(self._cppIns) then
    if bEmpty then
      self._cppIns:SetVisibility(ESlateVisibility.Collapsed)
    else
      self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @CharacterArmorBarItem.lua, lines 68-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterArmorBarItem][string:SetHealthValue]
CharacterArmorBarItem.SetHealthValue = function(self, armorValue, ArmorMax, OriginArmorMax, isDamaged)
  if isvalid(self._cppIns) then
    local percent = armorValue / (OriginArmorMax + 1.0E-6)
    if self._currentHealthPercent == percent then
      return
    else
      self._cacheLastHealthPercent = self._currentHealthPercent
    end
    self._wtValueTxt:SetText(MathUtil.GetNumberFormatStr(armorValue))
    self._currentHealthPercent = percent
    if armorValue <= 0 and 0.01 < OriginArmorMax then
      self._wtProcessBar_Front:SetColorAndOpacity(self._LowArmorColor)
      self._wtValueTxt:SetColorAndOpacity(FSlateColor(self._LowArmorColor))
      self._wtArmorImage:SetColorAndOpacity(self._LowArmorColor)
      if self._dynamicMataterialFront ~= nil then
        self._dynamicMataterialFront:SetVectorParameterValue("BackroundColor", self._DecreaseColor)
        self._dynamicMataterialFront:SetScalarParameterValue("Width", 0)
      end
    else
      self._wtProcessBar_Front:SetColorAndOpacity(self._NormalColor)
      self._wtValueTxt:SetColorAndOpacity(FSlateColor(self._NormalColor))
      self._wtArmorImage:SetColorAndOpacity(self._NormalColor)
      if self._dynamicMataterialFront ~= nil then
        local color = FLinearColor(0.012152, 0.012152, 0.012152, 0)
        self._dynamicMataterialFront:SetVectorParameterValue("BackroundColor", color)
        self._dynamicMataterialFront:SetScalarParameterValue("Width", 0.06)
        self._dynamicMataterialFront:SetScalarParameterValue("Number", OriginArmorMax / self._ArmourEachSection)
      end
      if OriginArmorMax < 0.01 then
        self._bPlayHealthChange = false
      end
    end
    if not self._bArmourDamageInit or self._bIsDamageCache ~= isDamaged then
      local SlotOffsets = self._wtArmorDamageImage.slot:GetOffsets()
      if isDamaged then
        self._wtArmorDamageImage:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        SlotOffsets.Left = 100 + 270 * ArmorMax / (OriginArmorMax + 1.0E-6)
      else
        self._wtArmorDamageImage:SetVisibility(ESlateVisibility.Collapsed)
      end
      self._wtArmorDamageImage.slot:SetOffsets(SlotOffsets)
      self._bIsDamageCache = isDamaged
      self._bArmourDamageInit = true
    end
    self.viewData.CurHealth = armorValue
    self.viewData.MaxHealth = OriginArmorMax
    self.viewData.IncreaseColor = self._IncreaseColor
    self.viewData.DecreaseColor = self._DecreaseColor
    self.viewData.CacheLastHealthPercent = self._cacheLastHealthPercent
    self.viewData.HealthChangeSpeed = self._HealthChangeSpeed
    self.viewData.PlayHealthChangeFlushThreshold = self._playHealthChangeFlushThreshold
    self.viewData.BackCountdownTime = self._backCountdownTime
    self.viewData.bPlayHealthChange = self._bPlayHealthChange
    self._cppIns:SetCharacterArmorBarView(self.viewData)
  end
end

-- Original source @CharacterArmorBarItem.lua, lines 143-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterArmorBarItem][string:Show]
CharacterArmorBarItem.Show = function(self)
  if isvalid(self._cppIns) then
    self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @CharacterArmorBarItem.lua, lines 149-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterArmorBarItem][string:Hide]
CharacterArmorBarItem.Hide = function(self)
  if isvalid(self._cppIns) then
    self._cppIns:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @CharacterArmorBarItem.lua, lines 155-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterArmorBarItem][string:TickAnimation]
CharacterArmorBarItem.TickAnimation = function(self, delta)
end

return CharacterArmorBarItem
