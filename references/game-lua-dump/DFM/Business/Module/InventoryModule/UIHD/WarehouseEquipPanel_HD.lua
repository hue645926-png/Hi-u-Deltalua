-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD
-- Debug sources: @WarehouseEquipPanel_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseEquipPanel_HD = {}

-- Original source @WarehouseEquipPanel_HD.lua, lines 48-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:Ctor]
WarehouseEquipPanel_HD.Ctor = function(self)
  self._bSkipNextMainScrollCallback = false
  self._allitemviews = {}
  self._bAddItemview = false
  self._bHideKeyManagePanel = false
  self._mapSlotType2EquipViews = {}
  self._mapSlotType2ContainerViews = {}
  self._wtSafeBox = nil
  self._wtMainCanvas = self:Wnd("wtMainCanvas", UIWidgetBase)
  self._wtMainScrollBox = self:Wnd("wtMainScrollBox", UIScrollBox)
  Module.Inventory:InitItemScrollBoxParams(self._wtMainScrollBox)
  self._wtMainScrollBox:Event("OnUserScrolled", self._OnMainScrolled, self)
  self._wtMainBox = self:Wnd("wtMainBox", UIWidgetBase)
  self._wtScrollingSafeBoxSlot = self:Wnd("SafeBoxSubSlot_1", UINamedSlot)
  self._wtFixedSafeBoxSlot = self:Wnd("SafeBoxSubSlot_2", UINamedSlot)
  self._wtEquipValueWidget = self:Wnd("wtEquipmentValueWidget", UIWidgetBase)
  self._wtEquipValueTxt = self._wtEquipValueWidget:Wnd("DFRichTextBlock_61", UITextBlock)
  self._wtShowHeroSkinBtn = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtShowHeroSkinBtn:Event("OnCheckStateChanged", self._IsShowHeroSkin, self)
  self._wtMaskPanel = self:Wnd("wtMaskPanel", UIWidgetBase)
  self._wtLeftShoulderKey = self:Wnd("KeyIcon_01", HDKeyIconBox)
  self._wtRightShoulderKey = self:Wnd("KeyIcon_02", HDKeyIconBox)
  self._wtLeftShoulderKeyInEquipValue = self._wtEquipValueWidget:Wnd("KeyIcon_02", HDKeyIconBox)
  self._wtRightShoulderKeyInEquipValue = self._wtEquipValueWidget:Wnd("KeyIcon_01", HDKeyIconBox)
  self._wtRolePanel = self:Wnd("DFVerticalBox_1", UIWidgetBase)
  self._wtWeightPanel = self:Wnd("WBP_SlotCompLoadBtn_PC", UIWidgetBase)
  self._wtUpMask = self:Wnd("wtUpMask", CommonDragDropMask)
  self._wtUpMask:Collapsed()
  self._wtDownMask = self:Wnd("wtDownMask", CommonDragDropMask)
  self._wtDownMask:Collapsed()
  if IsHD() then
    self._wtLeftShoulderKey:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0.0, false)
    self._wtRightShoulderKey:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0.0, false)
    self._wtLeftShoulderKeyInEquipValue:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0.0, false)
    self._wtRightShoulderKeyInEquipValue:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0.0, false)
  end
  self:_InitEquipmentSlotViews()
  self:_InitContainerSlotViews()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:Destroy]
WarehouseEquipPanel_HD.Destroy = function(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:Release()
    self._autoScrollWidget = nil
  end
  self:_OnRemoveSubUI()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 116-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:OnShowBegin]
WarehouseEquipPanel_HD.OnShowBegin = function(self)
  self:_InitHeroName()
  self:_InitHeroSkinBtn()
  self:_InitSpecialContainerSlot()
  InventoryNavManager.backpackPanel = self
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 123-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:OnShow]
WarehouseEquipPanel_HD.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtUpdateItemCapacity, self._OnCapacityChanged, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtSlotSpaceChange, self._OnSlotSpaceChange, self)
  self:AddLuaEvent(InventoryConfig.Events.evtJumpToEquipPanel, self._JumpToEquipSubPanel, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtWidgetIntoView, self._WidgetIntoView, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtChangeSafeBoxState, self._ChangeSafeBoxState, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtScrollBoxStartScroll, self._OnScrollBoxStartScroll, self)
  local leftWeaponSlot = self._mapSlotType2EquipViews[ESlotType.MainWeaponLeft]
  local rightWeaponSlot = self._mapSlotType2EquipViews[ESlotType.MainWeaponRight]
  Module.CommonWidget:RegisterWeaponSelection(leftWeaponSlot:GetMainItemView(), rightWeaponSlot:GetMainItemView())
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._CheckRentalStatus, self)
  self:_RefreshEquipValue()
  self:_RefreshView()
  if IsHD() then
    self._curShowTipsIndex = 0
  end
  InventoryNavManager.backpackPanel = self
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 150-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:OnHide]
WarehouseEquipPanel_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
  Module.CommonWidget:UnregisterWeaponSelection()
  if IsHD() then
    self._curShowTipsIndex = 0
    self._wtMainScrollBox:ScrollToOffset(0)
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:OnInitExtraData]
WarehouseEquipPanel_HD.OnInitExtraData = function(self)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 176-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:SetRentalState]
WarehouseEquipPanel_HD.SetRentalState = function(self, bIsRental)
  local slotGroup = bIsRental and ESlotGroup.MainRental or ESlotGroup.Player
  for slotType, equipSlotView in pairs(self._mapSlotType2EquipViews) do
    if Server.ArmedForceServer:IsRentalReferenceSlot(slotType) then
      if slotType ~= ESlotType.MeleeWeapon then
        equipSlotView:InitGroup(slotGroup)
      end
      equipSlotView:RefreshView()
    end
  end
  for slotType, invSlotView in pairs(self._mapSlotType2ContainerViews) do
    if Server.ArmedForceServer:IsRentalReferenceSlot(slotType) then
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
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:SetSOLChallengeMode]
WarehouseEquipPanel_HD.SetSOLChallengeMode = function(self, bIsChallengeMode)
  local slotGroup = bIsChallengeMode and ESlotGroup.SOLChallenge or ESlotGroup.Player
  for _, equipSlotView in pairs(self._mapSlotType2EquipViews) do
    equipSlotView:InitGroup(slotGroup)
    equipSlotView:RefreshView()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:PlayInAnim]
