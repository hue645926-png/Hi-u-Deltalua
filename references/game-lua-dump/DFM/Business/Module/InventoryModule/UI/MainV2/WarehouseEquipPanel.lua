-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel
-- Debug sources: @WarehouseEquipPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseEquipPanel = {}

-- Original source @WarehouseEquipPanel.lua, lines 38-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:Ctor]
WarehouseEquipPanel.Ctor = function(self)
  self._bSkipNextMainScrollCallback = false
  self._allitemviews = {}
  self._bAddItemview = false
  self._bHideKeyManagePanel = false
  self._mapSlotType2EquipViews = {}
  self._mapSlotType2ContainerViews = {}
  self._mapEquipSlotViews = {}
  self._wtMainCanvas = self:Wnd("wtMainCanvas", UIWidgetBase)
  self._wtMainScrollBox = self:Wnd("wtMainScrollBox", UIScrollBox)
  Module.Inventory:InitItemScrollBoxParams(self._wtMainScrollBox)
  self._wtMainScrollBox:Event("OnUserScrolled", self._OnMainScrolled, self)
  self._wtMainBox = self:Wnd("wtMainBox", UIWidgetBase)
  self._wtEquipSubPanel = self:Wnd("wtEquipSubPanel", UIWidgetBase)
  self._wtEquipRoot = self:Wnd("wtEquipRoot", UIWidgetBase)
  self._wtRentalTips = self:Wnd("WBP_EquipmentOnLoan", UIWidgetBase)
  self._wtRentalTipsText = self._wtRentalTips:Wnd("DFTextBlock_127", UITextBlock)
  self._wtRentalTipsText:SetText(Module.ArmedForce.Config.Loc.EquipmentRentalStr)
  self._wtRentalCancelBtn = self._wtRentalTips:Wnd("DFButton_124", UIButton)
  self._wtRentalCancelBtn:Event("OnClicked", self._OnRentalCancelBtnClicked, self)
  self._wtEquipValueWidget = self:Wnd("wtEquipValueWidget", UIWidgetBase)
  self._wtEquipValueTxt = self:Wnd("wtEquipValueTxt", UITextBlock)
  self._wtMaskImg = self:Wnd("Mask", UIImage)
  self._wtNavTabs = self:Wnd("wtDFSpecialTabV1GroupBoxList", DFSpecialTabV1GroupBoxList)
  self._wtEquipItemLoad = self:Wnd("WBP_WarehouseEquipItemLoad", UIWidgetBase)
  self._wtSafeBoxExpiredPanel = self:Wnd("WBP_SafeBoxExpiredTips", UIWidgetBase)
  if self._wtEquipItemLoad then
    self._wtTransferAllBtn = self._wtEquipItemLoad:Wnd("wtTransferAllBtn", DFCommonButtonOnly)
    self._wtTransferAllBtn:SetPreciseTap()
    if self._wtTransferAllBtn then
      self._wtTransferAllBtn:Event("OnClicked", self._OnTransferAllBtnClicked, self)
    end
  end
  self:_InitEquipmentSlotViews()
  self:_InitContainerSlotViews()
  self:InitSlotViews()
  self:_InitAutoScrollWidget()
end

-- Original source @WarehouseEquipPanel.lua, lines 87-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:InitSlotViews]
WarehouseEquipPanel.InitSlotViews = function(self)
  self._wtCHContainerView = self:Wnd("wtCHContainerView", WarehouseContainerPanel)
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer)
  self._mapSlotType2EquipViews[ESlotType.ChestHanging] = self._wtCHContainerView:GetEquipSlotView()
  self._mapSlotType2ContainerViews[ESlotType.ChestHangingContainer] = self._wtCHContainerView
  self._wtCHContainerView:BindScrollBox(self._wtMainScrollBox)
  self._wtPocketContainerView = self:Wnd("wtPocketContainerView", WarehouseContainerPanel)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket)
  self._mapSlotType2ContainerViews[ESlotType.Pocket] = self._wtPocketContainerView
  self._wtPocketContainerView:GetContainerSlotView():BindScrollBox(self._wtMainScrollBox)
  self._wtBagContainerView = self:Wnd("wtBagContainerView", WarehouseContainerPanel)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer)
  self._mapSlotType2EquipViews[ESlotType.Bag] = self._wtBagContainerView:GetEquipSlotView()
  self._mapSlotType2ContainerViews[ESlotType.BagContainer] = self._wtBagContainerView
  self._wtBagContainerView:BindScrollBox(self._wtMainScrollBox)
end

-- Original source @WarehouseEquipPanel.lua, lines 104-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:Destroy]
WarehouseEquipPanel.Destroy = function(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:Release()
    self._autoScrollWidget = nil
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 117-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:OnClose]
WarehouseEquipPanel.OnClose = function(self)
  if self._buttonDownHandle then
    UIUtil.RemoveScrollBoxClickStopScroll(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 124-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:OnShow]
