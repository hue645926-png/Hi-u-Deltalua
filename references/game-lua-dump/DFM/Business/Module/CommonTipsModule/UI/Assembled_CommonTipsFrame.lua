-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsFrame
-- Debug sources: @Assembled_CommonTipsFrame.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonTipsFrame = {}

-- Original source @Assembled_CommonTipsFrame.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsFrame][string:Ctor]
Assembled_CommonTipsFrame.Ctor = function(self)
  self._contentPanel = self:Wnd("_wtDescParentVB", UILightWidget)
  self._wtSizeBox = self:Wnd("DFSizeBox_111", UILightWidget)
end

-- Original source @Assembled_CommonTipsFrame.lua, lines 15-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsFrame][string:OnInitExtraData]
Assembled_CommonTipsFrame.OnInitExtraData = function(self, contents, maxDesiredWidth)
  self:_AddSubItem()
  if maxDesiredWidth then
    self._wtSizeBox:SetMaxDesiredWidth(maxDesiredWidth)
  end
  local typeId = 0
  for index, content in ipairs(contents) do
    local id = content.id
    if id == UIName2ID.Assembled_CommonMessageTips_V1 or id == UIName2ID.Assembled_CommonKeyTips_V2 then
      typeId = 1
    end
    if content.background then
      typeId = content.background
    end
    local uiSetting = UITable[id]
    if uiSetting then
      local uiIns = self:_AddSubItem(id, content.data)
      if uiIns then
        if uiIns.OnInitExtraData then
          uiIns:OnInitExtraData(content.data)
        end
        if uiIns and uiIns.SetIconLine then
          uiIns:SetIconLine(content.data, #contents ~= index)
        end
        if uiIns and uiIns.PlayUpdateAnim then
          uiIns:PlayUpdateAnim(content.data)
        end
      end
    end
  end
  self:SetType(typeId)
end

-- Original source @Assembled_CommonTipsFrame.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsFrame][string:GetSize]
Assembled_CommonTipsFrame.GetSize = function(self)
  return UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtSizeBox):GetSize()
end

-- Original source @Assembled_CommonTipsFrame.lua, lines 68-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsFrame][string:_AddSubItem]
Assembled_CommonTipsFrame.AddSubItem = function(self, uiNavId, data)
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

-- Original source @Assembled_CommonTipsFrame.lua, lines 111-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonTipsFrame][string:OnClose]
Assembled_CommonTipsFrame.OnClose = function(self)
  self._index = nil
  self._map = nil
  Facade.UIManager:ClearSubUIByParent(self, self._contentPanel)
end

return Assembled_CommonTipsFrame
