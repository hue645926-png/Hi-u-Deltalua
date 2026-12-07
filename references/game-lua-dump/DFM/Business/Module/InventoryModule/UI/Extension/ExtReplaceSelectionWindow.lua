-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow
-- Debug sources: @ExtReplaceSelectionWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExtReplaceSelectionWindow = {}

-- Original source @ExtReplaceSelectionWindow.lua, lines 18-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:Ctor]
ExtReplaceSelectionWindow.Ctor = function(self)
  self._extItem2Replace = nil
  self._wtMainScrollBox = self:Wnd("wtMainScrollBox", UIScrollBox)
  self._wtBgMaskBtn = self:Wnd("wtBgMaskBtn", UIButton)
  self._wtBgMaskBtn:Event("OnClicked", self._OnBgMaskBtnClicked, self)
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:OnHide]
ExtReplaceSelectionWindow.OnHide = function(self)
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 44-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:InitDepositList]
ExtReplaceSelectionWindow.InitDepositList = function(self, extItem2Replace)
  self._extItem2Replace = extItem2Replace
  self._wtMainScrollBox:ClearChildren()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local targetDepositNum = curDepositNum + availableDepositNum
  for i = 1, targetDepositNum do
    Facade.LuaFramingManager:RegisterFrameTask(self.AddDepositList, self, {i, curDepositNum})
  end
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 56-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:AddDepositList]
ExtReplaceSelectionWindow.AddDepositList = function(self, i, curDepositNum)
  local newCellWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseDepositTab, self._wtMainScrollBox)
  local newCell = getfromweak(newCellWeakIns)
  if newCell then
    newCell:InitDepositTab(i)
    if i ~= 1 and i <= curDepositNum then
      newCell:SetCppValue("Replacement", true)
      newCell:SetReplacement()
      newCell:BindBtnCallback(self._OnCellMainBtnClicked, self)
      newCell:SetCppValue("bPreciseClick", true)
      local refExtItem = Server.InventoryServer:GetExtItemByIndex(i)
      if InventoryLogic.CheckExtItemReplacable(self._extItem2Replace, refExtItem) then
        newCell:ShowValidHighlight()
      else
        newCell:ShowInvalidHighlight()
      end
    end
  end
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:RefreshView]
ExtReplaceSelectionWindow.RefreshView = function(self, extItem2Replace)
  self:OnInitExtraData(extItem2Replace)
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 86-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:MarkAsOpen]
ExtReplaceSelectionWindow.MarkAsOpen = function(self, bOpenPanel, extItem2Replace)
  if bOpenPanel then
    self:InitDepositList(extItem2Replace)
    self:SelfHitTestInvisible()
    Module.CommonBar:BindBackHandler(self._OnTopBarBackBtnClicked, self)
  else
    self:HitTestInvisible()
    Module.CommonBar:BindBackHandler(nil, nil)
  end
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:_OnCloseBtnClicked]
ExtReplaceSelectionWindow.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 112-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:_OnCellMainBtnClicked]
ExtReplaceSelectionWindow.OnCellMainBtnClicked = function(self, index)
  local extSlot = Server.InventoryServer:GetExtSlotByIndex(index)
  InventoryLogic.StartExtItemReplacementInvalidation(self._extItem2Replace, extSlot, true)
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:_OnTopBarBackBtnClicked]
ExtReplaceSelectionWindow.OnTopBarBackBtnClicked = function(self)
  Module.Inventory.Config.Events.evtEnterReplaceExtPanel:Invoke(false)
end

-- Original source @ExtReplaceSelectionWindow.lua, lines 122-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceSelectionWindow][string:OnNavBack]
ExtReplaceSelectionWindow.OnNavBack = function(self)
  Module.Inventory.Config.Events.evtEnterReplaceExtPanel:Invoke(false)
  return true
end

return ExtReplaceSelectionWindow
