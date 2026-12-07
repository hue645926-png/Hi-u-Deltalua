-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate
-- Debug sources: @IVCommonBlankItemTemplate.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVCommonBlankItemTemplate = {}

-- Original source @IVCommonBlankItemTemplate.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:OnClickedR].<upvalue:log>
IVCommonBlankItemTemplate.OnClickedR = function(...)
  loginfo("[IVCommonBlankItemTemplate]", ...)
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 26-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:Ctor]
IVCommonBlankItemTemplate.Ctor = function(self)
  self.inSpaceIndex = 0
  self.inSpaceX = 0
  self.inSpaceY = 0
  self.bIsBlankItem = true
  self.ownerItemSlot = {}
  self.ownerItemSlotView = {}
  self:SetCppValue("bHandleClickMid", true)
  self:SetCppValue("bHandleClickR", true)
  self:SetCppValue("bHandleHover", false)
  self:Event("OnFocusReceivedEvent", self._OnFocusReceived, self)
  self:Event("OnFocusLostEvent", self._OnFocusLost, self)
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 47-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:Init]
IVCommonBlankItemTemplate.Init = function(self, itemSlot, spaceIndex, x, y, itemSlotView, bShownMask)
  self.inSpaceIndex = spaceIndex
  self.inSpaceX = x
  self.inSpaceY = y
  self.ownerItemSlot = itemSlot
  self.ownerItemSlotView = itemSlotView
  self:UpdateVisibility(bShownMask)
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 71-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:ResetItemInfo]
IVCommonBlankItemTemplate.ResetItemInfo = function(self)
  self.inSpaceIndex = 0
  self.inSpaceX = 0
  self.inSpaceY = 0
  self.ownerItemSlot = {}
  self.ownerItemSlotView = {}
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 79-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:UpdateVisibility]
IVCommonBlankItemTemplate.UpdateVisibility = function(self, bForceCollapsed)
  if self.ownerItemSlot.GetSpacesNum ~= nil then
    local targetLoc = ItemLocation:NewIns()
    targetLoc:Init(self.ownerItemSlot, self.inSpaceX, self.inSpaceY, 1, 1, self.inSpaceIndex)
    targetLoc:SetRotation(true)
    if bForceCollapsed == true then
      self:SetVisibility(ESlateVisibility.Collapsed)
    else
      self:SetVisibility(ESlateVisibility.Visible)
    end
  end
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 115-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:OnClicked]
IVCommonBlankItemTemplate.OnClicked = function(self)
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:OnClickedR]
IVCommonBlankItemTemplate.OnClickedR__L118_120 = function(self)
  log("On Clicked Right")
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:OnClickedMid]
IVCommonBlankItemTemplate.OnClickedMid = function(self, InGeometry, InMouseEvent)
  log("On Clicked Mid")
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 126-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:OnShow]
IVCommonBlankItemTemplate.OnShow = function(self)
  if Module.CommonWidget:GetDebugBlankItemEnabled() and self.ShowDebug then
    self:ShowDebug()
  end
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:OnClose]
IVCommonBlankItemTemplate.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 136-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:_OnFocusReceived]
IVCommonBlankItemTemplate.OnFocusReceived = function(self)
  if not IsHD() then
    return
  end
  InventoryNavManager.SetCurrentFocusItemView(self)
  loginfo("---InventoryNavManager:Set Start Item as: ", self._debugName, "---")
  if not Module.CommonWidget:IsInSwapingItem() then
    Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility:Invoke(false)
    InventoryNavManager.FocusToDefaultFocusPoint()
  end
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:_OnFocusLost]
IVCommonBlankItemTemplate.OnFocusLost = function(self)
  if not IsHD() then
    return
  end
  InventoryNavManager.SetCurrentFocusItemView(nil)
  loginfo("---InventoryNavManager:Set Start Item as:  nil (BlankItem Focus Lost) ---")
end

-- Original source @IVCommonBlankItemTemplate.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.IVCommonBlankItemTemplate][string:GetTipsAnchor]
IVCommonBlankItemTemplate.GetTipsAnchor = function(self)
  return self._wtDFTipsAnchor
end

return IVCommonBlankItemTemplate