WarehouseEquipPanel_HD.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.Ani_in)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 228-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ForceSetNavTabByIndex]
WarehouseEquipPanel_HD.ForceSetNavTabByIndex = function(self, index)
  if self._navTabComponent then
    local num = self._navTabComponent:GetMainTabsNum()
    local currentIndex = self._navTabComponent:GetCurrentIndex()
    if index ~= currentIndex and 1 <= index and index <= num then
      self._navTabComponent:SetMainIndex(index, true)
    end
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 243-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:SetContainerNameBG]
WarehouseEquipPanel_HD.SetContainerNameBG = function(self, type, style)
  if type == ESlotType.BagSpaceContainer then
    self._wtBagNameBG:SetColorAndOpacity(BGCOLOR[style])
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 250-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:GuideHighlightEquipPart]
WarehouseEquipPanel_HD.GuideHighlightEquipPart = function(self)
  for slotType, equipView in pairs(self._mapSlotType2EquipViews) do
    local highlightView = equipView:GetHighlightView()
    if highlightView then
      highlightView:SelfHitTestInvisible()
      highlightView:PlayGuideHighlight(true)
    end
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 261-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:GuideHighlightBagPart]
WarehouseEquipPanel_HD.GuideHighlightBagPart = function(self)
  local highlightView = self._wtBagSlotView:GetHighlightView()
  if highlightView then
    self._wtBagSlotView:SetHighlightMode(InvSlotView.EHighlightMode.AvailableSlot)
    highlightView:SelfHitTestInvisible()
    highlightView:PlayGuideHighlight(true)
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 272-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:GuideStopHighlight]
WarehouseEquipPanel_HD.GuideStopHighlight = function(self)
  for slotType, equipView in pairs(self._mapSlotType2EquipViews) do
    local highlightView = equipView:GetHighlightView()
    if highlightView then
      highlightView:StopAllHighlights()
    end
  end
  local highlightView = self._wtBagSlotView:GetHighlightView()
  if highlightView then
    highlightView:StopAllHighlights()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 287-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:GuideMoveToBagPart]
WarehouseEquipPanel_HD.GuideMoveToBagPart = function(self, speed, interval)
  speed = setdefault(speed, 0.05)
  interval = setdefault(interval, 0.01)
  local geometry = self._wtBagContainerView:GetCachedGeometry()
  local localPos = geometry:GetLocalPositionAtCoordinates(LuaGlobalConst.TOP_LEFT_VECTOR)
  self._wtMainScrollBox:ScrollToOffsetWithParams(localPos.Y, speed, interval)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ShowMask]
WarehouseEquipPanel_HD.ShowMask = function(self, bShow)
  self._wtMaskPanel:Setvisibility(bShow and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 307-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:HideRoleNameAndWeight]
WarehouseEquipPanel_HD.HideRoleNameAndWeight = function(self, bHide)
  if bHide then
    self._wtRolePanel:Collapsed()
    self._wtWeightPanel:Collapsed()
  else
    self._wtRolePanel:Visible()
    self._wtWeightPanel:Visible()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 327-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_RefreshView]
WarehouseEquipPanel_HD.RefreshView = function(self)
  self._wtBagSlotView:RefreshView()
  self._wtSafeBoxSlotView:RefreshView()
  self:_RefreshAllCapacity()
  self:ShowKeyManagePanel()
  self:ShowSafeBoxExpiredPanel()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 339-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_RefreshAllCapacity]
WarehouseEquipPanel_HD.RefreshAllCapacity = function(self)
  self:_RefreshCapacity(ESlotType.BagSpaceContainer)
  self:_RefreshCapacity(ESlotType.SafeBoxContainer)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 344-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_RefreshCapacity]
WarehouseEquipPanel_HD.RefreshCapacity = function(self, containerSlotType)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 366-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_RefreshTransferBtn]
WarehouseEquipPanel_HD.RefreshTransferBtn = function(self)
  local bTransferAllow = true
  local items2Transfer = self:_GetItems2Transfer()
  if #items2Transfer == 0 then
    bTransferAllow = false
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 383-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_RefreshContainerStatus].<upvalue:fCheckContainerShouldShow>
WarehouseEquipPanel_HD.RefreshContainerStatus = function(type, panel, name)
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

