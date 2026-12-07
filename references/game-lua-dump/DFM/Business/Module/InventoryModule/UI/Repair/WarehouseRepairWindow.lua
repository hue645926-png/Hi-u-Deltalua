-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow
-- Debug sources: @WarehouseRepairWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseRepairWindow = {}

-- Original source @WarehouseRepairWindow.lua, lines 26-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:Ctor]
WarehouseRepairWindow.Ctor = function(self)
  self._wtRootWindow = self:Wnd("wtRootWindow", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtRootWindow:BindCloseCallBack(fCallbackIns)
  self._wtItemIcon = self:Wnd("wtItemIconBp", UIWidgetBase):Wnd("wtMainIcon", UIImage)
  self._wtQualityIcon = self:Wnd("wtQualityIcon", UIImage)
  self._wtItemName = self:Wnd("wNameLabel", UITextBlock)
  self._wtLevelText = self:Wnd("wRicochetText", UITextBlock)
  self._wtArmorDurableText = self:Wnd("wCurDurableText", UITextBlock)
  self._wtArmorDurableTextMax = self:Wnd("wMaxDurableText", UITextBlock)
  self._wtArmorProcess = self:Wnd("wProcess3", UIWidgetBase)
  self._wtRepairBtn = self:Wnd("wtRepairBtn", DFCommonButtonOnly)
  self._wtRepairBtn:Event("OnClicked", self._OnRepairButtonClick, self)
  self._bCurrencyEnough = true
  self._fRepairSuccessCallback = nil
end

-- Original source @WarehouseRepairWindow.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:OnInitExtraData]
WarehouseRepairWindow.OnInitExtraData = function(self, item)
  self._item = item
end

-- Original source @WarehouseRepairWindow.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:OnOpen]
WarehouseRepairWindow.OnOpen = function(self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtChangeSeletItem, self.RepairBtnTypeChange, self)
end

-- Original source @WarehouseRepairWindow.lua, lines 60-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:OnShowBegin]
WarehouseRepairWindow.OnShowBegin = function(self)
  self:InitItem()
  Module.Inventory.Config.Events.evtRepairWindowShowBegin:Invoke()
  if IsHD() then
    self:_RegisterNavGroup()
    self:_InitShortCuts()
  end
end

-- Original source @WarehouseRepairWindow.lua, lines 72-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:OnHideBegin]
WarehouseRepairWindow.OnHideBegin = function(self)
  Module.Inventory.Config.Events.evtRepairWindowHideBegin:Invoke()
  if IsHD() then
    self:_RemoveNavGroup()
    self:_RemoveShortCuts()
  end
end

-- Original source @WarehouseRepairWindow.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:OnShow]
WarehouseRepairWindow.OnShow = function(self)
  self:InitItem()
end

-- Original source @WarehouseRepairWindow.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:OnClose]
WarehouseRepairWindow.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @WarehouseRepairWindow.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:InitItem]
WarehouseRepairWindow.InitItem = function(self)
  self:_SetItemInfo()
  self:_InitRepairItem()
end

-- Original source @WarehouseRepairWindow.lua, lines 99-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:RepairBtnTypeChange]
WarehouseRepairWindow.RepairBtnTypeChange = function(self, repairType, repairCost, isLock)
  self.repairType = repairType
  self.repairCost = repairCost
  self.isLock = isLock
  self:OnRefreshBtnStyle(isLock, repairCost)
end

-- Original source @WarehouseRepairWindow.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:BindRepairCallBack]
WarehouseRepairWindow.BindRepairCallBack = function(self, fRepairCallBack)
  self._fRepairSuccessCallback = fRepairCallBack
end