WarehouseEquipPanel.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtUpdateItemCapacity, self._OnCapacityChanged, self)
  self:AddLuaEvent(InventoryConfig.Events.evtJumpToEquipPanel, self._JumpToEquipSubPanel, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEquipPanelNavChange, self._OnNavTavChanged, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEquipPanelNavDragEnter, self._OnNavTabDragEnter, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtWidgetIntoView, self._WidgetIntoView, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtNavTabHightLight, self._ShowTabHightLight, self)
  local leftWeaponSlot = self._mapSlotType2EquipViews[ESlotType.MainWeaponLeft]
  local rightWeaponSlot = self._mapSlotType2EquipViews[ESlotType.MainWeaponRight]
  Module.CommonWidget:RegisterWeaponSelection(leftWeaponSlot:GetMainItemView(), rightWeaponSlot:GetMainItemView())
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._CheckRentalStatus, self)
  self:_RefreshEquipValue()
  self:_RefreshView()
  self:_InitEquipPanelNavTabs()
  self:SetIsVis(true)
  self._autoScrollWidget:EnableComponent(true)
  self._buttonDownHandle = UIUtil.AddScrollBoxClickStopScroll(self._wtMainScrollBox, self)
end

-- Original source @WarehouseEquipPanel.lua, lines 149-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:OnHide]
WarehouseEquipPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
  Module.CommonWidget:UnregisterWeaponSelection()
  self._autoScrollWidget:EnableComponent(false)
  if self._buttonDownHandle then
    UIUtil.RemoveScrollBoxClickStopScroll(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 166-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:SetScrollEnable]
WarehouseEquipPanel.SetScrollEnable = function(self, bEnable)
  loginfo("WarehouseEquipPanel :SetScrollEnable -> ", bEnable and "true" or "false")
  self._bDisableScroll = not bEnable
  self._lockOffset = self._wtMainScrollBox:GetScrollOffset()
end

-- Original source @WarehouseEquipPanel.lua, lines 183-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:SetRentalState]
WarehouseEquipPanel.SetRentalState = function(self, bIsRental)
  if bIsRental then
    self._wtRentalTips:SelfHitTestInvisible()
    self._wtRentalTips:PlayAnimation(self._wtRentalTips.Anim_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self._wtRentalTips:Collapsed()
  end
  local slotGroup = bIsRental and ESlotGroup.MainRental or ESlotGroup.Player
  for slotType, equipSlotView in pairs(self._mapSlotType2EquipViews) do
    if Server.ArmedForceServer:IsRentalReferenceSlot(slotType) then
      if slotType ~= ESlotType.MeleeWeapon then
        equipSlotView:InitGroup(slotGroup)
      end
      equipSlotView:RefreshView()
    end
  end
  for slotType, containerSlotView in pairs(self._mapSlotType2ContainerViews) do
    if Server.ArmedForceServer:IsRentalReferenceSlot(slotType) then
      local invSlotView = containerSlotView:GetContainerSlotView()
      invSlotView:InitServerSlot(slotType, slotGroup)
      invSlotView:RefreshView()
      invSlotView:ShowMask(bIsRental)
    end
  end
  local allWarehouseContainerPanel = {
    self._wtCHContainerView,
    self._wtPocketContainerView,
    self._wtBagContainerView
  }
  for _, containerPanel in ipairs(allWarehouseContainerPanel) do
    local bindContainerSlot = containerPanel.bindContainerSlot
    if Server.ArmedForceServer:IsRentalReferenceSlot(bindContainerSlot.SlotType) then
      containerPanel:InitContainerSlot(bindContainerSlot.SlotType, slotGroup)
      containerPanel:RefreshView()
      local containerSlotView = containerPanel:GetContainerSlotView()
      if containerSlotView then
        containerSlotView:ShowMask(bIsRental)
      end
    end
  end
  self:_InitEquipPanelNavTabs()
end

-- Original source @WarehouseEquipPanel.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:PlayInAnim]
WarehouseEquipPanel.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.Ani_in)
end

-- Original source @WarehouseEquipPanel.lua, lines 231-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:ForceSetNavTabByIndex]
WarehouseEquipPanel.ForceSetNavTabByIndex = function(self, index)
  self._wtNavTabs:SetTabIndex(index - 1)
end

-- Original source @WarehouseEquipPanel.lua, lines 248-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:SetContainerNameBG]
WarehouseEquipPanel.SetContainerNameBG = function(self, type, style)
  if type == ESlotType.BagSpaceContainer then
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 255-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:GuideHighlightEquipPart]
WarehouseEquipPanel.GuideHighlightEquipPart = function(self)
  for slotType, equipView in pairs(self._mapSlotType2EquipViews) do
    local highlightView = equipView:GetHighlightView()
    if highlightView then
      highlightView:SelfHitTestInvisible()
      highlightView:PlayGuideHighlight(true)
    end
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 277-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:GuideStopHighlight]
WarehouseEquipPanel.GuideStopHighlight = function(self)
end

