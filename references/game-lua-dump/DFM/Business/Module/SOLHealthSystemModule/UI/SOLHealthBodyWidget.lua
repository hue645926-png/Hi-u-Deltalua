-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget
-- Debug sources: @SOLHealthBodyWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthBodyWidget = {}

-- Original source @SOLHealthBodyWidget.lua, lines 12-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:Ctor]
SOLHealthBodyWidget.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  self._mainViewCpp = mainViewCpp
  self._healthPartWidgetMap = {}
  self._healthPartWidgetMap[ECharacterPart.Head] = cppIns.Image_Head
  self._healthPartWidgetMap[ECharacterPart.Thorax] = cppIns.Image_Chest
  self._healthPartWidgetMap[ECharacterPart.Abdomen] = cppIns.Image_Abdomen
  self._healthPartWidgetMap[ECharacterPart.RightArm] = cppIns.Image_RightArm
  self._healthPartWidgetMap[ECharacterPart.LeftArm] = cppIns.Image_LeftArm
  self._healthPartWidgetMap[ECharacterPart.RightLeg] = cppIns.Image_RightLeg
  self._healthPartWidgetMap[ECharacterPart.LeftLeg] = cppIns.Image_LeftLeg
  self._healthPartWidgetMap_Effect = {}
  self._healthPartWidgetMap_Effect[ECharacterPart.RightArm] = cppIns.Image_RightArm_1
  self._healthPartWidgetMap_Effect[ECharacterPart.LeftArm] = cppIns.Image_LeftArm_1
  self._healthPartWidgetMap_Effect[ECharacterPart.RightLeg] = cppIns.Image_RightLeg_1
  self._healthPartWidgetMap_Effect[ECharacterPart.LeftLeg] = cppIns.Image_LeftLeg_1
  if DFHD_LUA ~= 1 then
    self._healthPartWidgetMap_Injured = {}
    self._healthPartWidgetMap_Injured[ECharacterPart.Head] = nil
    self._healthPartWidgetMap_Injured[ECharacterPart.Thorax] = nil
    self._healthPartWidgetMap_Injured[ECharacterPart.Abdomen] = nil
    self._healthPartWidgetMap_Injured[ECharacterPart.RightArm] = nil
    self._healthPartWidgetMap_Injured[ECharacterPart.LeftArm] = nil
    self._healthPartWidgetMap_Injured[ECharacterPart.RightLeg] = nil
    self._healthPartWidgetMap_Injured[ECharacterPart.LeftLeg] = nil
  end
  self._Protection_Head = cppIns.Protection_Head
  self._Protection_Thorax = cppIns.Protection_Thorax
end

-- Original source @SOLHealthBodyWidget.lua, lines 51-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:InitData]
SOLHealthBodyWidget.InitData = function(self, SOLHealthComp)
  if not isvalid(SOLHealthComp) then
    return
  end
  if not ULAI.IsSubClassOf(SOLHealthComp, USOLHealthDataComponent) then
    return
  end
  self._solHealthComp = SOLHealthComp
  for part = 1, 7 do
    local healthState = self._solHealthComp:GetPartHealthState(part)
    self:_InnerSetPartWidgetState(self._healthPartWidgetMap[part], healthState)
    if DFHD_LUA ~= 1 then
      self:_InnerSetPartWidgeInjuredtState(part, healthState)
    end
    self:SetLineState(part, healthState)
  end
  self:UpdateArmorImgs()
end

-- Original source @SOLHealthBodyWidget.lua, lines 72-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:UpdateLines]
SOLHealthBodyWidget.UpdateLines = function(self)
  if isvalid(self._solHealthComp) then
    for part = 1, 7 do
      local healthState = self._solHealthComp:GetPartHealthState(part)
      self:SetLineState(part, healthState)
    end
  end
end

-- Original source @SOLHealthBodyWidget.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:OnHealthStateChange]
SOLHealthBodyWidget.OnHealthStateChange = function(self, characterPart, oldState, newState)
  self:SetPartWidgetState(characterPart, oldState, newState)
end

