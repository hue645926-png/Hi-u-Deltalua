-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate
-- Debug sources: @IVInsuranceTemplate.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVInsuranceTemplate = {}

-- Original source @IVInsuranceTemplate.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate][string:RefreshView].<upvalue:log>
IVInsuranceTemplate.RefreshView = function(...)
  loginfo("[IVInsuranceTemplate]", ...)
end

-- Original source @IVInsuranceTemplate.lua, lines 22-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate][string:Ctor]
IVInsuranceTemplate.Ctor = function(self)
  log("[xxww] IVInsuranceTemplate:Ctor")
  self._wtItemIcon = self:Wnd("wtItemIcon", UIWidgetBase)
  self._wtItemBg = self:Wnd("wtItemBg", UIWidgetBase)
  self._wtItemQuality = self:Wnd("wtItemQuality", UIWidgetBase)
  self._wtTopLeftIconText = self:Wnd("wtTopLeftIconText", IVTextIconComponent)
  self._wtBottomLeftIconText = self:Wnd("wtBottomLeftIconText", IVTextIconComponent)
  self._wtSlotCompDiscount = self:Wnd("WBP_SlotCompDiscount", UIWidgetBase)
  self:AddLuaEvent(Module.Insurance.Config.evtInsuranceItemSelected, self.RefreshSelectedView, self)
  self:_InitialSetupComponents()
end

-- Original source @IVInsuranceTemplate.lua, lines 40-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate][string:OnClicked]
IVInsuranceTemplate.OnClicked = function(self)
  log("IVInsuranceTemplate:OnClicked")
  if self.item then
    self._insuranceItem = Server.InsuranceServer:GetItem(self.item.gid)
    InsuranceLogic.SetBuyItemStatus(self._insuranceItem._gid, self._insuranceItem._matchId)
  end
  Module.Insurance:SelectedAndInvoke(self.item, true)
end

-- Original source @IVInsuranceTemplate.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate][string:BindClickCallback]
IVInsuranceTemplate.BindClickCallback = function(self, fClickCallbackIns)
  self._fClickCallbackIns = fClickCallbackIns
end

-- Original source @IVInsuranceTemplate.lua, lines 56-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate][string:RefreshSelectedView]
IVInsuranceTemplate.RefreshSelectedView = function(self, gid, matchId)
  local component = self:GetComponent(EComp.MultiSelectedBox)
  if component and self.item and gid == self.item.gid then
    component:RefreshComponent()
  end
end

-- Original source @IVInsuranceTemplate.lua, lines 63-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate][string:RefreshView]
IVInsuranceTemplate.RefreshView__L63_70 = function(self)
  log("IVInsuranceTemplate:RefreshView")
  self._insuranceItem = Server.InsuranceServer:GetItem(self.item.gid)
  Module.Insurance:SelectedAndInvoke(self.item, false)
  IVTemplateBase.RefreshView(self)
  self._wtSlotCompDiscount:Set_Text(tostring(self._insuranceItem._price.original_price.price), tostring(self._insuranceItem._price.selling_price.price))
end

-- Original source @IVInsuranceTemplate.lua, lines 72-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate][string:_InitDefaultInteractive]
IVInsuranceTemplate.InitDefaultInteractive = function(self)
end

-- Original source @IVInsuranceTemplate.lua, lines 75-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVInsuranceTemplate][string:_InitialSetupComponents]
IVInsuranceTemplate.InitialSetupComponents = function(self)
  self:RegisterComponent(EComp.ItemIcon, self._wtItemIcon)
  self:RegisterComponent(EComp.ItemBg, self._wtItemBg)
  self:RegisterComponent(EComp.ItemQuality, self._wtItemQuality)
  self:RegisterComponent(EComp.TopLeftIconText, self._wtTopLeftIconText)
  self:RegisterComponent(EComp.BottomLeftIconText, self._wtBottomLeftIconText)
  self:FindOrAdd(EComp.MultiSelectedBox, UIName2ID.IVCheckBoxComponent, EIVSlotPos.TopRight, EIVCompOrder.Order1)
  self:EnableComponent(EComp.MultiSelectedBox, true)
  self._wtTopLeftIconText:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Insurance)
  self._wtBottomLeftIconText:SetStyle(CommonWidgetConfig.EIVIconTextStyle.InsuranceNum)
end

return IVInsuranceTemplate