-- Original source @WarehouseEquipPanel.lua, lines 292-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:GuideMoveToBagPart]
WarehouseEquipPanel.GuideMoveToBagPart = function(self, speed, interval)
  speed = setdefault(speed, 0.05)
  interval = setdefault(interval, 0.01)
  local geometry = self._wtBagSubPanel:GetCachedGeometry()
  local localPos = geometry:GetLocalPositionAtCoordinates(LuaGlobalConst.TOP_LEFT_VECTOR)
  self._wtMainScrollBox:ScrollToOffsetWithParams(localPos.Y, speed, interval)
end

-- Original source @WarehouseEquipPanel.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:ShowMask]
WarehouseEquipPanel.ShowMask = function(self, bShow)
  self._wtMaskImg:Setvisibility(bShow and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
end

-- Original source @WarehouseEquipPanel.lua, lines 316-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_RefreshView]
WarehouseEquipPanel.RefreshView = function(self)
  self._wtCHContainerView:RefreshView()
  self._wtPocketContainerView:RefreshView()
  self._wtBagContainerView:RefreshView()
  self._wtSafeBoxSlotView:RefreshView()
  self:ShowSafeBoxExpiredPanel()
  self:_RefreshAllCapacity()
  self:_RefreshTransferBtn()
end

-- Original source @WarehouseEquipPanel.lua, lines 328-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_RefreshAllCapacity]
WarehouseEquipPanel.RefreshAllCapacity = function(self)
  self:_RefreshCapacity(ESlotType.BagSpaceContainer)
  self:_RefreshCapacity(ESlotType.SafeBoxContainer)
end

-- Original source @WarehouseEquipPanel.lua, lines 333-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_RefreshCapacity]
WarehouseEquipPanel.RefreshCapacity = function(self, containerSlotType)
  local targetSlotView = self._mapSlotType2ContainerViews[containerSlotType]
  if targetSlotView and containerSlotType ~= ESlotType.KeyChainContainer then
    targetSlotView:RefreshCapacity()
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 342-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_RefreshTransferBtn]
WarehouseEquipPanel.RefreshTransferBtn = function(self)
  local bTransferAllow = true
  local items2Transfer = self:_GetItems2Transfer()
  if #items2Transfer == 0 then
    bTransferAllow = false
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 359-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_RefreshContainerStatus].<upvalue:fCheckContainerShouldShow>
WarehouseEquipPanel.RefreshContainerStatus = function(type, panel, name)
  local bagSlot = Server.InventoryServer:GetSlot(type)
  local bHasBag = bagSlot:GetEquipItem()
  if bHasBag then
    panel:SelfHitTestInvisible()
    if name then
      local slotName = Module.Inventory.Config.SlotNameMapping[type]
      if bHasBag:CheckIsTeammateBind() then
        name:SetText(string.format(Module.Inventory.Config.Loc.BindingEquipmentContainerName, slotName))
      else
        name:SetText(string.format(Module.Inventory.Config.Loc.EquipmentContainerName, slotName))
      end
    end
  else
    panel:Collapsed()
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_RefreshContainerStatus]
WarehouseEquipPanel.RefreshContainerStatus__L378_380 = function(self)
  fCheckContainerShouldShow(ESlotType.KeyChain, self._wtKeyContainerView)
end

-- Original source @WarehouseEquipPanel.lua, lines 382-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_InitEquipmentSlotViews]
WarehouseEquipPanel.InitEquipmentSlotViews = function(self)
  local allEquipSlotViews = self:MultiWnd("WBP_WarehouseEquipSlotView")
  self._mapSlotType2EquipViews = {}
  for _, equipSlotView in ipairs(allEquipSlotViews) do
    local slotType = equipSlotView:GetSlotType()
    self._mapSlotType2EquipViews[slotType] = equipSlotView
    equipSlotView:BindScrollBox(self._wtMainScrollBox)
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 459-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_InitContainerSlotViews]
WarehouseEquipPanel.InitContainerSlotViews = function(self)
  self._mapSlotType2ContainerViews = {}
  self._wtSafeBox = self:Wnd("wtSafeBox", WareHouseContainerBox)
  self._wtSafeBox:SetEquipSlotViewType(ESlotType.SafeBox)
  self._wtSafeBoxSlotView = self._wtSafeBox:GetContainerSlotView()
  self._wtSafeBoxSlotView:InitServerSlot(ESlotType.SafeBoxContainer)
  self._wtSafeBoxSlotView:SetSlotMaxPreviewSize(5, 0)
  self._mapSlotType2ContainerViews[ESlotType.SafeBoxContainer] = self._wtSafeBox
  self._mapSlotType2EquipViews[ESlotType.SafeBox] = self._wtSafeBox:GetEquipSlotView()
  self._wtSafeBoxSlotView:BindScrollBox(self._wtMainScrollBox)
  self._wtKeyContainerView = self:Wnd("wtKeyContainerView", KeyContainerView)
  self._wtKeyContainerView:SetEquipSlotViewType(ESlotType.KeyChain)
  self._mapSlotType2ContainerViews[ESlotType.KeyChainContainer] = self._wtKeyContainerView
  self._mapSlotType2EquipViews[ESlotType.KeyChain] = self._wtKeyContainerView:GetEquipSlotView()
  self._wtKeyContainerView:BindScrollBox(self._wtMainScrollBox)
  self._wtKeyManagerPanelFixed = self:Wnd("wtKeyManagerPanelFix", KeyManagerPanelFix)
