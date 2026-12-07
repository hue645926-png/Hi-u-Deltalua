-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem
-- Debug sources: @CharacterBuffItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CharacterBuffItem = {}

-- Original source @CharacterBuffItem.lua, lines 13-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:Ctor]
CharacterBuffItem.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  self._wtBuffIcon = cppIns.wtBuffIcon
  self._wtBuffNumTxt = cppIns.wtBuffNumTxt
  self._wtBuffBroader = cppIns.wtBuffBroader
  self._BpBuffImageBgPath = cppIns.BpBuffImageBg
  self._cacheWidgetBuffId = 0
  self._wtSizeBox_0 = cppIns.SizeBox_0
end

-- Original source @CharacterBuffItem.lua, lines 24-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:_CreateHoverInHD]
CharacterBuffItem.CreateHoverInHD = function(self)
  if IsHD() then
    local commonHoverWidget = UWidgetBlueprintLibrary.Create(self, self.HoverBPClass, nil)
    local slot = self:GetSlotByPos(CommonWidgetConfig.EIVSlotPos.StateLayer)
    local container = slot:GetContent()
    if not container then
      local dfCanvasPanel = UDFCanvasPanel()
      slot:AddChild(dfCanvasPanel)
      UIUtil.AddWidgetToParent_Full(commonHoverWidget, dfCanvasPanel)
    end
  end
end

-- Original source @CharacterBuffItem.lua, lines 40-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:BindBuffData]
CharacterBuffItem.BindBuffData = function(self, buffData, num, character)
  self.buffStartTime = buffData.StartTime
  self.buffEndTime = buffData.EndTime
  self.bPause = buffData.IsPaused
  self.totalTime = self.buffEndTime - self.buffStartTime
  self.bValid = true
  local buffRow = ItemConfigTool.GetBuffById(buffData.BuffID)
  self._cppIns:BindBuffData(buffData, num, character)
end

-- Original source @CharacterBuffItem.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:Hide]
CharacterBuffItem.Hide = function(self)
  self.bValid = false
  self._cppIns:Hide()
end

-- Original source @CharacterBuffItem.lua, lines 59-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:BindDataForTableRow]
CharacterBuffItem.BindDataForTableRow = function(self, buffRow, num)
  local viewData = FCommonBuffItemDataView()
  viewData.Num = num
  viewData.BuffStartTime = 0
  viewData.BuffTotalTime = 0
  self._cppIns:SetBuffData(viewData)
end

-- Original source @CharacterBuffItem.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:GetUWidget]
CharacterBuffItem.GetUWidget = function(self)
  return self._cppIns
end

-- Original source @CharacterBuffItem.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:Tick]
CharacterBuffItem.Tick = function(self, detailTime)
end

-- Original source @CharacterBuffItem.lua, lines 75-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:BindOnPressFun]
CharacterBuffItem.BindOnPressFun = function(self, onPressFun)
  self._onPressFun = onPressFun
  self._wtPressArea:SetVisibility(ESlateVisibility.Visible)
end

-- Original source @CharacterBuffItem.lua, lines 81-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.CharacterBuffItem][string:SetSize]
CharacterBuffItem.SetSize = function(self, x, y)
  if self._wtSizeBox_0 then
    self._wtSizeBox_0:SetWidthOverride(x)
    self._wtSizeBox_0:SetHeightOverride(y)
  end
end

return CharacterBuffItem