-- Original source @WarehouseEquipPanel_HD.lua, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_RefreshContainerStatus]
WarehouseEquipPanel_HD.RefreshContainerStatus__L402_404 = function(self)
  fCheckContainerShouldShow(ESlotType.KeyChain, self._wtKeyContainerView)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 406-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_InitEquipmentSlotViews]
WarehouseEquipPanel_HD.InitEquipmentSlotViews = function(self)
  local allEquipSlotViews = self:MultiWnd("WBP_WarehouseEquipSlotView")
  self._mapSlotType2EquipViews = {}
  for _, equipSlotView in ipairs(allEquipSlotViews) do
    local slotType = equipSlotView:GetSlotType()
    equipSlotView.bUseDotLine = true
    self._mapSlotType2EquipViews[slotType] = equipSlotView
  end
  self._wtKeyContainerView = self:Wnd("wtKeyContainerView", UIWidgetBase):Wnd("wtEquipSlotView", WarehouseEquipSlotView)
  self._mapSlotType2EquipViews[ESlotType.KeyChain] = self._wtKeyContainerView
  self._wtKeyChainManagePanel = self:Wnd("wtKeyChainManagePanel", UIWidgetBase)
  self._wtSafeBoxExpiredPanel = self:Wnd("WBP_SafeBoxExpiredTips", UIWidgetBase)
  self._wtManagerBtn = self._wtKeyChainManagePanel:Wnd("WBP_DFCommonButtonV3S1", DFCommonButtonOnly)
  self._wtManagerBtn:Visible()
  self._wtManagerTxt = self._wtKeyChainManagePanel:Wnd("DFTextBlock_32", UITextBlock)
  self._wtManagerIcon = self._wtKeyChainManagePanel:Wnd("DFImage_1", UIImage)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 460-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_InitContainerSlotViews]
WarehouseEquipPanel_HD.InitContainerSlotViews = function(self)
  self._mapSlotType2ContainerViews = {}
  self._wtCHContainerView = self:Wnd("wtCHContainerView", WarehouseContainerPanel_HD)
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer)
  self._wtPocketContainerView = self:Wnd("wtPocketContainerView", WarehouseContainerPanel_HD)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket)
  self._wtBagContainerView = self:Wnd("wtBagContainerView", WarehouseContainerPanel_HD)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer)
  self._wtBagSlotView = self._wtBagContainerView._wtContainerSlotView
  self._mapSlotType2EquipViews[ESlotType.ChestHanging] = self._wtCHContainerView:GetEquipSlotView()
  self._mapSlotType2EquipViews[ESlotType.Bag] = self._wtBagContainerView:GetEquipSlotView()
  self._mapSlotType2ContainerViews[ESlotType.BagContainer] = self._wtBagContainerView:GetContainerSlotView()
  self._mapSlotType2ContainerViews[ESlotType.ChestHangingContainer] = self._wtCHContainerView:GetContainerSlotView()
  self._mapSlotType2ContainerViews[ESlotType.Pocket] = self._wtPocketContainerView:GetContainerSlotView()
  self._wtKeyContainerView = self:Wnd("wtKeyContainerView", WarehouseKeyContainerPanel_HD)
  self._wtSafeBox = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.WareHouseContainerBox_HD)
  if Facade.ConfigManager:GetUserBoolean("SafeBoxbFixed", true) then
    self._wtFixedSafeBoxSlot:AddChild(self._wtSafeBox)
  else
    self._wtScrollingSafeBoxSlot:AddChild(self._wtSafeBox)
  end
  for slotType, equipSlotView in pairs(self._mapSlotType2EquipViews) do
    if slotType ~= ESlotType.Helmet and slotType ~= ESlotType.BreastPlate and slotType ~= ESlotType.Pistrol and slotType ~= ESlotType.MeleeWeapon and slotType ~= ESlotType.MainWeaponLeft and slotType ~= ESlotType.MainWeaponRight then
      equipSlotView:BindScrollBox(self._wtMainScrollBox)
    end
  end
  for _, slotView in pairs(self._mapSlotType2ContainerViews) do
    slotView:BindScrollBox(self._wtMainScrollBox)
  end
  self._wtKeyContainerView:BindScrollBox(self._wtMainScrollBox)
  self:_InitSafeBoxContainer()
  if IsHD() then
    self:InitWHContainerViewConfig()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 507-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_InitSpecialContainerSlot]
WarehouseEquipPanel_HD.InitSpecialContainerSlot = function(self)
  self._wtSpecialPropsView = self:Wnd("wtSpecialPropsView", SpecialPropsView)
  if ItemOperaTool.IsSpecialPropSlotsUnlocked() then
    self._wtSpecialPropsView:Visible()
  else
    self._wtSpecialPropsView:Collapsed()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 516-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_InitSafeBoxContainer]
WarehouseEquipPanel_HD.InitSafeBoxContainer = function(self)
  if self._wtSafeBox then
    self._wtSafeBox:SetCheckBoxState()
    self._wtSafeBox:SetEquipSlotViewType(ESlotType.SafeBox)
    self._wtSafeBox:InitContainerBox(ESlotType.SafeBoxContainer)
    self._wtSafeBoxCapacity = self._wtSafeBox._wtBoxCapacity
    self._wtSafeBoxSlotView = self._wtSafeBox:GetContainerSlotView()
    self._wtSafeBoxSlotView:SetSlotMaxPreviewSize(5, 0)
    self._mapSlotType2ContainerViews[ESlotType.SafeBoxContainer] = self._wtSafeBoxSlotView
    self._mapSlotType2EquipViews[ESlotType.SafeBox] = self._wtSafeBox:GetEquipSlotView()
    if Facade.ConfigManager:GetUserBoolean("SafeBoxbFixed", true) then
      self._mapSlotType2EquipViews[ESlotType.SafeBox]:UnBindScrollBox()
      self._wtSafeBoxSlotView:UnBindScrollBox()
    else
      self._mapSlotType2EquipViews[ESlotType.SafeBox]:BindScrollBox(self._wtMainScrollBox)
      self._wtSafeBoxSlotView:BindScrollBox(self._wtMainScrollBox)
    end
    self._wtSafeBoxSlotView:RefreshView()
    self:_RefreshAllCapacity()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 538-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_InitAutoScrollWidget]