-- Original source @WarehouseRepairWindow.lua, lines 191-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:_OnRepairButtonClick]
WarehouseRepairWindow.OnRepairButtonClick = function(self)
  local currencyNum = ItemOperaTool.CheckRunSolChallengeMode() and Server.InventoryServer:GetPlayerCurrencyNum(ECurrencyClientType.SOLChallengeCoin) or Server.InventoryServer:GetPlayerCurrencyNum()
  logerror("luadebug hotfix: currencyNum = ", currencyNum)
  if self.isLock then
    local function fOnConfirmCallbackIns()
      Module.BlackSite:Jump(EBlackSiteDeviceName2Id.ShootingRange, true)
      
      Facade.UIManager:CloseUI(self)
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.Inventory.Config.Loc.GoToBlackSite, fOnConfirmCallbackIns, nil, Module.Inventory.Config.Loc.InvSellCancelText, Module.BlackSite.Config.Loc.BlackSiteGoToSee)
    return
  elseif currencyNum < self.repairCost then
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughGoldForExchange)
    Module.Inventory.Config.Events.evtRepairWindowRepairFailedByNoEnoughCurrency:Invoke(self._item)
    return
  end
  Module.Inventory.Config.Events.evtRepairWindowRepairBtnClick:Invoke(self._item)
  Server.InventoryServer:DoRepairItem(self._item, self.repairType, self._fRepairSuccessCallback)
  Facade.UIManager:CloseUI(self)
end

-- Original source @WarehouseRepairWindow.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:_OnCloseBtnClick]
WarehouseRepairWindow.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @WarehouseRepairWindow.lua, lines 220-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:OnNavBack]
WarehouseRepairWindow.OnNavBack = function(self)
  self:_OnCloseBtnClick()
  return true
end

-- Original source @WarehouseRepairWindow.lua, lines 226-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:_SetItemInfo]
WarehouseRepairWindow.SetItemInfo = function(self)
  local equipmentFeature = self._item and self._item:GetFeature(EFeatureType.Equipment)
  RuntimeIconTool.SetItemIcon(self._item, self._wtItemIcon)
  self:BpSetQuality(self._item.quality - 1)
  self._wtQualityIcon:SetColorAndOpacity(ItemConfigTool.GetItemQualityLinearColor(self._item.quality))
  self._wtItemName:SetText(self._item.name)
  self._wtLevelText:SetText(string.format(Module.ItemDetail.Config.Loc.levelText, equipmentFeature.ArmorLevel))
  self._wtArmorDurableText:SetText(equipmentFeature.curDurability)
  self._wtArmorDurableTextMax:SetText("/" .. equipmentFeature.maxDurability)
  local progressBar = self._wtArmorProcess:Wnd("wProgressBar", UIProgressBar)
  progressBar:SetPercent(equipmentFeature.curDurability / equipmentFeature.maxDurability)
  if equipmentFeature.curDurability <= MathUtil.GetRoundingNum(equipmentFeature.maxDurability / 3) then
    self._wtArmorDurableText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
    progressBar:SetFillColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
  else
    self._wtArmorDurableText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
    progressBar:SetFillColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White(50%)"))
  end
end

-- Original source @WarehouseRepairWindow.lua, lines 252-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:_InitRepairItem]
WarehouseRepairWindow.InitRepairItem = function(self)
  self._wtPrimaryPanel = self:Wnd("wtPrimaryPanel", WarehouseRepairWindowItem)
  self._wtPrimaryPanel:InitWindowItem(self._item, InventoryConfig.ERepairLevel.PrimaryRepair)
  self._wtIntermediatePanel = self:Wnd("wtIntermediatePanel", WarehouseRepairWindowItem)
  self._wtIntermediatePanel:InitWindowItem(self._item, InventoryConfig.ERepairLevel.MiddleRepair)
  self._wtAdvancedPanel = self:Wnd("wtAdvancedPanel", WarehouseRepairWindowItem)
  self._wtAdvancedPanel:InitWindowItem(self._item, InventoryConfig.ERepairLevel.AdvancedRepair)
end