end

-- Original source @WarehouseEquipPanel.lua, lines 480-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_InitAutoScrollWidget]
WarehouseEquipPanel.InitAutoScrollWidget = function(self)
  self._wtUpMask = self:Wnd("wtUpMask", CommonDragDropMask)
  self._wtUpMask:Collapsed()
  self._wtDownMask = self:Wnd("wtDownMask", CommonDragDropMask)
  self._wtDownMask:Collapsed()
  local param = {}
  param.upMask = self._wtUpMask
  param.downMask = self._wtDownMask
  param.scrollSpeed = DFMGlobalConst.GetDepositConstNumber("AutoScrollSpeed", InventoryConfig.AUTO_SCROLL_SPEED)
  param.bindScrollBox = self._wtMainScrollBox
  param.fScrollCallback = CreateCallBack(self.AutoScrollFun, self)
  param.scrollCaller = self
  param.enterUpCallback = CreateCallBack(self._navUpAutoScroll, self)
  param.enterDownCallback = CreateCallBack(self._navDownAutoScroll, self)
  self._autoScrollWidget = Module.CommonWidget:CreateScrollComponent(param, self)
  local LootingConfig = Module.Looting.Config
  self._autoScrollWidget:SetConstantAccelerationMode(LootingConfig.SCROLL_ACCELERATION, LootingConfig.SCROLL_MIN_SPEED, LootingConfig.SCROLL_MAX_SPEED)
end

-- Original source @WarehouseEquipPanel.lua, lines 531-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_InitEquipPanelNavTabs]
WarehouseEquipPanel.InitEquipPanelNavTabs = function(self)
  self:_SetNavTabViews()
  self:RefreshNavTabs()
end

-- Original source @WarehouseEquipPanel.lua, lines 537-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_SetNavTabViews]
WarehouseEquipPanel.SetNavTabViews = function(self)
  self._mapEquipSlotViews = {}
  local mapEquipSlotViews = {
    self._wtEquipValueWidget,
    self._wtCHContainerView,
    self._wtPocketContainerView,
    self._wtBagContainerView,
    self._wtKeyContainerView,
    self._wtSafeBox
  }
  for _, slotview in pairs(mapEquipSlotViews) do
    if slotview and slotview._cname == "WarehouseContainerPanel" then
      local slot = slotview and slotview.bindEquipSlot
      local containerViewSlot = slotview and slotview.bindContainerSlot
      if containerViewSlot.SlotType == ESlotType.Pocket or slot and slot:GetEquipItem() then
        table.insert(self._mapEquipSlotViews, slotview)
      end
    else
      table.insert(self._mapEquipSlotViews, slotview)
    end
  end
  return self._mapEquipSlotViews
end

-- Original source @WarehouseEquipPanel.lua, lines 561-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_InitNavTabsList]
WarehouseEquipPanel.InitNavTabsList = function(self)
  local mainTabList = {}
  local equipViews = {
    [2] = ESlotType.ChestHanging,
    [4] = ESlotType.Bag
  }
  for i = 1, 6 do
    if equipViews[i] then
      local equipSlot = Server.InventoryServer:GetSlot(equipViews[i])
      local renTalSlot = Server.InventoryServer:GetSlot(equipViews[i], ESlotGroup.MainRental)
      local equipItem = equipSlot:GetEquipItem() or renTalSlot:GetEquipItem()
      if equipItem then
        local tab = {
          iconPath = Module.Inventory.Config.TabIconPath[i]
        }
        table.insert(mainTabList, tab)
      end
    else
      local tab = {
        iconPath = Module.Inventory.Config.TabIconPath[i]
      }
      table.insert(mainTabList, tab)
    end
  end
  return mainTabList
end

-- Original source @WarehouseEquipPanel.lua, lines 586-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:RefreshNavTabs]
WarehouseEquipPanel.RefreshNavTabs = function(self)
  self._wtNavTabs:FreshMainTabByDataList(self:_InitNavTabsList())
  self._wtNavTabs:SetCallback(self._OnNavTavChanged, self)
end

-- Original source @WarehouseEquipPanel.lua, lines 591-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_GetItems2Transfer]
WarehouseEquipPanel.GetItems2Transfer = function(self)
  local items2Transfer = {}
  local targetContainerTypes = {
    ESlotType.BagSpaceContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.ChestHangingContainer,
    ESlotType.Pocket,
    ESlotType.BagContainer
  }
  for _, targetContainerType in ipairs(targetContainerTypes) do
    local targetContainer = Server.InventoryServer:GetSlot(targetContainerType)
    local insideItems = targetContainer:GetItems()
    for _, item in ipairs(insideItems) do
      table.insert(items2Transfer, item)
    end
  end
  return items2Transfer
end