WarehouseEquipPanel_HD.InitAutoScrollWidget = function(self)
  self._wtUpMask = self:Wnd("wtUpMask", CommonDragDropMask)
  self._wtUpMask:Collapsed()
  self._wtDownMask = self:Wnd("wtDownMask", CommonDragDropMask)
  self._wtDownMask:Collapsed()
  local param = {}
  param.upMask = self._wtUpMask
  param.downMask = self._wtDownMask
  param.scrollSpeed = DFMGlobalConst.GetDepositConstNumber("AutoScrollSpeed", InventoryConfig.AUTO_SCROLL_SPEED)
  param.bindScrollBox = self._wtMainScrollBox
  param.fScrollCallback = nil
  param.scrollCaller = self
  self._autoScrollWidget = Module.CommonWidget:CreateScrollComponent(param, self)
  self._autoScrollWidget:SetSleepAndMove(InventoryConfig.SCROLL_SLEEP_TIME, InventoryConfig.SCROLL_MOVE_TIME, InventoryConfig.SCROLL_MOVE_DISTANCE)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 557-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_InitHeroName]
WarehouseEquipPanel_HD.InitHeroName = function(self)
  local heroInfoTable = Facade.TableManager:GetTable("Hero/HeroData")
  local curHeroUsedID
  if Facade.UIManager:GetCurrentStackUIId() == UIName2ID.WarehouseMain then
    curHeroUsedID = Server.HeroServer:GetCurUsedHeroId()
  else
    local playerCharacter = InGameController:Get():GetGPCharacter()
    local cmp = playerCharacter and playerCharacter.DFMCharacterAppearanceFPP
    if cmp then
      curHeroUsedID = cmp.AvatarId
      local HeroFashionDataTable = Facade.TableManager:GetTable("Hero/HeroFashionData")
      local heroFashionData = HeroFashionDataTable[tostring(cmp.AvatarId)]
      if heroFashionData then
        curHeroUsedID = heroFashionData.BelongedHeroID
      end
    end
  end
  local heroInfo = heroInfoTable[tostring(curHeroUsedID)]
  local heroName = heroInfo and heroInfo.Name or ""
  local heroNameTable = self:MultiWnd("HeroNameText")
  for _, heroNameText in ipairs(heroNameTable) do
    heroNameText:SetText(heroName)
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 583-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_IsShowHeroSkin]
WarehouseEquipPanel_HD.IsShowHeroSkin = function(self, bIsChecked)
  Module.LobbyDisplay:SetCharacterDisplayEquipment(bIsChecked)
  InventoryConfig.Events.evtRefreshCharacter:Invoke()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 588-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_InitHeroSkinBtn]
WarehouseEquipPanel_HD.InitHeroSkinBtn = function(self)
  local bIsShow = Module.LobbyDisplay:GetCharacterDisplayEquipment()
  self._wtShowHeroSkinBtn:SetIsChecked(bIsShow)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 593-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_GetItems2Transfer]
WarehouseEquipPanel_HD.GetItems2Transfer = function(self)
  local items2Transfer = {}
  local targetContainerTypes = {
    ESlotType.BagContainer,
    ESlotType.ChestHangingContainer,
    ESlotType.Pocket,
    ESlotType.SafeBoxContainer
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

-- Original source @WarehouseEquipPanel_HD.lua, lines 612-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnMainScrolled]
WarehouseEquipPanel_HD.OnMainScrolled = function(self, offset)
  if self._bSkipNextMainScrollCallback then
    self._bSkipNextMainScrollCallback = false
    return
  end
  self:ShowKeyManagePanel()
  self:ShowSafeBoxExpiredPanel()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 621-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnTransferAllBtnClicked]
WarehouseEquipPanel_HD.OnTransferAllBtnClicked = function(self)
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
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.InventorySpaceLacking)
  end

  local function fTransferCallback(res)
    if res.result == 0 then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllSuccess)
      Module.Inventory.Config.Events.evtCompareExpansionNum:Invoke()
    else
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllFail)
    end
    InventoryConfig.Events.evtWareHouseTransferEnd:Invoke(res)
  end

  Server.InventoryServer:SyncInventoryChanged(fTransferCallback, {allow_partly = true, is_transfer_all = true})
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 664-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnArmedForceBtnClick]
WarehouseEquipPanel_HD.OnArmedForceBtnClick = function(self)
  Module.ArmedForce:ShowMainPanel()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 668-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnNavTavChanged]
