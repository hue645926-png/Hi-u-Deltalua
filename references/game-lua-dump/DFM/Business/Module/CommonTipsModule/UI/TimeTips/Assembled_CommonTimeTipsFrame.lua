-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeTipsFrame
-- Debug sources: @Assembled_CommonTimeTipsFrame.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonTimeTipsFrame = {}

-- Original source @Assembled_CommonTimeTipsFrame.lua, lines 9-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeTipsFrame][string:Ctor]
Assembled_CommonTimeTipsFrame.Ctor = function(self)
  self._contentPanel = self:Wnd("_wtDescParentVB", UILightWidget)
  self._wtSizeBox = self:Wnd("DFSizeBox_111", UILightWidget)
end

-- Original source @Assembled_CommonTimeTipsFrame.lua, lines 14-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeTipsFrame][string:OnInitExtraData]
Assembled_CommonTimeTipsFrame.OnInitExtraData = function(self, contents, maxDesiredWidth)
  self._list = {}
  if maxDesiredWidth then
    self._wtSizeBox:SetMaxDesiredWidth(maxDesiredWidth)
  end
  self:_AddSubItem()
  local uiNavId = UIName2ID.Assembled_CommonTimeMessageTips
  for index, content in ipairs(contents) do
    uiNavId = content.id or uiNavId
    local uiSetting = UITable[uiNavId]
    if uiSetting and next(uiSetting) then
      local uiIns = self:_AddSubItem(uiNavId, content.data)
      if uiIns then
        if uiIns.SetContent and content then
          uiIns:SetContent(content.data)
        end
        self._list[index] = uiIns
      end
    end
  end
  self:SetType(0)
end

-- Original source @Assembled_CommonTimeTipsFrame.lua, lines 39-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeTipsFrame][string:UpdateTips]
Assembled_CommonTimeTipsFrame.UpdateTips = function(self, contents)
  if self._list and contents then
    local maxIndex = 0
    for index, content in ipairs(contents or {}) do
      local ui = self._list[index]
      if ui and ui.SetContent and content then
        maxIndex = index
        ui:SetContent(content.data)
      end
    end
    for key, ui in pairs(self._list or {}) do
      if ui and ui.SetVisibility and key > maxIndex then
        ui:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
  end
end

-- Original source @Assembled_CommonTimeTipsFrame.lua, lines 60-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeTipsFrame][string:_AddSubItem]
Assembled_CommonTimeTipsFrame.AddSubItem = function(self, uiNavId, data)
  if self._map == nil then
    self._map = {}
  end
  if self._index == nil then
    self._index = 0
  end
  if uiNavId then
    for index, value in ipairs(self._map or {}) do
      if value and index > self._index and value.uiNavId == uiNavId and value.uiIns and value.uiIns.SetVisibility then
        value.uiIns:SetVisibility(ESlateVisibility.HitTestSelfOnly)
        self._index = index
        return value.uiIns
      end
    end
    local uiIns, instanceID = Facade.UIManager:AddSubUI(self, uiNavId, self._contentPanel, nil, data)
    if uiIns then
      local btn = getfromweak(uiIns)
      if btn then
        table.insert(self._map, {uiNavId = uiNavId, uiIns = btn})
        self._index = #self._map
        return btn
      end
    end
  else
    self._index = nil
    for index, value in ipairs(self._map or {}) do
      if value and value.uiIns and value.uiIns.SetVisibility then
        value.uiIns:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
  end
end

-- Original source @Assembled_CommonTimeTipsFrame.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeTipsFrame][string:GetSize]
Assembled_CommonTimeTipsFrame.GetSize = function(self)
  return UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtSizeBox):GetSize()
end

-- Original source @Assembled_CommonTimeTipsFrame.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.TimeTips.Assembled_CommonTimeTipsFrame][string:OnClose]
Assembled_CommonTimeTipsFrame.OnClose = function(self)
  self._index = nil
  self._list = nil
  self._map = nil
  Facade.UIManager:ClearSubUIByParent(self, self._contentPanel)
end

return Assembled_CommonTimeTipsFrame