-- Original source @WarehouseEquipPanel.lua, lines 612-614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_GetScrollBoxSubUILocPos]
WarehouseEquipPanel.GetScrollBoxSubUILocPos = function(self)
  self._equipSlotViewLocPos = self._wtEquipSubPanel:GetCachedGeometry():GetLocalPositionAtCoordinates(FVector2D(0, 0))
end

-- Original source @WarehouseEquipPanel.lua, lines 617-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:GetViewLocPosInScrollBox]
WarehouseEquipPanel.GetViewLocPosInScrollBox = function(self)
  local posTable = {}
  for _, containerView in ipairs(self._mapEquipSlotViews) do
    local containerGeometry = containerView:GetCachedGeometry()
    local locPos = containerGeometry:GetLocalPositionAtCoordinates(LuaGlobalConst.BOTTOM_LEFT_VECTOR)
    table.insert(posTable, locPos)
  end
  return posTable
end

-- Original source @WarehouseEquipPanel.lua, lines 627-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnMainScrolled]
WarehouseEquipPanel.OnMainScrolled = function(self, offset)
  if self._bDisableScroll and self._lockOffset then
    self._wtMainScrollBox:SetScrollOffset(self._lockOffset)
  end
  if self._bSkipNextMainScrollCallback then
    self._bSkipNextMainScrollCallback = false
    return
  end
  self:ShowSafeBoxExpiredPanel()
  self:ShowKeyManagerPanelFixed()
  local containerViewPos = self:GetViewLocPosInScrollBox()
  for index, pos in ipairs(containerViewPos) do
    if offset <= pos.Y then
      self._wtNavTabs:SetTabIndex(index - 1, false)
      return
    end
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 650-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnTransferAllBtnClicked]
WarehouseEquipPanel.OnTransferAllBtnClicked = function(self)
  local items2Transfer = self:_GetItems2Transfer()
  if #items2Transfer == 0 then
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseNothing2Transfer)
    InventoryConfig.Events.evtWareHouseTransferEnd:Invoke()
    return
  end
  Module.Inventory.Config.Events.evtSaveExpansionNum:Invoke()
  local toDepositIds = Server.InventoryServer:GetAllDepositIds()
  local toDepositMainSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  local isTransferSeccess
  ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.ClearBag
  for _, item in ipairs(items2Transfer) do
    local bCanTrans = ItemOperaTool.DoPlaceItem(item, toDepositMainSlot, false)
    if not bCanTrans then
      for _, depositId in pairs(toDepositIds) do
        local otherDepositSlot = Server.InventoryServer:GetSlot(depositId)
        if ItemOperaTool.DoPlaceItem(item, otherDepositSlot, false) then
          isTransferSeccess = true
        end
      end
    else
      isTransferSeccess = true
    end
  end
  if not isTransferSeccess then
    local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
    if bReady and not bValidInMatch then
      if readyState == 1 then
        Module.CommonTips:ShowSimpleTip(ItemMoveCmd.allItemMoveTip.InMatching)
      elseif readyState == 2 then
        Module.CommonTips:ShowSimpleTip(ItemMoveCmd.allItemMoveTip.InReadying)
      end
      return false
    else
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.InventorySpaceLacking)
    end
    return
  end

  local function fTransferCallback(res)
    if res.result == 0 then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllSuccess)
      Module.Inventory.Config.Events.evtCompareExpansionNum:Invoke()
    elseif not res.result == Err.DepositSpaceNotEnough then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllFail)
    end
    InventoryConfig.Events.evtWareHouseTransferEnd:Invoke(res)
  end

  Server.InventoryServer:SyncInventoryChanged(fTransferCallback, {allow_partly = true, is_transfer_all = true})
end

-- Original source @WarehouseEquipPanel.lua, lines 707-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnArmedForceBtnClick]
WarehouseEquipPanel.OnArmedForceBtnClick = function(self)
  Module.ArmedForce:ShowMainPanel()
end

-- Original source @WarehouseEquipPanel.lua, lines 711-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnNavTavChanged]
WarehouseEquipPanel.OnNavTavChanged = function(self, mainIndex, subIndex, component)
  self._bSkipNextMainScrollCallback = true
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHTab)
  self._wtMainScrollBox:EndInertialScrolling()
  local index = mainIndex + 1
  if index == 1 then
    self._wtMainScrollBox:SetScrollOffset(0)
  else
    self._wtMainScrollBox:ScrollWidgetIntoView(self._mapEquipSlotViews[index], true, EDescendantScrollDestination.TopOrLeft)
  end
  Timer.DelayCall(0.1, function()
    self:ShowSafeBoxExpiredPanel()
    self:ShowKeyManagerPanelFixed()
  end)
end

-- Original source @WarehouseEquipPanel.lua, lines 734-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnNavTabDragEnter]
WarehouseEquipPanel.OnNavTabDragEnter = function(self, mainIndex, operation)
  local index = mainIndex + 1
  local targetView = self._mapEquipSlotViews[index]
  if targetView ~= self._wtKeyContainerView then
    return
  end
  local dragItemView = operation and operation.DefaultDragVisual
  local dragItem = dragItemView and dragItemView.item
  if not dragItem then
    return
  end
  local keyFeature = dragItem:GetFeature(EFeatureType.Key)
  if not keyFeature then
    return
  end
  self._wtKeyContainerView:SetGridPanelExpand(true)