-- Original source @SOLHealthBodyWidget.lua, lines 88-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:ProcessEffect_PartHealth_Heal]
SOLHealthBodyWidget.ProcessEffect_PartHealth_Heal = function(self, characterPart)
  if self._healthPartWidgetMap_Effect[characterPart] ~= nil then
    self._healthPartWidgetMap_Effect[characterPart]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @SOLHealthBodyWidget.lua, lines 94-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:SetPartWidgetState]
SOLHealthBodyWidget.SetPartWidgetState = function(self, part, oldState, newState)
  if not isvalid(self._cppIns) then
    return
  end
  if isvalid(self._healthPartWidgetMap[part]) then
    local targetWidget = self._healthPartWidgetMap[part]
    self:_InnerSetPartWidgetState(targetWidget, newState)
  end
  if DFHD_LUA ~= 1 then
    self:_InnerSetPartWidgeInjuredtState(part, newState)
  end
  if isvalid(self._healthPartWidgetMap_Effect[part]) and newState == ECharacterPartHealthState.Fine then
    self._healthPartWidgetMap_Effect[part]:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:SetLineState(part, newState)
end

-- Original source @SOLHealthBodyWidget.lua, lines 113-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:_InnerSetPartWidgetState]
SOLHealthBodyWidget.InnerSetPartWidgetState = function(self, widget, healthState)
  if not isvalid(widget) then
    return
  end
  widget:SetRenderOpacity(1)
  if healthState ~= ECharacterPartHealthState.Fine then
    widget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    widget:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SOLHealthBodyWidget.lua, lines 125-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:_InnerSetPartWidgeInjuredtState]
SOLHealthBodyWidget.InnerSetPartWidgeInjuredtState = function(self, part, healthState)
  if DFHD_LUA ~= 1 then
    if healthState == ECharacterPartHealthState.Fine then
      if isvalid(self._healthPartWidgetMap_Injured[part]) and self._healthPartWidgetMap_Injured[part].BPSetType then
        self._healthPartWidgetMap_Injured[part]:BPSetType(1)
      end
    else
      if not self._healthPartWidgetMap_Injured[part] then
        self._healthPartWidgetMap_Injured[part] = self._cppIns:CreateInjuredSubUI(part)
      end
      if isvalid(self._healthPartWidgetMap_Injured[part]) and self._healthPartWidgetMap_Injured[part].BPSetType then
        self._healthPartWidgetMap_Injured[part]:BPSetType(0)
      end
    end
  end
end

-- Original source @SOLHealthBodyWidget.lua, lines 143-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:SetLineState]
SOLHealthBodyWidget.SetLineState = function(self, part, healthState)
  if DFHD_LUA ~= 1 and isvalid(self._cppIns) and self._cppIns.SetLine then
    if healthState ~= ECharacterPartHealthState.Fine then
      if Module.SOLHealthSystem.Field.curWantUsePart == part then
        self._cppIns:SetLine(part, 2)
      else
        self._cppIns:SetLine(part, 1)
      end
    else
      self._cppIns:SetLine(part, 0)
    end
  end
end

-- Original source @SOLHealthBodyWidget.lua, lines 162-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthBodyWidget][string:UpdateArmorImgs]
SOLHealthBodyWidget.UpdateArmorImgs = function(self)
  if isvalid(Module.SOLHealthSystem.Field.equipCom) then
    local equipCom = Module.SOLHealthSystem.Field.equipCom
    local BreastPlate = Module.SOLHealthSystem.Field.cahceBreastPlate
    local HelmetInfo = Module.SOLHealthSystem.Field.cahceHelmetInfo
    if BreastPlate.ItemId > 0 then
      local protectName = string.lower(BreastPlate.ProtecetName)
      self._Protection_Thorax:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      local index = 0
      if protectName == "light" then
        index = 0
      elseif protectName == "mid" then
        index = 1
      elseif protectName == "heavy" then
        index = 2
      end
      local path = FLuaHelper.SoftObjectPtrToString(self._cppIns.BPImage:Get(index))
      self._Protection_Thorax:AsyncSetImagePath(path, true)
    else
      self._Protection_Thorax:SetVisibility(ESlateVisibility.Collapsed)
    end
    if HelmetInfo.ItemId > 0 then
      self._Protection_Head:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._Protection_Head:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

return SOLHealthBodyWidget
