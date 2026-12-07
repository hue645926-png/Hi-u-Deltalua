-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemViewList_HD
-- Debug sources: @SOLHealthItemViewList_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthItemViewList_HD = {}

-- Original source @SOLHealthItemViewList_HD.lua, lines 15-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemViewList_HD][string:Ctor]
SOLHealthItemViewList_HD.Ctor = function(self)
  self:Event("OnMouseEnterEvent", self._OnMouseEnterEvent, self)
  self:Event("OnMouseLeaveEvent", self._OnMouseLeaveEvent, self)
  self._wtDFScrollGridBox = UIUtil.WndScrollGridBox(self, "wtDFScrollGridBox", self.OnGetItemCount, self.OnProcessItemWidget)
end

-- Original source @SOLHealthItemViewList_HD.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemViewList_HD][string:Refresh]
SOLHealthItemViewList_HD.Refresh = function(self)
  self._wtDFScrollGridBox:RefreshAllItems()
end

-- Original source @SOLHealthItemViewList_HD.lua, lines 29-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemViewList_HD][string:InitItems]
SOLHealthItemViewList_HD.InitItems = function(self, items)
  if items == nil then
    return
  end
  self.items = items
  if #items < 4 then
    self._wtDFScrollGridBox:SetColumn(#items)
  else
    self._wtDFScrollGridBox:SetColumn(4)
  end
  self._wtDFScrollGridBox:RefreshAllItems()
end

-- Original source @SOLHealthItemViewList_HD.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemViewList_HD][string:_OnMouseEnterEvent]
SOLHealthItemViewList_HD.OnMouseEnterEvent = function(self)
  loginfo("SOLHealthItemViewList_HD _OnMouseEnterEvent")
  Module.SOLHealthSystem.Field.bMouseEnterListView = true
end

-- Original source @SOLHealthItemViewList_HD.lua, lines 49-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemViewList_HD][string:_OnMouseLeaveEvent]
SOLHealthItemViewList_HD.OnMouseLeaveEvent = function(self)
  loginfo("SOLHealthItemViewList_HD _OnMouseLeaveEvent")
  local CurInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
  if CurInputType ~= EGPInputType.Gamepad then
    Module.SOLHealthSystem.Field.bMouseEnterListView = false
    if Module.SOLHealthSystem.Field.wtSOLHealthMainView then
      Module.SOLHealthSystem.Field.wtSOLHealthMainView:CloseHealthItemListView(self)
    end
  end
end

-- Original source @SOLHealthItemViewList_HD.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemViewList_HD][string:OnGetItemCount]
SOLHealthItemViewList_HD.OnGetItemCount = function(self)
  return #self.items
end

-- Original source @SOLHealthItemViewList_HD.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UIHD.SOLHealthItemViewList_HD][string:OnProcessItemWidget]
SOLHealthItemViewList_HD.OnProcessItemWidget = function(self, dataIdx, itemWidget)
  local item = self.items[dataIdx + 1]
  itemWidget:InitItem(item, nil, false)
end

return SOLHealthItemViewList_HD