end

-- Original source @WarehouseEquipPanel.lua, lines 764-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnShowEquipCompare]
WarehouseEquipPanel.OnShowEquipCompare = function(self, slotType, bImprove, bHide)
  local widget = self._mapSlotType2EquipViews[slotType]:GetMainItemView()
  if not widget then
    return
  end
  if not bHide then
    local compareComponent = widget:FindOrAdd(EComp.GetMask, UIName2ID.IVComparedComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    compareComponent:PlayComponentAnim()
    compareComponent:SetWidgetType(bImprove)
  else
    widget:EnableComponent(EComp.GetMask, false)
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 778-815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnItemMove]
WarehouseEquipPanel.OnItemMove = function(self, itemMoveInfo)
  local targetLoc = itemMoveInfo.NewLoc
  local sourceLoc = itemMoveInfo.OldLoc
  if targetLoc and sourceLoc then
    local targetSlot = targetLoc.ItemSlot
    local sourceSlot = sourceLoc.ItemSlot
    local bPutIn = targetSlot ~= sourceSlot
    self:_ShowTabHightLight(bPutIn, targetLoc.ItemSlot, false, bPutIn)
    if targetSlot and targetSlot:IsEquipSlot() or sourceSlot and sourceSlot:IsEquipSlot() then
      self:_RefreshEquipValue()
    end
  end
  self:_RefreshTransferBtn()
  self:_InitEquipPanelNavTabs()
end

-- Original source @WarehouseEquipPanel.lua, lines 817-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:ScrolltoItem]
WarehouseEquipPanel.ScrolltoItem = function(self, item)
  local newSlot = item.InSlot
  local targetScroll2Widget
  if newSlot then
    targetScroll2Widget = self._mapSlotType2EquipViews[newSlot.SlotType]
    if not targetScroll2Widget then
      local containerSlotView = self._mapSlotType2ContainerViews[newSlot.SlotType]
      if newSlot.SlotType == ESlotType.KeyChainContainer then
        targetScroll2Widget = containerSlotView
      else
        local slotView = containerSlotView and containerSlotView:GetContainerSlotView()
        targetScroll2Widget = slotView and slotView:GetViewByItem(item)
      end
    end
  end
  if targetScroll2Widget and not self:_IsShowInView(targetScroll2Widget) then
    self._wtMainScrollBox:EndInertialScrolling()
    self._wtMainScrollBox:ScrollWidgetIntoView(targetScroll2Widget, true, EDescendantScrollDestination.Center)
    Module.CommonWidget:SetItemScrollCmd_ForceScrollTo(item, self._wtMainScrollBox)
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 840-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_JumpToEquipSubPanel]
WarehouseEquipPanel.JumpToEquipSubPanel = function(self)
  self._wtMainScrollBox:ScrollWidgetIntoView(self._wtEquipSubPanel, true, EDescendantScrollDestination.TopOrLeft)
end

-- Original source @WarehouseEquipPanel.lua, lines 846-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnCapacityChanged]
WarehouseEquipPanel.OnCapacityChanged = function(self, equipContainerSlot, bAdd)
  self:_RefreshCapacity(equipContainerSlot.SlotType)
end

-- Original source @WarehouseEquipPanel.lua, lines 851-868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_IsShowInView]
WarehouseEquipPanel.IsShowInView = function(self, viewIns)
  local mainScrollBoxGeometry = self._wtMainScrollBox:GetCachedGeometry()
  local mainScrollBoxSize = mainScrollBoxGeometry:GetLocalSize()
  local viewGeometry = viewIns:GetCachedGeometry()
  local viewAbsoluteLocationCC = viewGeometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_CENTER_VECTOR)
  local viewCenterPoint = mainScrollBoxGeometry:AbsoluteToLocal(viewAbsoluteLocationCC)
  local viewSize = viewGeometry:GetLocalSize()
  local downOffset = viewCenterPoint.Y + viewSize.Y / 2.0
  local upOffset = viewCenterPoint.Y - viewSize.Y / 2.0
  if 0 <= upOffset and downOffset <= mainScrollBoxSize.Y then
    return true
  else
    return false
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 870-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_WidgetIntoView]
WarehouseEquipPanel.WidgetIntoView = function(self, widget)
  self._wtMainScrollBox:ScrollWidgetIntoView(widget, true, EDescendantScrollDestination.IntoView)
end

-- Original source @WarehouseEquipPanel.lua, lines 874-876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnRentalCancelBtnClicked]
WarehouseEquipPanel.OnRentalCancelBtnClicked = function(self)
  Module.ArmedForce:CancelRental()
end