WarehouseEquipPanel_HD.OnNavTavChanged = function(self, mainIndex, subIndex, component)
  self._bSkipNextMainScrollCallback = true
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHTab)
  local targetOffset = 0
  self._wtMainScrollBox:EndInertialScrolling()
  if mainIndex == 1 then
    self._wtMainScrollBox:ScrollWidgetIntoView(self._wtEquipSubPanel, true, EDescendantScrollDestination.TopOrLeft)
  elseif mainIndex == 2 then
    self._wtMainScrollBox:ScrollWidgetIntoView(self._wtTransferAllBtn, true, EDescendantScrollDestination.TopOrLeft)
  elseif mainIndex == 3 then
    self._wtMainScrollBox:ScrollWidgetIntoView(self._wtSafeBoxSubPanel, true, EDescendantScrollDestination.TopOrLeft)
  elseif mainIndex == 4 then
    self._wtMainScrollBox:ScrollWidgetIntoView(self._wtKeyContainerView, true, EDescendantScrollDestination.TopOrLeft)
  end
  self._navTabs[mainIndex]:PlaySelectedAnim()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 697-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnEquipPanelNavChanged]
WarehouseEquipPanel_HD.OnEquipPanelNavChanged = function(self, mainIndex)
  self._navTabComponent:SetMainIndex(mainIndex, false)
  self:_OnNavTavChanged(mainIndex)
  self._wtBagSlotView:SetHighlightMode(InvSlotView.EHighlightMode.None)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 703-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnShowEquipCompare]
WarehouseEquipPanel_HD.OnShowEquipCompare = function(self, slotType, bImprove, bHide)
  local widget = self._mapSlotType2EquipViews[slotType]:GetMainItemView()
  if widget then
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

-- Original source @WarehouseEquipPanel_HD.lua, lines 717-760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnItemMove]
WarehouseEquipPanel_HD.OnItemMove = function(self, itemMoveInfo)
  local function fDelayScrollTo(self, itemMoveInfo)
    if not itemMoveInfo then
      return
    end
    local item = itemMoveInfo.item
    local newLoc = itemMoveInfo.NewLoc
    local newSlot = newLoc and newLoc.ItemSlot or nil
    if newSlot and (newSlot:IsEquipSlot() or newSlot:IsContainerSlot()) then
      Module.CommonWidget:SetItemScrollCmd(itemMoveInfo, self._wtMainScrollBox)
    end
  end

  if WidgetUtil.IsGamepad() then
    if InventoryNavManager.bEnableScrollToItem then
      if not Module.Inventory.Config.bEnableScrollDispatch then
        fDelayScrollTo(self, itemMoveInfo)
      end
    else
      InventoryNavManager.bEnableScrollToItem = true
    end
  elseif not Module.Inventory.Config.bEnableScrollDispatch then
    fDelayScrollTo(self, itemMoveInfo)
    InventoryNavManager.bEnableScrollToItem = true
  end
  local targetSlot = itemMoveInfo and itemMoveInfo.NewLoc and itemMoveInfo.NewLoc.ItemSlot
  local sourceSlot = itemMoveInfo and itemMoveInfo.OldLoc and itemMoveInfo.OldLoc.ItemSlot
  if targetSlot and targetSlot:IsEquipSlot() or sourceSlot and sourceSlot:IsEquipSlot() then
    self:_RefreshEquipValue()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 762-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ScrolltoItem]
WarehouseEquipPanel_HD.ScrolltoItem = function(self, item)
  local newSlot = item.InSlot
  local targetScroll2Widget
  if newSlot then
    targetScroll2Widget = self._mapSlotType2EquipViews[newSlot.SlotType]
    if not targetScroll2Widget then
      local containerSlotView = self._mapSlotType2ContainerViews[newSlot.SlotType]
      if newSlot.SlotType == ESlotType.KeyChainContainer then
        targetScroll2Widget = self._wtKeyContainerView
      else
        targetScroll2Widget = containerSlotView and containerSlotView:GetViewByItem(item)
      end
    end
  end
  if targetScroll2Widget and not self:_IsShowInView(targetScroll2Widget) then
    self._wtMainScrollBox:EndInertialScrolling()
    self._wtMainScrollBox:ScrollWidgetIntoView(targetScroll2Widget, true, EDescendantScrollDestination.Center)
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 784-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_IsShowInView]
WarehouseEquipPanel_HD.IsShowInView = function(self, viewIns)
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

-- Original source @WarehouseEquipPanel_HD.lua, lines 807-828.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:IsUIInView]
WarehouseEquipPanel_HD.IsUIInView = function(self, uiIns, containerIns)
  containerIns = containerIns or self._wtMainScrollBox
  if not (isvalid(uiIns) and isvalid(containerIns)) or not uiIns:IsVisible() then
    return false
  end
  local containerGeometry = containerIns:GetCachedGeometry()
  local containerSize = containerGeometry:GetLocalSize()
  local viewGeometry = uiIns:GetCachedGeometry()
  local viewSize = viewGeometry:GetLocalSize()
  local viewAbsoluteTopLeft = viewGeometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.TOP_LEFT_VECTOR)
  local viewLocalTopLeft = containerGeometry:AbsoluteToLocal(viewAbsoluteTopLeft)
  local leftOffset = viewLocalTopLeft.X
  local upOffset = viewLocalTopLeft.Y
  local rightOffset = viewLocalTopLeft.X + viewSize.X
  local downOffset = viewLocalTopLeft.Y + viewSize.Y
  return upOffset <= containerSize.Y
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 830-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_JumpToEquipSubPanel]
WarehouseEquipPanel_HD.JumpToEquipSubPanel = function(self)
  self._wtMainScrollBox:ScrollWidgetIntoView(self._wtEquipSubPanel, true, EDescendantScrollDestination.TopOrLeft)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 836-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnCapacityChanged]
