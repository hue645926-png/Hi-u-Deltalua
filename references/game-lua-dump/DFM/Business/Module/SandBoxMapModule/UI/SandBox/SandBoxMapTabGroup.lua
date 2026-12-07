-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabGroup
-- Debug sources: @SandBoxMapTabGroup.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapTabGroup = {}

-- Original source @SandBoxMapTabGroup.lua, lines 9-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabGroup][string:Ctor]
SandBoxMapTabGroup.Ctor = function(self)
  if IsHD() then
    self._wtTabParent = self:Wnd("DFVerticalBox_26", UIWidgetBase)
  else
    self._wtTabParent = self:Wnd("DFVerticalBox_71", UIWidgetBase)
    self._wtTabLine = self:Wnd("DFImage_173", UIWidgetBase)
  end
end

-- Original source @SandBoxMapTabGroup.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabGroup][string:OnOpen]
SandBoxMapTabGroup.OnOpen = function(self)
  loginfo("[SandBoxMapTabGroup] OnOpen")
end

-- Original source @SandBoxMapTabGroup.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabGroup][string:OnClose]
SandBoxMapTabGroup.OnClose = function(self)
  loginfo("[SandBoxMapTabGroup] OnClose")
  Facade.UIManager:ClearSubUIByParent(self, self._wtTabParent)
end

-- Original source @SandBoxMapTabGroup.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabGroup][string:OnShow]
SandBoxMapTabGroup.OnShow = function(self)
  loginfo("[SandBoxMapTabGroup] OnShow")
end

-- Original source @SandBoxMapTabGroup.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabGroup][string:OnHide]
SandBoxMapTabGroup.OnHide = function(self)
  loginfo("[SandBoxMapTabGroup] OnHide")
end

-- Original source @SandBoxMapTabGroup.lua, lines 35-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabGroup][string:AddSubUI]
SandBoxMapTabGroup.AddSubUI = function(self, count)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtTabParent)
  local uiNameId = 0
  if IsHD() then
    uiNameId = UIName2ID.SandBoxMapTabView
  else
    uiNameId = UIName2ID.DFCommonTabV1
  end
  local itemList = {}
  for i = 1, count do
    local itemIns, instanceId = Facade.UIManager:AddSubUI(self, uiNameId, self._wtTabParent)
    local item = getfromweak(itemIns)
    if item then
      table.insert(itemList, item)
    end
  end
  return itemList
end

-- Original source @SandBoxMapTabGroup.lua, lines 54-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapTabGroup][string:ShowLine]
SandBoxMapTabGroup.ShowLine = function(self, bShow)
  if not IsHD() then
    if bShow then
      self._wtTabLine:SelfHitTestInvisible()
    else
      self._wtTabLine:Collapsed()
    end
  end
end

return SandBoxMapTabGroup