-- Original source @WarehouseEquipPanel.lua, lines 878-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_ShowTabHightLight]
WarehouseEquipPanel.ShowTabHightLight = function(self, bShow, slot, bIsSnapHint, bPutInAnim)
  local tabIndex
  for index, containerView in ipairs(self._mapEquipSlotViews) do
    if slot:IsWeaponSlot() or slot:IsEquipmentSlot() then
      tabIndex = 1
      break
    end
    if containerView.GetContainerSlotView and containerView:GetContainerSlotView():CDDL_GetSlot() == slot or containerView.GetEquipSlotView and containerView:GetEquipSlotView():CDDL_GetSlot() == slot then
      tabIndex = index
      break
    end
    if containerView.keyChainContainerSlot and containerView.keyChainContainerSlot == slot then
      tabIndex = index
      break
    end
  end
  if tabIndex then
    self._wtNavTabs:ShowTabHightLight(bShow, tabIndex, bIsSnapHint, bPutInAnim)
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 903-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_navUpAutoScroll]
WarehouseEquipPanel.navUpAutoScroll = function(self, bShow)
  self._wtNavTabs:ShowUpMask(bShow)
end

-- Original source @WarehouseEquipPanel.lua, lines 907-909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_navDownAutoScroll]
WarehouseEquipPanel.navDownAutoScroll = function(self, bShow)
  self._wtNavTabs:ShowDownMask(bShow)
end

-- Original source @WarehouseEquipPanel.lua, lines 911-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_RefreshEquipValue]
WarehouseEquipPanel.RefreshEquipValue = function(self)
  local equipValue = Module.ArmedForce:GetAllEquipmentValue()
  local equipValueTxt = MathUtil.GetNumberFormatStr(equipValue)
  local currencyType = ItemOperaTool.CheckRunSolChallengeMode() and "<dfmrichtext type=\"img\" width=\"36\" height=\"36\" id=\"RichImage_SOLChallengeIcon\" align=\"0\"/>%s" or InventoryConfig.Loc.PriceStrText
  self._wtEquipValueTxt:SetText(string.format(currencyType, equipValueTxt))
end

-- Original source @WarehouseEquipPanel.lua, lines 919-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_CheckRentalStatus]
WarehouseEquipPanel.CheckRentalStatus = function(self)
  self:_RefreshEquipValue()
end

-- Original source @WarehouseEquipPanel.lua, lines 923-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:ScrollToStart]
WarehouseEquipPanel.ScrollToStart = function(self)
  self._wtMainScrollBox:SetScrollOffset(0)
  self._wtNavTabs:SetTabIndex(0)
  Module.CommonWidget.Config.Events.evtScrollBoxStartScroll:Invoke(self._wtMainScrollBox)
end

-- Original source @WarehouseEquipPanel.lua, lines 930-932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnKeyChainManagerBtnClick]
WarehouseEquipPanel.OnKeyChainManagerBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseKeyChainManager, nil, nil)
end

-- Original source @WarehouseEquipPanel.lua, lines 935-939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:AutoScrollFun]
WarehouseEquipPanel.AutoScrollFun = function(self)
  self:ShowSafeBoxExpiredPanel()
  self:ShowKeyManagerPanelFixed()
end