WarehouseEquipPanel_HD.OnCapacityChanged = function(self, equipContainerSlot, bAdd)
  self:_RefreshCapacity(equipContainerSlot.SlotType)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 841-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnSlotSpaceChange]
WarehouseEquipPanel_HD.OnSlotSpaceChange = function(self, changeSlot)
  if not changeSlot then
    return
  end
  if table.contains(SpecialPropsSlots, changeSlot.SlotType) then
    self:_InitSpecialContainerSlot()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 850-852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_WidgetIntoView]
WarehouseEquipPanel_HD.WidgetIntoView = function(self, widget)
  self._wtMainScrollBox:ScrollWidgetIntoView(widget, true, EDescendantScrollDestination.IntoView)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 854-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_ChangeSafeBoxState]
WarehouseEquipPanel_HD.ChangeSafeBoxState = function(self, bChecked)
  local weakUIIns, instanceId
  if bChecked then
    self._wtSafeBox:RemoveFromParent()
    self._wtFixedSafeBoxSlot:AddChild(self._wtSafeBox)
  else
    self._wtSafeBox:RemoveFromParent()
    self._wtScrollingSafeBoxSlot:AddChild(self._wtSafeBox)
  end
  self:_InitSafeBoxContainer()
  if IsHD() then
    InventoryNavManager.FocusToSafeBox(true)
  end
  self:_OnScrollBoxStartScroll()
  self:ShowSafeBoxExpiredPanel()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 879-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_RefreshEquipValue]
WarehouseEquipPanel_HD.RefreshEquipValue = function(self)
  local equipValue = Module.ArmedForce:GetAllEquipmentValue()
  local equipValueTxt = MathUtil.GetNumberFormatStr(equipValue)
  local currencyType = ItemOperaTool.CheckRunSolChallengeMode() and "<dfmrichtext type=\"img\" width=\"36\" height=\"36\" id=\"RichImage_SOLChallengeIcon\" align=\"0\"/>%s" or InventoryConfig.Loc.PriceStrText
  self._wtEquipValueTxt:SetText(string.format(currencyType, equipValueTxt))
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 887-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_CheckRentalStatus]
WarehouseEquipPanel_HD.CheckRentalStatus = function(self)
  self:_RefreshEquipValue()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 892-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ShowSpecialPropsManagePanel]
