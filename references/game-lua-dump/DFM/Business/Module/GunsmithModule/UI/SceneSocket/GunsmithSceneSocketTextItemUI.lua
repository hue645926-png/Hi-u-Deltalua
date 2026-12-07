-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI
-- Debug sources: @GunsmithSceneSocketTextItemUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSceneSocketTextItemUI = {}

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 12-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:Ctor]
GunsmithSceneSocketTextItemUI.Ctor = function(self)
  self._wtItemNameText = self:Wnd("DFTextBlock_22", UITextBlock)
  self._wtSocketNameText = self:Wnd("DFTextBlock_86", UITextBlock)
  self._wtWidgetLineStart = self:Wnd("wtWidgetLineStart", UIWidgetBase)
  self._wtWidgetLineEnd = self:Wnd("wtWidgetLineEnd", UIWidgetBase)
  self._socketUIData = nil
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:Destroy]
GunsmithSceneSocketTextItemUI.Destroy = function(self)
  self._socketUIData = nil
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 26-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:UpdateUI]
GunsmithSceneSocketTextItemUI.UpdateUI = function(self, uiData)
  self:_InternalUpdateUIData(uiData)
  if self._socketUIData == nil then
    self:SetActive(false)
    return
  end
  self:_InternalUpdateUI()
  self:SetActive(true)
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:GetLineStartPosition]
GunsmithSceneSocketTextItemUI.GetLineStartPosition = function(self)
  return self._wtWidgetLineStart:GetPosition()
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 46-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:GetSocketData]
GunsmithSceneSocketTextItemUI.GetSocketData = function(self)
  if self._socketUIData == nil then
    return nil
  end
  return self._socketUIData:GetSocketData()
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:_InternalUpdateUIData]
GunsmithSceneSocketTextItemUI.InternalUpdateUIData = function(self, data)
  self._socketUIData = data
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:_InternalUpdateUI]
GunsmithSceneSocketTextItemUI.InternalUpdateUI = function(self)
  self:_InternalUpdateItemNameUI()
  self:_InternalUpdateSockeNameUI()
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:_InternalUpdateItemNameUI]
GunsmithSceneSocketTextItemUI.InternalUpdateItemNameUI = function(self)
  local itemID = self._socketUIData:GetItemID()
  local name = ItemConfigTool.GetItemName(itemID)
  self._wtItemNameText:SetText(name)
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 68-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:_InternalUpdateSockeNameUI]
GunsmithSceneSocketTextItemUI.InternalUpdateSockeNameUI = function(self)
  local name = self._socketUIData:GetName()
  self._wtSocketNameText:SetText(name)
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:UpdateLineEndVisible]
GunsmithSceneSocketTextItemUI.UpdateLineEndVisible = function(self, bActive)
  self._wtWidgetLineEnd:SetActive(bActive)
end

-- Original source @GunsmithSceneSocketTextItemUI.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketTextItemUI][string:UpdateLineEndPosition]
GunsmithSceneSocketTextItemUI.UpdateLineEndPosition = function(self, position)
  self._wtWidgetLineEnd:SetPosition(position)
end

return GunsmithSceneSocketTextItemUI