-- Original source @WarehouseEquipPanel.lua, lines 942-987.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:ShowKeyManagePanel]
WarehouseEquipPanel.ShowKeyManagePanel = function(self)
  if ItemOperaTool.bInSettlement or self._bHideKeyManagePanel then
    self._wtKeyChainManagePanel:Collapsed()
    return
  end
  local keyChainItem = Server.InventoryServer:GetSlot(ESlotType.KeyChain):GetEquipItem()
  if keyChainItem then
    local keyChainFeature = keyChainItem:GetFeature(EFeatureType.Equipment)
    if keyChainFeature and not keyChainFeature:PermissionCanUse() then
      self._wtKeyChainManagePanel:Collapsed()
      return
    end
  end
  local scrollBoxGeometry = self._wtMainScrollBox:GetCachedGeometry()
  local scrollBoxWidgetSize = scrollBoxGeometry and scrollBoxGeometry:GetLocalSize()
  local keyChainPanelGeometry = self._wtKeyContainerView:GetCachedGeometry()
  local keyChainPanelSize = keyChainPanelGeometry and keyChainPanelGeometry:GetLocalSize()
  local keyChainPanelLoc = keyChainPanelGeometry and keyChainPanelGeometry:GetAbsolutePosition()
  local keyChainlocalPos = scrollBoxGeometry and scrollBoxGeometry:AbsoluteToLocal(keyChainPanelLoc)
  local safeboxGeometry = self._wtSafeBox:GetCachedGeometry()
  local safeboxPanelSize = safeboxGeometry and safeboxGeometry:GetLocalSize()
  local safeboxPanelLoc = safeboxGeometry and safeboxGeometry:GetAbsolutePosition()
  local safeboxlocalPos = scrollBoxGeometry and scrollBoxGeometry:AbsoluteToLocal(safeboxPanelLoc)
  if keyChainPanelSize.Y > 0 and keyChainlocalPos.Y < scrollBoxWidgetSize.Y * 0.66 then
    if safeboxPanelSize.Y > 0 and safeboxlocalPos.Y < scrollBoxWidgetSize.Y then
      self._wtKeyChainManagePanel:Collapsed()
    else
      self._wtKeyChainManagePanel:SelfHitTestInvisible()
    end
  else
    self._wtKeyChainManagePanel:Collapsed()
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 990-1037.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:ShowSafeBoxExpiredPanel]
WarehouseEquipPanel.ShowSafeBoxExpiredPanel = function(self)
  local safeBox = Server.InventoryServer:GetSlot(ESlotType.SafeBox):GetEquipItem()
  if not safeBox then
    loginfo("safeBox is nil")
    self._wtSafeBoxExpiredPanel:Collapsed()
    return
  end
  local safeBoxFeature = safeBox:GetFeature(EFeatureType.Equipment)
  if not safeBoxFeature or safeBoxFeature:PermissionCanUse() then
    self._wtSafeBoxExpiredPanel:Collapsed()
    return
  end
  local scrollBoxGeometry = self._wtMainScrollBox:GetCachedGeometry()
  local scrollBoxSize = scrollBoxGeometry and scrollBoxGeometry:GetLocalSize()
  local safeBoxGeometry = self._wtSafeBox:GetCachedGeometry()
  local safeBoxSize = safeBoxGeometry and safeBoxGeometry:GetLocalSize()
  local safeBoxAbsPos = safeBoxGeometry and safeBoxGeometry:GetAbsolutePosition()
  local safeBoxLocalPos = scrollBoxGeometry and scrollBoxGeometry:AbsoluteToLocal(safeBoxAbsPos)
  if not (scrollBoxSize and safeBoxSize) or not safeBoxLocalPos then
    self._wtSafeBoxExpiredPanel:Collapsed()
    return
  end
  local topEdge = safeBoxLocalPos.Y
  local bInView = topEdge <= scrollBoxSize.Y
  if not bInView then
    self._wtSafeBoxExpiredPanel:Visible()
    self._wtSafeBoxExpiredPanel:PlayWidgetAnim(self._wtSafeBoxExpiredPanel.Anim_loop, 0, 1)
    self._wtSafeBoxExpiredPanel:SetCppValue("bHandleClick", true)
    
    function self._wtSafeBoxExpiredPanel.OnClicked()
      self._wtMainScrollBox:ScrollToEnd()
      self._wtSafeBoxExpiredPanel:Collapsed()
      Module.CommonWidget.Config.Events.evtScrollBoxStartScroll:Invoke(self._wtMainScrollBox)
    end
  else
    self._wtSafeBoxExpiredPanel:Collapsed()
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 1039-1092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:ShowKeyManagerPanelFixed]
WarehouseEquipPanel.ShowKeyManagerPanelFixed = function(self)
  if self._wtKeyContainerView and self._wtKeyManagerPanelFixed then
    if not self._wtKeyContainerView:IsVisible() then
      self._wtKeyManagerPanelFixed:SelfHitTestInvisible()
      return
    end
    local keyContainerGeometry = self._wtKeyContainerView:GetCachedGeometry()
    local keyManagerGeometry = self._wtKeyManagerPanelFixed:GetCachedGeometry()
    if not keyContainerGeometry or not keyManagerGeometry then
      self._wtKeyManagerPanelFixed:SelfHitTestInvisible()
      return
    end
    local keyContainerSize = keyContainerGeometry:GetLocalSize()
    local keyManagerSize = keyManagerGeometry:GetLocalSize()
    if keyContainerSize.X <= 0 or 0 >= keyContainerSize.Y or keyManagerSize.X <= 0 or 0 >= keyManagerSize.Y then
      self._wtKeyManagerPanelFixed:SelfHitTestInvisible()
      return
    end
    local keyContainerPos = keyContainerGeometry:GetAbsolutePosition()
    local keyManagerPos = keyManagerGeometry:GetAbsolutePosition()
    if keyContainerPos.Y < keyManagerPos.Y then
      self._wtKeyManagerPanelFixed:Collapsed()
      self:SetIsVis(false)
    else
      if Module.CommonWidget:GetItemOperMode() == EItemOperaMode.SellMode then
        self._wtKeyManagerPanelFixed:HitTestInvisible()
      else
        self._wtKeyManagerPanelFixed:SelfHitTestInvisible()
      end
      self:SetIsVis(true)
    end
  end
end

-- Original source @WarehouseEquipPanel.lua, lines 1094-1096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:SetKeyManagePanelVisibility]
WarehouseEquipPanel.SetKeyManagePanelVisibility = function(self, bHide)
  self._bHideKeyManagePanel = bHide
end

-- Original source @WarehouseEquipPanel.lua, lines 1098-1100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:SetKeyPanelVisible]
WarehouseEquipPanel.SetKeyPanelVisible = function(self, bCanInteraction)
  self._wtKeyContainerView:SetTitleStatus(bCanInteraction)
end

-- Original source @WarehouseEquipPanel.lua, lines 1102-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipPanel][string:_OnScrollBoxStartScroll]
WarehouseEquipPanel.OnScrollBoxStartScroll = function(self, scrollBox)
end

return WarehouseEquipPanel