WarehouseEquipPanel_HD.ShowSpecialPropsManagePanel = function(self)
  if ItemOperaTool.bInSettlement or self._bHideKeyManagePanel then
    self:SetKeyChainManagerVisiblity(false)
    return
  end
  if not isvalid(self._wtMainScrollBox) or not isvalid(self._wtSpecialPropsView) then
    return
  end
  local scrollBoxGeometry = self._wtMainScrollBox:GetCachedGeometry()
  local scrollBoxWidgetSize = scrollBoxGeometry and scrollBoxGeometry:GetLocalSize()
  local specialPropsGeometry = self._wtSpecialPropsView:GetCachedGeometry()
  local specialPropsAbsLoc = specialPropsGeometry and specialPropsGeometry:GetAbsolutePosition()
  local specialPropsLocalPos = scrollBoxGeometry and scrollBoxGeometry:AbsoluteToLocal(specialPropsAbsLoc)
  if specialPropsLocalPos and specialPropsLocalPos.Y < scrollBoxWidgetSize.Y * 0.66 then
    self:SetKeyChainManagerVisiblity(true, EManagePanelType.SpecialProps)
  else
    self:SetKeyChainManagerVisiblity(false)
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 919-972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ShowKeyManagePanel]
WarehouseEquipPanel_HD.ShowKeyManagePanel = function(self)
  if ItemOperaTool.bInSettlement or self._bHideKeyManagePanel then
    self:SetKeyChainManagerVisiblity(false)
    return
  end
  local keyChainItem = Server.InventoryServer:GetSlot(ESlotType.KeyChain):GetEquipItem()
  if keyChainItem then
    local keyChainFeature = keyChainItem:GetFeature(EFeatureType.Equipment)
    if keyChainFeature and not keyChainFeature:PermissionCanUse() then
      self:SetKeyChainManagerVisiblity(false)
      return
    end
  end
  if not (isvalid(self._wtMainScrollBox) and isvalid(self._wtKeyContainerView)) or not isvalid(self._wtSpecialPropsView) then
    return
  end
  local scrollBoxGeometry = self._wtMainScrollBox:GetCachedGeometry()
  local scrollBoxWidgetSize = scrollBoxGeometry and scrollBoxGeometry:GetLocalSize()
  local keyChainPanelGeometry = self._wtKeyContainerView:GetCachedGeometry()
  local keyChainPanelLoc = keyChainPanelGeometry and keyChainPanelGeometry:GetAbsolutePosition()
  local keyChainlocalPos = scrollBoxGeometry and scrollBoxGeometry:AbsoluteToLocal(keyChainPanelLoc)
  local specialPropsGeometry = self._wtSpecialPropsView:GetCachedGeometry()
  local specialPropsAbsLoc = specialPropsGeometry and specialPropsGeometry:GetAbsolutePosition()
  local specialPropsLocalPos = scrollBoxGeometry and scrollBoxGeometry:AbsoluteToLocal(specialPropsAbsLoc)
  local bFixSafeBox = Facade.ConfigManager:GetUserBoolean("SafeBoxbFixed", true)
  if keyChainlocalPos.Y < scrollBoxWidgetSize.Y * 0.66 then
    if self:IsUIInView(self._wtSpecialPropsView) then
      if specialPropsLocalPos.Y >= 0 and specialPropsLocalPos.Y < scrollBoxWidgetSize.Y * 0.66 then
        self:SetKeyChainManagerVisiblity(true, EManagePanelType.SpecialProps)
      else
        self:SetKeyChainManagerVisiblity(false)
      end
      return
    elseif not bFixSafeBox and self:IsUIInView(self._wtSafeBox) then
      self:SetKeyChainManagerVisiblity(false)
      return
    end
    self:SetKeyChainManagerVisiblity(true, EManagePanelType.KeyChain)
  else
    self:SetKeyChainManagerVisiblity(false)
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 975-1014.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ShowSafeBoxExpiredPanel]
WarehouseEquipPanel_HD.ShowSafeBoxExpiredPanel = function(self)
  local safeBox = Server.InventoryServer:GetSlot(ESlotType.SafeBox):GetEquipItem()
  if not safeBox then
    loginfo("safeBox is nil")
    return
  end
  if Facade.ConfigManager:GetUserBoolean("SafeBoxbFixed", true) then
    self._wtSafeBoxExpiredPanel:Collapsed()
    return
  end
  local scrollBoxGeometry = self._wtMainScrollBox:GetCachedGeometry()
  local scrollBoxWidgetSize = scrollBoxGeometry and scrollBoxGeometry:GetLocalSize()
  local safeboxGeometry = self._wtSafeBox:GetCachedGeometry()
  local safeboxPanelLoc = safeboxGeometry and safeboxGeometry:GetAbsolutePosition()
  local safeboxlocalPos = scrollBoxGeometry and scrollBoxGeometry:AbsoluteToLocal(safeboxPanelLoc)
  local safeBoxFeature = safeBox:GetFeature(EFeatureType.Equipment)
  if safeBoxFeature then
    if safeBoxFeature:PermissionCanUse() then
      self._wtSafeBoxExpiredPanel:Collapsed()
    elseif safeboxlocalPos and safeboxlocalPos.Y < scrollBoxWidgetSize.Y then
      self._wtSafeBoxExpiredPanel:Collapsed()
    else
      self._wtSafeBoxExpiredPanel:Visible()
      self._wtSafeBoxExpiredPanel:PlayWidgetAnim(self._wtSafeBoxExpiredPanel.Anim_loop, 0, 1)
      self._wtSafeBoxExpiredPanel:SetCppValue("bHandleClick", true)
      
      function self._wtSafeBoxExpiredPanel.OnClicked()
        self._wtMainScrollBox:ScrollToEnd()
        self:SetKeyChainManagerVisiblity(false)
        self._wtSafeBoxExpiredPanel:Collapsed()
      end
    end
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1016-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:SetKeyChainManagerVisiblity]
WarehouseEquipPanel_HD.SetKeyChainManagerVisiblity = function(self, bShow, panelType)
  local bIsVisible = self._wtKeyChainManagePanel:IsVisible()
  if bShow then
    if panelType and self._curManagePanelType ~= panelType and isvalid(self._wtManagerTxt) then
      if isvalid(self._wtManagerBtn) then
        self._wtManagerBtn:RemoveEvent("OnClicked")
      end
      if panelType == EManagePanelType.SpecialProps then
        self._wtManagerTxt:SetText(InventoryConfig.Loc.SpecialPropsQuickManageText)
        self._wtManagerIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_SpecialPropsIcon.Common_SpecialPropsIcon'")
        self._wtManagerBtn:Event("OnClicked", self._OnSpecialPropsManagerBtnClick, self)
      elseif panelType == EManagePanelType.KeyChain then
        self._wtManagerTxt:SetText(InventoryConfig.Loc.KeyChainQuickManageText)
        self._wtManagerIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_EquipClass_Icon_0005.Common_EquipClass_Icon_0005'")
        self._wtManagerBtn:Event("OnClicked", self._OnKeyChainManagerBtnClick, self)
      end
      self._curManagePanelType = panelType
    end
    if bIsVisible then
      return
    end
    self._wtKeyChainManagePanel:SelfHitTestInvisible()
    self._wtKeyChainManagePanel:PlayAnimation(self._wtKeyChainManagePanel.WBP_WarehouseKeyTips_swicth_02, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    if not bIsVisible then
      return
    end
    self._wtKeyChainManagePanel:PlayAnimation(self._wtKeyChainManagePanel.WBP_WarehouseKeyTips_swicth_01, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    self._wtKeyChainManagePanel:Collapsed()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1051-1053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:SetKeyManagePanelVisibility]
WarehouseEquipPanel_HD.SetKeyManagePanelVisibility = function(self, bHide)
  self._bHideKeyManagePanel = bHide
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1055-1057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnKeyChainManagerBtnClick]
WarehouseEquipPanel_HD.OnKeyChainManagerBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseKeyChainManager, nil, nil)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1059-1061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnSpecialPropsManagerBtnClick]
WarehouseEquipPanel_HD.OnSpecialPropsManagerBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseSpecialManager, nil, nil)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1064-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:InitWHContainerViewConfig]
WarehouseEquipPanel_HD.InitWHContainerViewConfig = function(self)
  if not IsHD() then
    return
  end
  local WHContainerViewConfig = {
    self._wtCHContainerView,
    self._wtPocketContainerView,
    self._wtBagContainerView,
    self._wtKeyContainerView,
    self._wtSafeBox
  }
  self._wtWHContainerViews = {}
  self._wtHoverBtnArray = {}
  for index, curWHContainerView in ipairs(WHContainerViewConfig) do
    if curWHContainerView then
      table.insert(self._wtWHContainerViews, curWHContainerView)
      local wtHoverBtn = curWHContainerView:Wnd("wtHoverBtn", UIWidgetBase)
      if wtHoverBtn then
        table.insert(self._wtHoverBtnArray, wtHoverBtn)
      else
        local wtTipsCheckBox = curWHContainerView:Wnd("wtTipsCheckBox", UIWidgetBase)
        if wtTipsCheckBox then
          table.insert(self._wtHoverBtnArray, wtTipsCheckBox)
        end
      end
    end
  end
  self:DisabelHoverTipsFocus()
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1100-1111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:DisabelHoverTipsFocus]
WarehouseEquipPanel_HD.DisabelHoverTipsFocus = function(self)
  if not IsHD() then
    return
  end
  for key, value in pairs(self._wtHoverBtnArray) do
    local checkBtn = value:Wnd("DFCheckBox_Icon", UICheckBox)
    if checkBtn then
      checkBtn:SetCppValue("IsFocusable", false)
    end
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1113-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ShowHoverTips]
WarehouseEquipPanel_HD.ShowHoverTips = function(self)
  if not IsHD() then
    return
  end
  if self._curShowTipsIndex < #self._wtWHContainerViews then
    local lastHoveTip = self._wtWHContainerViews[self._curShowTipsIndex]
    if lastHoveTip and lastHoveTip.OnUnHoverTipByGamepad then
      lastHoveTip:OnUnHoverTipByGamepad()
    end
    self._curShowTipsIndex = self._curShowTipsIndex + 1
    local hoverTip = self._wtWHContainerViews[self._curShowTipsIndex]
    if hoverTip and hoverTip.OnHoverTipByGamepad then
      hoverTip:OnHoverTipByGamepad()
      if self._wtMainScrollBox then
        self._wtMainScrollBox:ScrollWidgetIntoView(hoverTip, true, EDescendantScrollDestination.IntoView)
      end
    end
  elseif self._curShowTipsIndex == #self._wtWHContainerViews then
    self:CloseHoverTips()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1140-1152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:CloseHoverTips]