-- Original source @WarehouseRepairWindow.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:SetDefaultState]
WarehouseRepairWindow.SetDefaultState = function(self)
end

-- Original source @WarehouseRepairWindow.lua, lines 266-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:OnRefreshBtnStyle]
WarehouseRepairWindow.OnRefreshBtnStyle = function(self, isLock, repairCost)
  local btnText = Module.Inventory.Config.Loc.RepairText
  local isMiddleRepairType = self.repairType == Module.Inventory.Config.ERepairLevel.MiddleRepair
  btnText = isMiddleRepairType and Module.BlackSite.Config.Loc.BlackSiteGoToUnlock or btnText
  if isLock then
    local bEnalbe = isMiddleRepairType
    if ItemOperaTool.CheckRunSolChallengeMode() then
      bEnalbe = false
      btnText = Module.Inventory.Config.Loc.RepairText
    end
    self._wtRepairBtn:SetMainTitle(btnText)
    self._wtRepairBtn:SetIsEnabledStyle(bEnalbe)
    return
  end
  local cost = repairCost and math.ceil(repairCost)
  local costStr = MathUtil.GetNumberFormatStr(cost)
  local playerCurrency = ItemOperaTool.CheckRunSolChallengeMode() and Server.InventoryServer:GetPlayerCurrencyNum(ECurrencyClientType.SOLChallengeCoin) or Server.InventoryServer:GetPlayerCurrencyNum()
  local costCurrencyType = ItemOperaTool.CheckRunSolChallengeMode() and "<dfmrichtext type=\"img\" width=\"40\" height=\"40\" id=\"RichImage_SOLChallengeIcon\"/><dfmrichtext type=\"css\" color=\"%s\">%s</>" or InventoryConfig.Loc.EquipmentRepairCost
  if repairCost < playerCurrency then
    self._wtRepairBtn:SetMainTitle(string.format(costCurrencyType, "#0FF796CC", costStr))
  else
    self._wtRepairBtn:SetMainTitle(string.format(costCurrencyType, "#ff0000", costStr))
  end
  self._wtRepairBtn:SetIsEnabledStyle(true)
end

-- Original source @WarehouseRepairWindow.lua, lines 295-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:_RegisterNavGroup]
WarehouseRepairWindow.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  local _wtBaseCanvasPanel = self:Wnd("CanvasPanel_58", UIWidgetBase)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(_wtBaseCanvasPanel, self, "Hittest")
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(self._wtPrimaryPanel)
      self._NavGroup:AddNavWidgetToArray(self._wtIntermediatePanel)
      self._NavGroup:AddNavWidgetToArray(self._wtAdvancedPanel)
      self._NavGroup:MarkIsStackControlGroup()
      self._NavGroup:SetAutoUseRootGeometrySize(false)
      self._NavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.OnlyDPadClick)
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  end
end

-- Original source @WarehouseRepairWindow.lua, lines 316-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:_RemoveNavGroup]
WarehouseRepairWindow.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @WarehouseRepairWindow.lua, lines 327-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:_InitShortCuts]
WarehouseRepairWindow.InitShortCuts = function(self)
  if not IsHD() then
    return
  end
  self._RepairItemShortCut = self:AddInputActionBinding("Assembly_Repair", EInputEvent.IE_Pressed, self._OnRepairButtonClick, self, EDisplayInputActionPriority.UI_Pop)
  self._wtRepairBtn:SetDisplayInputAction("Assembly_Repair", true, nil, true)
end

-- Original source @WarehouseRepairWindow.lua, lines 341-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Repair.WarehouseRepairWindow][string:_RemoveShortCuts]
WarehouseRepairWindow.RemoveShortCuts = function(self)
  if not IsHD() then
    return
  end
  if self._RepairItemShortCut then
    self:RemoveInputActionBinding(self._RepairItemShortCut)
    self._RepairItemShortCut = nil
  end
end

return WarehouseRepairWindow
