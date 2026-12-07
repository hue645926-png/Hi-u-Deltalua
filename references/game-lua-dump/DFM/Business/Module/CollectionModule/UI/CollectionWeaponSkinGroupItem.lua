-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem
-- Debug sources: @CollectionWeaponSkinGroupItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionWeaponSkinGroupItem = {}

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 10-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:Ctor]
CollectionWeaponSkinGroupItem.Ctor = function(self)
  self._wtTitleTxt = self:Wnd("wtTitleTxt", UITextBlock)
  self._wtSplitLine = self:Wnd("wtSplitLine", UIWidgetBase)
  self._wtWeaponSkinBox = self:Wnd("wtWeaponSkinBox", UIWidgetBase)
  self._wtExtraPanel = self:Wnd("wtExtraPanel", UIWidgetBase)
  self._wtExtraTxt = self:Wnd("wtExtraTxt", UITextBlock)
end

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:OnOpen]
CollectionWeaponSkinGroupItem.OnOpen = function(self)
  self._instanceIds = {}
end

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:OnClose]
CollectionWeaponSkinGroupItem.OnClose = function(self)
  self._instanceIds = nil
  Facade.UIManager:ClearSubUIByParent(self, self._wtWeaponSkinBox)
end

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 27-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:SetTitle]
CollectionWeaponSkinGroupItem.SetTitle = function(self, title)
  if not hasdestroy(self._wtTitleTxt) then
    if title and not string.isempty(title) then
      self._wtTitleTxt:SelfHitTestInvisible()
      self._wtTitleTxt:SetText(title)
    else
      self._wtTitleTxt:Collapsed()
    end
  end
end

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:EnableSplitLine]
CollectionWeaponSkinGroupItem.EnableSplitLine = function(self, bEnable)
  if bEnable then
    self._wtSplitLine:Visible()
  else
    self._wtSplitLine:Collapsed()
  end
end

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 46-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:SetExtraHint]
CollectionWeaponSkinGroupItem.SetExtraHint = function(self, hintTxt, bShow)
  if not hasdestroy(self._wtExtraTxt) then
    if bShow and hintTxt and not string.isempty(hintTxt) then
      self._wtExtraPanel:SelfHitTestInvisible()
      self._wtExtraTxt:SetText(hintTxt)
    else
      self._wtExtraPanel:Collapsed()
    end
  end
end

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 57-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:CreateItemWidgetByIndex]
CollectionWeaponSkinGroupItem.CreateItemWidgetByIndex = function(self, index)
  local itemWidget = self:GetItemWidgetByIndex(index)
  if itemWidget then
    return itemWidget
  elseif not hasdestroy(self._wtWeaponSkinBox) then
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonItemTemplate, self._wtWeaponSkinBox)
    itemWidget = getfromweak(weakUIIns)
    if not hasdestroy(itemWidget) then
      table.insert(self._instanceIds, instanceId)
      return itemWidget
    end
  end
  return nil
end

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:ClearItemWidgets]
CollectionWeaponSkinGroupItem.ClearItemWidgets = function(self)
  self._instanceIds = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWeaponSkinBox)
end

-- Original source @CollectionWeaponSkinGroupItem.lua, lines 79-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionWeaponSkinGroupItem][string:GetItemWidgetByIndex]
CollectionWeaponSkinGroupItem.GetItemWidgetByIndex = function(self, index)
  if self._instanceIds[index] then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.IVCommonItemTemplate, self._instanceIds[index])
    local itemWidget = getfromweak(weakUIIns)
    if not hasdestroy(itemWidget) then
      return itemWidget
    end
  end
  return nil
end

return CollectionWeaponSkinGroupItem