WarehouseEquipPanel_HD.CloseHoverTips = function(self)
  if not IsHD() then
    return
  end
  if self._curShowTipsIndex ~= 0 then
    local hoverTip = self._wtWHContainerViews[self._curShowTipsIndex]
    if hoverTip and hoverTip.OnUnHoverTipByGamepad then
      hoverTip:OnUnHoverTipByGamepad()
    end
    self._curShowTipsIndex = 0
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1154-1166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ShowShoulderTips]
WarehouseEquipPanel_HD.ShowShoulderTips = function(self, bShouldShow)
  if bShouldShow == true and not WidgetUtil.IsUsingFreeAnalogCursor() then
    self._wtLeftShoulderKey:SelfHitTestInvisible()
    self._wtLeftShoulderKey:SetOnlyDisplayOnGamepad(true)
    self._wtRightShoulderKey:SelfHitTestInvisible()
    self._wtRightShoulderKey:SetOnlyDisplayOnGamepad(true)
  else
    self._wtLeftShoulderKey:Collapsed()
    self._wtRightShoulderKey:Collapsed()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1168-1179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ShowShoulderTipsInEquipValue]
WarehouseEquipPanel_HD.ShowShoulderTipsInEquipValue = function(self, bShouldShow)
  if bShouldShow == true and not WidgetUtil.IsUsingFreeAnalogCursor() then
    self._wtLeftShoulderKeyInEquipValue:SelfHitTestInvisible()
    self._wtLeftShoulderKeyInEquipValue:SetOnlyDisplayOnGamepad(true)
    self._wtRightShoulderKeyInEquipValue:SelfHitTestInvisible()
    self._wtRightShoulderKeyInEquipValue:SetOnlyDisplayOnGamepad(true)
  else
    self._wtLeftShoulderKeyInEquipValue:Collapsed()
    self._wtRightShoulderKeyInEquipValue:Collapsed()
  end
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1181-1191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:ScrollToStart]
WarehouseEquipPanel_HD.ScrollToStart = function(self)
  self._wtMainScrollBox:ScrollToStart()

  local function fScrollCallback()
    self:ShowKeyManagePanel()
  end

  Timer.DelayCall(1, fScrollCallback, nil)
  Module.CommonWidget.Config.Events.evtScrollBoxStartScroll:Invoke(self._wtMainScrollBox)
end

-- Original source @WarehouseEquipPanel_HD.lua, lines 1193-1197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseEquipPanel_HD][string:_OnScrollBoxStartScroll]
WarehouseEquipPanel_HD.OnScrollBoxStartScroll = function(self, scrollBox)
  Timer.DelayCall(0.2, function()
    self:ShowKeyManagePanel()
  end, self)
end

return WarehouseEquipPanel_HD
