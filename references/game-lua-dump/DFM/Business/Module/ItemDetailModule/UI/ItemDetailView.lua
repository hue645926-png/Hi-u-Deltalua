-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailView
-- Debug sources: @ItemDetailView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailView = {}

-- Original source @ItemDetailView.lua, lines 27-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:Ctor]
ItemDetailView.Ctor = function(self)
  self._wtItemDetailTitle = self:Wnd("wItemDetailTitle", UIWidgetBase)
  self._wtItemIcon = self:Wnd("wItemviewImage", UIWidgetBase):Wnd("ItemIcon", UIImage)
  self._wtDividLine = self:Wnd("DFImage_103", UIImage)
  self._wtSubNameTxt = self:Wnd("TextBlock_155", UITextBlock)
  self._wtLabelMarkBtn = self:Wnd("wLabelMarkBtn", ItemLabelMarkBtn)
  self._wtItemSpaceGrid = self:Wnd("wItemSpaceGrid", UIWidgetBase)
  self._wtWeightText = self:Wnd("wWeightText", UITextBlock)
  self._wtTimeLimitItem = self:Wnd("wTimeLimitItem", UIWidgetBase)
  self._wtTimeLimitText = self._wtTimeLimitItem:Wnd("wTimeText", UITextBlock)
  self._wtItemBindTipsAlignWidget = self:Wnd("wBindTipsAlignWidget", UIImage)
  self._wtItemBindBtn = self:Wnd("wItemCheckbox", UIWidgetBase)
  self._wtItemBindRealBtn = self._wtItemBindBtn:Wnd("wWeaponDetailBtn_1", UIButton)
  self._wtItemTeamBindBtn = self:Wnd("wItemCheckbox_1", UIWidgetBase)
  self._wtItemTeamBindRealBtn = self._wtItemTeamBindBtn:Wnd("wWeaponDetailBtn_1", UIButton)
  self._wtItemTeamBindCountText = self:Wnd("DFTextBlock_125", UITextBlock)
  self._wtItemReadyBreakBindBtn = self:Wnd("wItemCheckbox_2", UIWidgetBase)
  self._wtItemReadyBreakBindRealBtn = self._wtItemReadyBreakBindBtn:Wnd("wWeaponDetailBtn_1", UIButton)
  self._wtLimitHighValueBtn = self:Wnd("wItemCheckbox_3", UIWidgetBase)
  self._wtLimitHighValueBtn:SetVisibility(ESlateVisibility.Collapsed)
  self._wtLimitHighValueRealBtn = self._wtLimitHighValueBtn:Wnd("wWeaponDetailBtn_1", UIButton)
  self._wtBulletCoolDownBtn = self:Wnd("wItemCheckbox_4", UIWidgetBase)
  if self._wtBulletCoolDownBtn then
    self._wtBulletCoolDownBtn:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBulletCoolDownRealBtn = self._wtBulletCoolDownBtn:Wnd("wWeaponDetailBtn_1", UIButton)
  end
  self._wtScrollBoxContent = self:Wnd("DFScrollBox_0", UIScrollBox)
  if IsHD() and not self._wtScrollBoxContent then
    self._wtScrollBoxContent = self:Wnd("wScrollBoxContent", UIScrollBox)
  end
  self._onContentScrollCallback = nil
  self._wtBtnPanel = self:Wnd("WBP_ItemDetailPanelBtn", UIWidgetBase)
  self._btnParentSlot = self._wtBtnPanel:Wnd("DFWrapBox_91", UIWidgetBase)
  self._wtBtnPanel:Collapsed()
  self._wtTopPlaceholder = self:Wnd("DFSizeBox_14", UISizeBox)
  self._btnPanelHeight = 510
  self._isBtnPanelShowing = false
  self._isAdjustingScroll = false
  self._isGamepadSizeBoxActive = false
  self._lastScrollOffset = nil
  loginfo("[ItemDetailView] Ctor: _wtTopPlaceholder=", tostring(self._wtTopPlaceholder), ", isvalid=", tostring(isvalid(self._wtTopPlaceholder)))
  if IsHD() then
    self._wtItemBindRealBtn:Event("OnHovered", self._OnItemBindBtnHovered, self, self._wtItemBindBtn)
    self._wtItemBindRealBtn:Event("OnUnhovered", self._OnItemBindBtnUnHovered, self, self._wtItemBindBtn)
    self._wtItemTeamBindRealBtn:Event("OnHovered", self._OnItemBindBtnHovered, self, self._wtItemTeamBindBtn)
    self._wtItemTeamBindRealBtn:Event("OnUnhovered", self._OnItemBindBtnUnHovered, self, self._wtItemTeamBindBtn)
    self._wtItemReadyBreakBindRealBtn:Event("OnHovered", self._OnItemReadyBreakBindBtnClicked, self)
    self._wtItemReadyBreakBindRealBtn:Event("OnUnhovered", self._OnItemReadyBreakBindBtnClicked, self)
    self._wtLimitHighValueRealBtn:Event("OnHovered", self._OnLimitHighValueRealBtnHovered, self, self._wtLimitHighValueBtn)
    self._wtLimitHighValueRealBtn:Event("OnUnhovered", self._OnLimitHighValueRealBtnUnHovered, self, self._wtLimitHighValueBtn)
    if self._wtBulletCoolDownBtn then
      self._wtBulletCoolDownRealBtn:Event("OnHovered", self._OnBulletCoolDownRealBtnHovered, self, self._wtBulletCoolDownBtn)
      self._wtBulletCoolDownRealBtn:Event("OnUnhovered", self._OnBulletCoolDownRealBtnUnHovered, self, self._wtBulletCoolDownBtn)
    end
    self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._ShowCollectTip, self._HideCollectTip)
    self._wtLabelMarkBtn._wtLabelMarkCheckBox:Event("OnCheckStateChanged", self._OnCollectBtnClicked, self)
  else
    self._wtItemBindRealBtn:Event("OnClicked", self._OnItemBindBtnClicked, self, self._wtItemBindBtn)
    self._wtItemTeamBindRealBtn:Event("OnClicked", self._OnItemBindBtnClicked, self, self._wtItemTeamBindBtn)
    self._wtItemReadyBreakBindRealBtn:Event("OnClicked", self._OnItemReadyBreakBindBtnClicked, self)
    self._wtLimitHighValueRealBtn:Event("OnClicked", self._OnLimitHighValueRealBtnClicked, self, self._wtLimitHighValueBtn)
    if self._wtBulletCoolDownBtn then
      self._wtBulletCoolDownRealBtn:Event("OnClicked", self._OnBulletCoolDownRealBtnClicked, self, self._wtBulletCoolDownBtn)
    end
  end
  self._wtItemDetailContent = self:Wnd("wItemDetailContent", UIWidgetBase)
  self._wtContentSizeBox = self:Wnd("wContentSizeBox", UISizeBox)
  self._wtItemPoorWeaponBtn = self:Wnd("wItemPoorWeaponCheckBox", UIWidgetBase)
  self._wtItemPoorWeaponRealBtn = self._wtItemPoorWeaponBtn:Wnd("wWeaponDetailBtn_1", UIButton)
  self._wtItemPoorWeaponRealBtn:Event("OnClicked", self._OnPoorWeaponBtnClicked, self)
  self._wtCurrencyRichText = self:Wnd("wCurrencyText", UITextBlock)
  self._wBluePrintItem = self:Wnd("wBluePrintItem", UIWidgetBase)
  self._skinDesc = self:Wnd("DFTextBlock_713", UITextBlock)
  self._giftBg = self:Wnd("WBP_Itemview_Collections", UIWidgetBase)
  self._wticonItem = self:Wnd("wtIconItem", UIWidgetBase)
  self._wtExpirationSlot = self:Wnd("wtExpirationSlot", UIWidgetBase)
  self._wtExpirationSlot:Collapsed()
  self._wtOrnamentsPlusImg = self:Wnd("DFImage_152", UIImage)
  self._wtOrnamentsPlusText = self:Wnd("DFTextBlock_170", UITextBlock)
  self._wtOrnamentsPlusImg:Collapsed()
  self._wtOrnamentsPlusText:Collapsed()
  self._wtDetailButton = self:Wnd("Magnifier", DFCommonButtonOnly)
  if self._wtDetailButton then
    self._wtDetailButton:Event("OnClicked", self._OnDetailButtonCallBack, self)
    self._wtDetailButton:Collapsed()
  end
  self._wtDetailButton2 = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  if self._wtDetailButton2 then
    self._wtDetailButton2:Event("OnClicked", self._OnDetailButtonCallBack2, self)
    self._wtDetailButton2:Collapsed()
  end
  self._wtLimitInGame = self:Wnd("DFCanvasPanel_114", UIWidgetBase)
  self._wtTransBtnList = nil
  self._bFastEquippable = false
  self._bShowFullImg = true
  self._bShowBtn = true
  self._fOnShowModelPanelCallback = nil
  self._fTopLeftSlotInitCB = nil
  self._fTopBtnSlotInitCB = nil
  self._fMiddleBtnSlotInitCB = nil
  self._fBottomBtnSlotInitCB = nil
  self._fFloorBtnSlotInitCB = nil
  self._bInMp = false
  self._parent = nil
  self._bigTipsAlignWidget = self._wtItemDetailTitle
  self._bCollectionItem = false
  self._tradeMode = ETradeMode.Sell
  self.showNum = nil
  self.bOutBtn = false
  self._bNeedHideUnequipBulletBtn = false
  self._bPlayAnimOnShow = true
  self._bShowIconItem = true
  self.btnNum = 0
  self:InjectLua()
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    self:SetIsIgnoreWorldForceGc(true)
  end
  self.contentHeight = 0
  self._wtCommonDownload = self:Wnd("WBP_CommonDownload", LiteCommonDownload)
  self._wtInGameDownloadText = self:Wnd("DFTextBlock_76", UITextBlock)
  if self._wtInGameDownloadText then
    self._wtInGameDownloadText:Collapsed()
  end
end

-- Original source @ItemDetailView.lua, lines 215-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:Destroy]
ItemDetailView.Destroy = function(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:Release()
    self._autoScrollWidget = nil
  end
end

-- Original source @ItemDetailView.lua, lines 223-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:OnInitExtraData]
ItemDetailView.OnInitExtraData = function(self)
end

-- Original source @ItemDetailView.lua, lines 226-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:OnOpen]
ItemDetailView.OnOpen = function(self)
  self:_InitDetailViewTopLeftSlot()
  self:_InitDetailViewTopBtnSlot()
  self:_InitDetailViewMiddleBtnSlot()
  self:_InitDetailViewBottomBtnSlot()
  self:_InitDetailViewFloorBtnSlot()
  self:_InitAutoScrollWidget()
end

-- Original source @ItemDetailView.lua, lines 235-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:OnClose]
ItemDetailView.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self.wUnderContentSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._btnParentSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtExpirationSlot)
end

-- Original source @ItemDetailView.lua, lines 244-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:OnShow]
ItemDetailView.OnShow = function(self)
  Module.ItemDetail.Field:SetAdapterRaceHandle(self)
  self._autoScrollWidget:EnableComponent(true)
  if DFHD_LUA == 1 then
  elseif self._bPlayAnimOnShow then
    self:PlayWidgetAnim(self.WBP_ItemDetailView_in)
  end
  self:_AddEventListener()
end

-- Original source @ItemDetailView.lua, lines 259-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:OnHide]
ItemDetailView.OnHide = function(self)
  if Module.ItemDetail.Field:GetAdapterRaceHandle() == self then
    Module.ItemDetail.Field:SetAdapterRaceHandle(nil)
  end
  self._autoScrollWidget:EnableComponent(false)
  self:_RemoveEventListener()
end

-- Original source @ItemDetailView.lua, lines 281-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnWeaponDetailBtnClicked]
ItemDetailView.OnWeaponDetailBtnClicked = function(self)
  Facade.SoundManager:PlayUIAudioEvent(GlobalUIAudioRes.UIClick)
end

-- Original source @ItemDetailView.lua, lines 287-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnAdapterDetailBtnClicked]
ItemDetailView.OnAdapterDetailBtnClicked = function(self)
  Facade.SoundManager:PlayUIAudioEvent(GlobalUIAudioRes.UIClick)
  Module.WeaponAssembly:OpenPartStyleChangeView(self._itemStruct)
end

-- Original source @ItemDetailView.lua, lines 292-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_InternalSetBtnType]
ItemDetailView.InternalSetBtnType = function(self, btnIns, typeIndex)
  local bIsValid = isvalid(btnIns)
  if not bIsValid then
    logerror("btnIns is not Valid!")
    return
  end
  typeIndex = setdefault(typeIndex, 0)
  btnIns:SetCppValue("Type", typeIndex)
  btnIns:SetStyle()
end

-- Original source @ItemDetailView.lua, lines 304-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnItemBindBtnClicked]
ItemDetailView.OnItemBindBtnClicked = function(self, btnIns)
  loginfo("ItemDetailView:_OnItemBindBtnClicked")
  if not self._itemStruct then
    logerror("not self._itemStruct!")
    return
  end
  if self._itemStruct._bIsOnWeapon then
    loginfo("ItemDetailView:_OnItemBindBtnClicked bullet teammate bind icon is not clickable")
    return
  end

  local function fOnClose()
    self:_InternalSetBtnType(btnIns, 0)
  end

  local handle = Module.ItemDetail:OpenItemBindTips(self._itemStruct.bindType, btnIns, self._wtItemBindTipsAlignWidget, fOnClose, self._itemStruct)
  if handle then
    self:_InternalSetBtnType(btnIns, 1)
    loginfo("ItemDetailView:_OnItemBindBtnClicked 1")
  else
    self:_InternalSetBtnType(btnIns, 0)
    loginfo("ItemDetailView:_OnItemBindBtnClicked 2")
  end
end

-- Original source @ItemDetailView.lua, lines 330-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnItemBindBtnHovered]
ItemDetailView.OnItemBindBtnHovered = function(self, btnIns)
  self:_OnItemBindBtnClicked(btnIns)
end

-- Original source @ItemDetailView.lua, lines 339-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_TipsIsClose]
ItemDetailView.TipsIsClose = function(self, bClose)
  self:_InternalSetBtnType(self._wtItemBindBtn, 0)
  self:_InternalSetBtnType(self._wtItemTeamBindBtn, 0)
end

-- Original source @ItemDetailView.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnItemReadyBreakBindBtnClicked]
ItemDetailView.OnItemReadyBreakBindBtnClicked = function(self)
  Module.ItemDetail:OpenReadyBreakWeaponTips(self._wtItemBindBtn, self._wtItemBindTipsAlignWidget)
end

-- Original source @ItemDetailView.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnPoorWeaponBtnClicked]
ItemDetailView.OnPoorWeaponBtnClicked = function(self)
  Module.ItemDetail:OpenPoorWeaponTips(self._wtItemPoorWeaponBtn, self._wtItemBindTipsAlignWidget)
end

-- Original source @ItemDetailView.lua, lines 353-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnLimitHighValueRealBtnHovered]
ItemDetailView.OnLimitHighValueRealBtnHovered = function(self, btnIns)
  self:_OnLimitHighValueRealBtnClicked(btnIns)
end

-- Original source @ItemDetailView.lua, lines 362-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnLimitHighValueRealBtnClicked]
ItemDetailView.OnLimitHighValueRealBtnClicked = function(self, btnIns)
  if not self._itemStruct then
    logerror("not self._itemStruct!")
    return
  end

  local function fOnClose()
    self:_InternalSetBtnType(btnIns, 0)
  end

  local handle = Module.ItemDetail:OpenLimitHighValueTips(self._wtLimitHighValueBtn, self._wtItemBindTipsAlignWidget, fOnClose)
  if handle then
    self:_InternalSetBtnType(btnIns, 1)
  else
    self:_InternalSetBtnType(btnIns, 0)
  end
end

-- Original source @ItemDetailView.lua, lines 380-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnBulletCoolDownRealBtnHovered]
ItemDetailView.OnBulletCoolDownRealBtnHovered = function(self, btnIns)
  self:_OnBulletCoolDownRealBtnClicked(btnIns)
end

-- Original source @ItemDetailView.lua, lines 384-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnBulletCoolDownRealBtnUnHovered]
ItemDetailView.OnBulletCoolDownRealBtnUnHovered = function(self, btnIns)
  Module.ItemDetail:CloseItemCommonMiniTips(btnIns)
  self:_InternalSetBtnType(btnIns, 0)
end

-- Original source @ItemDetailView.lua, lines 389-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnBulletCoolDownRealBtnClicked]
ItemDetailView.OnBulletCoolDownRealBtnClicked = function(self, btnIns)
  if not self._itemStruct then
    logerror("not self._itemStruct!")
    return
  end

  local function fOnClose()
    self:_InternalSetBtnType(btnIns, 0)
  end

  local handle = Module.ItemDetail:OpenBulletCoolDownTips(self._wtBulletCoolDownBtn, self._wtItemBindTipsAlignWidget, fOnClose)
  if handle then
    self:_InternalSetBtnType(btnIns, 1)
  else
    self:_InternalSetBtnType(btnIns, 0)
  end
end

-- Original source @ItemDetailView.lua, lines 407-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnItemDetailViewHide]
ItemDetailView.OnItemDetailViewHide = function(self)
  self:Collapsed()
end

-- Original source @ItemDetailView.lua, lines 411-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnItemMove]
ItemDetailView.OnItemMove = function(self, itemMoveCmd)
  local item = itemMoveCmd.item
  if self._itemStruct and itemMoveCmd.Reason == PropChangeType.Modify and item and item.gid == self._itemStruct.gid then
    self._itemStruct = item
    self:_UpdateDetailViewImage()
    self:_UpdateDetailViewMiddleBtnSlot()
    self:_UpdateWeaponBluePrint()
    self:_SetItemPrice()
    self:_UpdateExpirationUI()
  end
end

-- Original source @ItemDetailView.lua, lines 423-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnAutpScrolled]
ItemDetailView.OnAutpScrolled = function(self, CurOffset)
  if 430 <= CurOffset then
    self._wtBtnPanel:SelfHitTestInvisible()
  elseif CurOffset < 430 then
    self._wtBtnPanel:Collapsed()
  end
end

-- Original source @ItemDetailView.lua, lines 431-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_InitAutoScrollWidget]
ItemDetailView.InitAutoScrollWidget = function(self)
  self._wtUpMask = self:Wnd("wtUpMask", CommonDragDropMask)
  self._wtUpMask:Collapsed()
  self._wtDownMask = self:Wnd("wtDownMask", CommonDragDropMask)
  self._wtDownMask:Collapsed()
  local param = {}
  param.upMask = self._wtUpMask
  param.downMask = self._wtDownMask
  param.scrollSpeed = DFMGlobalConst.GetDepositConstNumber("AutoScrollSpeed", 2)
  param.bindScrollBox = self._wtScrollBoxContent
  param.fScrollCallback = self._OnAutpScrolled
  param.scrollCaller = self
  self._autoScrollWidget = Module.CommonWidget:CreateScrollComponent(param, self)
  self._autoScrollWidget:SetSleepAndMove(0.3, 0.3, 2 * ItemConfig.DefaultItemViewSize)
end

-- Original source @ItemDetailView.lua, lines 450-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_AddEventListener]
ItemDetailView.AddEventListener = function(self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailViewHide, self._OnItemDetailViewHide, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(ItemDetailConfig.evtItemDetailTipsClose, self._TipsIsClose, self)
  ItemDetailLogic.BindWeaponDownloadHintRefresh(self)
  if REGION_OVERSEAS then
    self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleStateMaybeChanged, self._OnDownloadStateMaybeChanged, self)
  end
end

-- Original source @ItemDetailView.lua, lines 464-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_RemoveEventListener]
ItemDetailView.RemoveEventListener = function(self)
  ItemDetailLogic.UnbindWeaponDownloadHintRefresh(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailView.lua, lines 471-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_RefreshDownloadBtn]
ItemDetailView.RefreshDownloadBtn = function(self)
  if hasdestroy(self._wtCommonDownload) then
    return
  end
  if not self._itemStruct then
    self._wtCommonDownload:Collapsed()
    return
  end
  if self:_IsInAuctionContext() then
    self._wtCommonDownload:Collapsed()
    return
  end
  self._wtCommonDownload:InitByItemID(self._itemStruct.id)
end

-- Original source @ItemDetailView.lua, lines 489-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_IsInAuctionContext]
ItemDetailView.IsInAuctionContext = function(self)
  if not Facade.UIManager or not UIName2ID.AuctionMainPanel then
    return false
  end
  return Facade.UIManager:GetStackUIByUINavId(UIName2ID.AuctionMainPanel, false) ~= nil
end

-- Original source @ItemDetailView.lua, lines 498-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnDownloadStateMaybeChanged]
ItemDetailView.OnDownloadStateMaybeChanged = function(self, moduleKey, bDownloaded)
  self:_RefreshDownloadBtn()
end

-- Original source @ItemDetailView.lua, lines 503-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_InitDetailViewTopLeftSlot]
ItemDetailView.InitDetailViewTopLeftSlot = function(self)
  if self._fTopLeftSlotInitCB ~= nil then
    self._fTopLeftSlotInitCB()
  end
end

-- Original source @ItemDetailView.lua, lines 509-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_InitDetailViewTopBtnSlot]
ItemDetailView.InitDetailViewTopBtnSlot = function(self)
  if self._fTopBtnSlotInitCB ~= nil then
    self._fTopBtnSlotInitCB()
  end
end

-- Original source @ItemDetailView.lua, lines 519-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_InitDetailViewMiddleBtnSlot]
ItemDetailView.InitDetailViewMiddleBtnSlot = function(self)
  if self._fMiddleBtnSlotInitCB ~= nil then
    self._fMiddleBtnSlotInitCB()
  end
end

-- Original source @ItemDetailView.lua, lines 525-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_InitDetailViewBottomBtnSlot]
ItemDetailView.InitDetailViewBottomBtnSlot = function(self)
  if self._fBottomBtnSlotInitCB ~= nil then
    self._fBottomBtnSlotInitCB()
  end
end

-- Original source @ItemDetailView.lua, lines 531-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_InitDetailViewFloorBtnSlot]
ItemDetailView.InitDetailViewFloorBtnSlot = function(self)
  if self._fFloorBtnSlotInitCB ~= nil then
    self._fFloorBtnSlotInitCB()
  end
end

-- Original source @ItemDetailView.lua, lines 540-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateDetailViewTitle]
ItemDetailView.UpdateDetailViewTitle = function(self)
  self._wtItemDetailTitle:SetItemTitle(self._itemStruct)
end

-- Original source @ItemDetailView.lua, lines 544-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateDetailViewSubTitle]
ItemDetailView.UpdateDetailViewSubTitle = function(self)
  self._wtSubNameTxt:SetText(self._itemStruct.subName)
end

-- Original source @ItemDetailView.lua, lines 548-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateDividLine]
ItemDetailView.UpdateDividLine = function(self)
  if self._itemStruct.subName == "" or self._wtCurrencyRichText.Visibility == ESlateVisibility.Collapsed then
    if self._wtDividLine then
      self._wtDividLine:Collapsed()
    end
  elseif self._wtDividLine then
    self._wtDividLine:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailView.lua, lines 560-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateDetailViewImage]
ItemDetailView.UpdateDetailViewImage = function(self)
  logwarning("[BlackIronDlId][Fallback] ItemDetailView:_UpdateDetailViewImage ENTRY itemId=", self._itemStruct and self._itemStruct.id, " bShowFullImg=", tostring(self._bShowFullImg))
  if self._bShowFullImg then
    if self._itemStruct:IsWeaponFromItemType() then
      local RTIParam = FRTIParamData()
      RTIParam.bIsHandleWeaponSkinStaticIcon = false
      local renderItem, fallbackId = ItemDetailLogic.ResolveWarehouseRenderItem(self._itemStruct)
      logwarning("[BlackIronDlId][Fallback] ItemDetailView:_UpdateDetailViewImage WEAPON path SetItemIcon, itemId=", self._itemStruct.id, " renderItemId=", renderItem and renderItem.id, " fallbackId=", tostring(fallbackId))
      RuntimeIconTool.SetItemIcon(renderItem, self._wtItemIcon, RTIParam)
    elseif not ItemOperaTool.CheckRunWarehouseLogic() then
      local bUseSafeBoxSkin = false
      if self._itemStruct.InSlot and self._itemStruct.InSlot.SlotType == ESlotType.SafeBox then
        local safeBoxSkinID = Module.Looting:GetSafeBoxSkinID()
        if safeBoxSkinID ~= 0 then
          local itemAsset = ItemConfigTool.GetItemAssetById(safeBoxSkinID)
          if itemAsset then
            bUseSafeBoxSkin = true
            RuntimeIconTool.SetStaticIcon(itemAsset.itemIconPath, self._wtItemIcon)
          end
        end
      end
      if not bUseSafeBoxSkin then
        RuntimeIconTool.SetItemIcon(self._itemStruct, self._wtItemIcon)
      end
    else
      RuntimeIconTool.SetItemIcon(self._itemStruct, self._wtItemIcon)
    end
  end
end

-- Original source @ItemDetailView.lua, lines 594-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateExpirationUI]
ItemDetailView.UpdateExpirationUI = function(self)
  local bShow = ItemDetailLogic.IsExpiration(self._itemStruct)
  self._wtExpirationSlot:SetActive(bShow)
  if not bShow then
    return
  end
  local bIsValid = isvalid(self._wtExpirationTip)
  if not bIsValid then
    self:_CreateExpirationTip()
  end
  bIsValid = isvalid(self._wtExpirationTip) and self._wtExpirationTip.UpdateUI
  if not bIsValid then
    logerror("ItemDetailView:_UpdateExpirationUI -- self._wtExpirationTip: ", self._wtExpirationTip, " is not valid!!!")
    return
  end
  self._wtExpirationTip:UpdateUI(self._itemStruct)
end

-- Original source @ItemDetailView.lua, lines 615-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_CreateExpirationTip]
ItemDetailView.CreateExpirationTip = function(self)
  local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailExpirationTip, self._wtExpirationSlot, nil)
  local bIsValid = isvalid(weakUiIns)
  if not bIsValid then
    logerror("ItemDetailView:_UpdateExpirationUI -- Facade.UIManager:AddSubUI UIName2ID.ItemDetailContentExpirationTip: ", weakUiIns, " is not valid!!!")
    return
  end
  self._wtExpirationTip = getfromweak(weakUiIns)
end

-- Original source @ItemDetailView.lua, lines 657-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateDetailViewTopBtn]
ItemDetailView.UpdateDetailViewTopBtn = function(self)
  self._wtLabelMarkBtn:SetItem(self._itemStruct.id)
  local itemMainType = ItemHelperTool.GetMainTypeById(self._itemStruct.id)
  if not ItemDetailLogic.IsShowLabelMarkBtn(self._itemStruct) then
    self:SetLabelMarkBtnVisible(false)
  else
    self:SetLabelMarkBtnVisible(true)
  end
end

-- Original source @ItemDetailView.lua, lines 683-726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateItemSpace]
ItemDetailView.UpdateItemSpace = function(self)
  local length, height = self._itemStruct.length, self._itemStruct.width
  if length == 0 or height == 0 or ItemDetailLogic.IsCurrencyItem(self._itemStruct.id) or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == ItemConfig.EAdapterItemType.Pendant or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == EEquipmentType.SafeBox or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == EEquipmentType.KeyChain or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == 33 and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == 1 and ItemHelperTool.GetThirdTypeById(self._itemStruct.id) == 0 or self._bInMp then
    self._wtItemSpaceGrid:SetVisibility(ESlateVisibility.Collapsed)
    return
  else
    self._wtItemSpaceGrid:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  for idx = 0, 27 do
    local grid = self._wtItemSpaceGrid:GetChildAt(idx)
    grid:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White(30%)"))
  end
  if not self._itemStruct:GetFeature(EFeatureType.Weapon) then
    for h = 1, 4 do
      local sIdx = h * 7 - 1
      local grid = self._wtItemSpaceGrid:GetChildAt(sIdx)
      if grid then
        grid:Collapsed()
      end
    end
  else
    for idx = 0, 27 do
      local grid = self._wtItemSpaceGrid:GetChildAt(idx)
      grid:SelfHitTestInvisible()
    end
  end
  for h = 1, height do
    local sIdx = 7 * (h - 1)
    for idx = sIdx, sIdx + length - 1 do
      local grid = self._wtItemSpaceGrid:GetChildAt(idx)
      if grid then
        grid:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
      end
    end
  end
end

-- Original source @ItemDetailView.lua, lines 728-762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateTimeLimitItem]
ItemDetailView.UpdateTimeLimitItem = function(self)
  if not self._itemStruct:IsTimeLimitItem() then
    self._wtTimeLimitItem:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  self._wtTimeLimitItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local state, dayLeft, endTime = self._itemStruct:IsTimeLimitItemValid()
  local useDesc = ""
  if state == ETimeLimitState.UpToDate then
    if self._itemStruct.aginType == PropAgingType.AgingDuration then
      useDesc = string.format(Module.ItemDetail.Config.Loc.canUseTimerDesc, dayLeft)
    else
      useDesc = string.format(Module.ItemDetail.Config.Loc.canUseDateDesc, TimeUtil.TransUnixTimestamp2YYMMDDStr(endtime, "YY/MM/DD"))
      if dayLeft < 3 then
        self._wtTimeLimitItem:BpSetColor(true)
      else
        self._wtTimeLimitItem:BpSetColor(false)
      end
    end
  elseif state == ETimeLimitState.CanBeUsed then
    useDesc = StringUtil.PluralTextFormat(Module.ItemDetail.Config.Loc.canUseNumDesc, {
      NumOfUse = self._itemStruct.useCnt
    })
  else
    useDesc = Module.ItemDetail.Config.Loc.outOfDate
  end
  self._wtTimeLimitText:SetText(useDesc)
  if self._bShowBtn then
    self._bShowBtn = state ~= ETimeLimitState.OutOfDate
  end
end

-- Original source @ItemDetailView.lua, lines 764-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateDetailViewMiddleBtnSlot]
ItemDetailView.UpdateDetailViewMiddleBtnSlot = function(self)
  local itemFeature = self._itemStruct:GetFeature()
  if self._itemStruct.weight == nil then
    logbox("物品重量为空，请检查。物品id:", self._itemStruct.id)
    self._itemStruct.weight = 0
  end
  local displayWeight = self._itemStruct.GetSingleItemDisplayWeight and self._itemStruct:GetSingleItemDisplayWeight() or self._itemStruct.weight
  if math.abs((displayWeight or 0) - (self._itemStruct.weight or 0)) > 0.001 then
    logwarning(string.format("[WeightFix][ItemDetailView] id=%s num=%s self.weight=%s displayWeight=%s (corrected)", tostring(self._itemStruct.id), tostring(self._itemStruct.num), tostring(self._itemStruct.weight), tostring(displayWeight)))
  end
  if self._bInMp or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin or ItemDetailLogic.IsPrestige(self._itemStruct.id) or ItemDetailLogic.IsActivityItem(self._itemStruct.id) or ItemDetailLogic.IsCurrencyItem(self._itemStruct.id) or ItemDetailLogic.IsExpItem(self._itemStruct.id) or itemFeature and itemFeature.IsSafeBox and itemFeature:IsSafeBox() or itemFeature and itemFeature.IsKeyChain and itemFeature:IsKeyChain() or displayWeight == 0 then
    self._wtWeightText:SetVisibility(ESlateVisibility.Collapsed)
  else
    if displayWeight < 0.1 then
      self._wtWeightText:SetText(ItemDetailConfig.Loc.weigthMin)
    else
      self._wtWeightText:SetText(StringUtil.Key2StrFormat(ItemDetailConfig.Loc.weigth, {
        weight = MathUtil.GetNumberFormatStr(displayWeight, 2)
      }))
    end
    self._wtWeightText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  self:_UpdateItemSpace()
  self:_UpdateTimeLimitItem()
  self._wtItemReadyBreakBindBtn:SetVisibility(ESlateVisibility.Collapsed)
  local adapterFeature = self._itemStruct:GetFeature(EFeatureType.Adapter)
  if adapterFeature then
    local attackInfo = adapterFeature:GetAttackerInfo()
    if attackInfo and attackInfo.durabilty == 0 then
      self._wtItemBindBtn:SetVisibility(ESlateVisibility.Collapsed)
      self._wtItemTeamBindBtn:SetVisibility(ESlateVisibility.Collapsed)
      self._wtItemReadyBreakBindBtn:SetVisibility(ESlateVisibility.Visible)
    end
  end
  local rawPropInfo = self._itemStruct:GetRawPropInfo()
  local bWeaponRack = isvalid(rawPropInfo) and isvalid(rawPropInfo.weapon_rack) or false
  if self._bInMp or self._bCollectionItem or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Receiver and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == ItemConfig.EWeaponItemType.Melee or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == EEquipmentType.SafeBox or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == EEquipmentType.KeyChain or ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(self._itemStruct.id) == ItemConfig.EAdapterItemType.Pendant then
    self._wtItemBindBtn:SetVisibility(ESlateVisibility.Collapsed)
    self._wtItemTeamBindBtn:SetVisibility(ESlateVisibility.Collapsed)
    if self._wtItemTeamBindCountText then
      self._wtItemTeamBindCountText:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    local renderInfo = ItemDetailLogic.CalcBindIconRenderInfo(self._itemStruct, bWeaponRack)
    self._wtItemBindBtn:SetVisibility(renderInfo.bShowSelfBind and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
    self._wtItemTeamBindBtn:SetVisibility(renderInfo.bShowTeamBind and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
    if self._wtItemTeamBindCountText then
      if renderInfo.bShowTeamCount then
        self._wtItemTeamBindCountText:SetText(renderInfo.strTeamCountText)
        self._wtItemTeamBindCountText:SetVisibility(ESlateVisibility.HitTestInvisible)
        self._wtItemTeamBindBtn:SetHoverable(true)
      else
        self._wtItemTeamBindCountText:SetVisibility(ESlateVisibility.Collapsed)
        self._wtItemTeamBindBtn:SetHoverable(false)
      end
    end
  end
  local weaponFeature = self._itemStruct:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsShowPoorWeapon() and not self._bInMp then
    self._wtItemPoorWeaponBtn:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtItemPoorWeaponBtn:SetVisibility(ESlateVisibility.Collapsed)
  end
  local bShow = self._itemStruct:IsInGameUnCarryableToSafeBoxItem()
  local limitHighValueBtnVisibility = bShow and ESlateVisibility.Visible or ESlateVisibility.Collapsed
  self._wtLimitHighValueBtn:SetVisibility(limitHighValueBtnVisibility)
  if self._wtBulletCoolDownBtn then
    bShow = 0 < self._itemStruct:GetRemainingCooldown()
    local bulletCoolDownBtnVisibility = bShow and ESlateVisibility.Visible or ESlateVisibility.Collapsed
    self._wtBulletCoolDownBtn:SetVisibility(bulletCoolDownBtnVisibility)
  end
end

-- Original source @ItemDetailView.lua, lines 889-896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateDetailViewBottomBtnSlot]
ItemDetailView.UpdateDetailViewBottomBtnSlot = function(self, btnTypeList, btnNavId, addtionPanelSlot, loadFinishCallback, ...)
  self._btnTypeList = ItemDetailLogic.CreateItemDetailBtns(self._itemStruct, btnTypeList)
  if self._btnNavId == nil then
    self:InitContentBtnCfg(true, true, self._wtItemDetailContent, self._wtItemDetailContent:GetBtnWrapBox(), self._btnTypeList, UIName2ID.ItemDetailDFCommonButtonV3S1, addtionPanelSlot, loadFinishCallback, {
      ...
    })
  else
    self:InitContentBtnCfg(true, false, self._wtItemDetailContent, self._wtItemDetailContent:GetBtnWrapBox(), self._btnTypeList, self._btnNavId, addtionPanelSlot, loadFinishCallback, {
      ...
    })
  end
end

-- Original source @ItemDetailView.lua, lines 898-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateDetailViewOutContentSlot]
ItemDetailView.UpdateDetailViewOutContentSlot = function(self, itemStruct, btnTypeList, btnNavId, addtionPanelSlot, loadFinishCallback, ...)
  if not self.wUnderContentSlot then
    return
  end
  if self._bShowBtn == true and (not (self._btnTypeList and self._btnTypeList[1]) or self._btnTypeList[1] and not self._btnTypeList[1].bKeepSlotContentBtn) then
    Facade.UIManager:RemoveSubUIByParent(self, self.wUnderContentSlot)
    ItemDetailLogic.CreateItemDetailBtnsUI(itemStruct, self, self.wUnderContentSlot, btnTypeList, btnNavId, addtionPanelSlot, loadFinishCallback, ...)
  end
end

-- Original source @ItemDetailView.lua, lines 908-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:UpdateDetailViewOutContentSlotByAuctionBuyBtn]
ItemDetailView.UpdateDetailViewOutContentSlotByAuctionBuyBtn = function(self, itemStruct, btnTypeList, addtionPanelSlot, loadFinishCallback, ...)
  if self._wtDetailViewBtnIns then
    self._wtDetailViewBtnIns:OnInitExtraData(itemStruct, btnTypeList, addtionPanelSlot, ...)
    loadFinishCallback(self._wtDetailViewBtnIns)
  end
end

-- Original source @ItemDetailView.lua, lines 915-933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateOrnamentsPlusStyle]
ItemDetailView.UpdateOrnamentsPlusStyle = function(self)
  local itemMainType = ItemHelperTool.GetMainTypeById(self._itemStruct.id)
  local itemSubType = ItemHelperTool.GetSubTypeById(self._itemStruct.id)
  local level = ItemHelperTool.GetQualityTypeById(self._itemStruct.id)
  if itemMainType == EItemType.Adapter and itemSubType == ItemConfig.EAdapterItemType.Pendant and level == ItemDetailConfig.MysticalPendantPlusId then
    self._wtOrnamentsPlusImg:HitTestInvisible()
    local pendantDataRow = CollectionLogic.GetPendantDataRow(self._itemStruct.id)
    if pendantDataRow then
      local mysticalPendantSuitRow = CollectionLogic.GetMysticalPendantSuitRow(pendantDataRow.SeasonID)
      if mysticalPendantSuitRow then
        self._wtOrnamentsPlusImg:AsyncSetImagePath(mysticalPendantSuitRow.SeasonImg)
      end
    end
    self._wtOrnamentsPlusText:HitTestInvisible()
  else
    self._wtOrnamentsPlusImg:Collapsed()
    self._wtOrnamentsPlusText:Collapsed()
  end
end

-- Original source @ItemDetailView.lua, lines 935-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateLimitInGame]
ItemDetailView.UpdateLimitInGame = function(self)
  if self._wtLimitInGame then
    if ItemOperaTool.IsItemIDForbiddenToCarryOut(self._itemStruct.id) then
      self._wtLimitInGame:SelfHitTestInvisible()
    else
      local bShow = false
      if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
        local ownerPlayerId = self._itemStruct:GetOwnerPlayerId()
        local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
        if isvalid(playerState) and playerState:IsItemForbiddenToCarryOut(self._itemStruct.id, ownerPlayerId) then
          bShow = true
          self._wtLimitInGame:SelfHitTestInvisible()
        end
      end
      if not bShow then
        self._wtLimitInGame:Collapsed()
      end
    end
  end
end

-- Original source @ItemDetailView.lua, lines 956-958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:GetDetailContent]
ItemDetailView.GetDetailContent = function(self)
  return self._wtItemDetailContent
end

-- Original source @ItemDetailView.lua, lines 960-962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:GetBtnWrapBox]
ItemDetailView.GetBtnWrapBox = function(self)
  return self._wtItemDetailContent:GetBtnWrapBox()
end

-- Original source @ItemDetailView.lua, lines 983-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:UpdateItem].<upvalue:_IsWeaponLikeItemMainType>
ItemDetailView.UpdateItem = function(itemMainType)
  return itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver or itemMainType == EItemType.WeaponSkin or itemMainType == EItemType.PoorWeapon
end

-- Original source @ItemDetailView.lua, lines 997-1087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:UpdateItem]
ItemDetailView.UpdateItem__L997_1087 = function(self, itemStruct, bShowBtn, btnTypeList, btnNavId, addtionPanelSlot, loadFinishCallback, ...)
  self._itemStruct = itemStruct
  logwarning("[BlackIronDlId][Fallback] ItemDetailView:UpdateItem ENTRY itemId=", itemStruct and itemStruct.id, " bShowBtn=", tostring(bShowBtn))
  self._btnNavId = btnNavId
  self._btnTypeList = btnTypeList
  if bShowBtn ~= nil then
    self._bShowBtn = bShowBtn
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  self._bInMp = armedForceMode == EArmedForceMode.MP
  local itemFeature = self._itemStruct:GetFeature()
  if itemFeature.IsCollecionItem and itemFeature:IsCollecionItem() then
    self._bCollectionItem = true
  else
    self._bCollectionItem = false
  end
  self:SetDetailBtnVisible(false)
  self:SetDetailBtnVisible2(false)
  if (self._wtCommonDownload or self._wtInGameDownloadText) and self._itemStruct then
    local itemMainType = self._itemStruct.itemMainType or nil
    if _IsWeaponLikeItemMainType(itemMainType) then
      logwarning("[BlackIronDlId] ItemDetailView calling RefreshWeaponDownloadHint, itemID:", self._itemStruct and self._itemStruct.id)
      ItemDetailLogic.RefreshWeaponDownloadHint(self._wtCommonDownload, self._wtInGameDownloadText, self._itemStruct)
    elseif self._itemStruct.itemMainType == EItemType.Equipment and REGION_OVERSEAS then
      self:_RefreshDownloadBtn()
    elseif self._wtCommonDownload then
      self._wtCommonDownload:Collapsed()
    end
  end
  self:_UpdateDetailViewTitle()
  self:_UpdateDetailViewImage()
  self:_UpdateExpirationUI()
  self:_UpdateWeaponBluePrint()
  self:_SetItemPrice()
  self:_UpdateDetailViewSubTitle()
  self:_SetGiftBoxBg()
  self:_UpdateDetailViewTopBtn()
  self:_UpdateDetailViewMiddleBtnSlot()
  if bShowBtn then
    self._wtItemDetailContent:ResetContentBtnCfg()
    Facade.UIManager:RemoveSubUIByParent(self._wtItemDetailContent, self._wtItemDetailContent:GetBtnWrapBox())
    if self._wtItemDetailContent:GetBtnWrapBox2() then
      Facade.UIManager:RemoveSubUIByParent(self._wtItemDetailContent, self._wtItemDetailContent:GetBtnWrapBox2())
    end
    if not (self._btnTypeList and self._btnTypeList[1]) or self._btnTypeList[1] and not self._btnTypeList[1].bKeepSlotContentBtn then
      Facade.UIManager:RemoveSubUIByParent(self, self.wUnderContentSlot)
    end
    if not self.bOutBtn then
      self:_UpdateDetailViewBottomBtnSlot(self._btnTypeList, btnNavId, addtionPanelSlot, loadFinishCallback, ...)
    else
      self:_UpdateDetailViewOutContentSlot(self._itemStruct, self._btnTypeList, btnNavId, addtionPanelSlot, loadFinishCallback, ...)
    end
  else
    Facade.UIManager:RemoveSubUIByParent(self, self.wUnderContentSlot)
  end
  if self._wticonItem then
    if self._bShowIconItem then
      self._wticonItem:Visible()
    else
      self._wticonItem:Collapsed()
    end
    self._wtItemDetailContent:SetItem(self._itemStruct, true, nil, nil, self._bShowIconItem, self)
  else
    self._wtItemDetailContent:SetItem(self._itemStruct, true, nil, nil, true, self)
  end
  self:SetBigTipsAlignWidget(self._bigTipsAlignWidget)
  self:_UpdateOrnamentsPlusStyle()
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    self:_UpdateLimitInGame()
  end
  LogAnalysisTool.DoSendOpenItemDetailUILog(itemStruct.id)
  self._bFromPop = false
end

-- Original source @ItemDetailView.lua, lines 1089-1113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:UpdateTransBtn]
ItemDetailView.UpdateTransBtn = function(self, transBtnList)
  local parent = self:Wnd("DFNamedSlot_94")
  if not parent then
    return
  end
  if transBtnList and 0 < #transBtnList then
    parent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    if self._wtTransBtnList then
      self._wtTransBtnList:UpdateData(transBtnList)
    else
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailTransferBar, parent, nil)
      if weakUiIns and getfromweak(weakUiIns) then
        local uiIns = getfromweak(weakUiIns)
        if uiIns then
          self._wtTransBtnList = uiIns
          parent:AddChild(uiIns)
          self._wtTransBtnList:UpdateData(transBtnList)
          self.TransUISpacing = uiIns:Bp_GetSpacing()
        end
      else
        logerror("ItemDetailView:UpdateTransBtn:UIManager:AddSubUI: weakUiIns is nil!")
      end
    end
  else
    parent:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailView.lua, lines 1115-1122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:GetVisibleTransBtn]
ItemDetailView.GetVisibleTransBtn = function(self)
  local parent = self:Wnd("DFNamedSlot_94")
  if self._wtTransBtnList and parent and parent:IsVisible() then
    return self._wtTransBtnList
  end
  return nil
end

-- Original source @ItemDetailView.lua, lines 1124-1126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetTransBtnListPos]
ItemDetailView.SetTransBtnListPos = function(self, pos)
  self:Bp_SetTipPos(pos)
end

-- Original source @ItemDetailView.lua, lines 1129-1131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:GetSpacing]
ItemDetailView.GetSpacing = function(self)
  return self.TransUISpacing or 0
end

-- Original source @ItemDetailView.lua, lines 1134-1145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetBtnVisible]
ItemDetailView.SetBtnVisible = function(self, bShowBtn)
end

-- Original source @ItemDetailView.lua, lines 1147-1149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetIsOutBtnSlot]
ItemDetailView.SetIsOutBtnSlot = function(self, bOutBtn)
  self.bOutBtn = bOutBtn
end

-- Original source @ItemDetailView.lua, lines 1152-1154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetFastEquippable]
ItemDetailView.SetFastEquippable = function(self, bFastEquippable)
  self._bFastEquippable = bFastEquippable
end

-- Original source @ItemDetailView.lua, lines 1156-1158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:GetItem]
ItemDetailView.GetItem = function(self)
  return self._itemStruct
end

-- Original source @ItemDetailView.lua, lines 1162-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetTradeMode]
ItemDetailView.SetTradeMode = function(self, tradeMode)
  self._tradeMode = tradeMode
  self:_SetItemPrice()
end

-- Original source @ItemDetailView.lua, lines 1168-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetPriceVisible]
ItemDetailView.SetPriceVisible = function(self, bVisible)
  if self._bInMp then
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.Collapsed)
    self._wtDividLine:Collapsed()
    return
  end
  if bVisible then
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtCurrencyRichText:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:_UpdateDividLine()
end

-- Original source @ItemDetailView.lua, lines 1182-1185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetCustomShowNum]
ItemDetailView.SetCustomShowNum = function(self, showNum)
  self.showNum = showNum
  self:_SetItemPrice()
end

-- Original source @ItemDetailView.lua, lines 1187-1190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:ResetCustomShowNum]
ItemDetailView.ResetCustomShowNum = function(self)
  self.showNum = nil
  self:_SetItemPrice()
end

-- Original source @ItemDetailView.lua, lines 1192-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_SetItemPrice]
ItemDetailView.SetItemPrice = function(self, customRichText)
  local showItem = self._itemStruct
  local bShowPrice = ItemDetailLogic.IsShowPrice(self._itemStruct)
  if not bShowPrice then
    self:SetPriceVisible(bShowPrice)
    return
  end
  local bIsRedEnvelope = ItemDetailLogic.IsRedEnvelope(self._itemStruct)
  local realPrice = 0
  local showNum = self.showNum or showItem.num
  if bIsRedEnvelope then
    self._wtCurrencyRichText:SetText(ItemDetailLogic.GetRedEnvelopePriceRichText(showItem, 1, nil, nil, customRichText, nil, FVector2D(44, 44)))
    self:SetPriceVisible(true)
  elseif self._tradeMode == ETradeMode.Sell then
    realPrice = showItem:GetSingleSellPrice()
    self._wtCurrencyRichText:SetText(ShopHelperTool.GetDynamicGuidePriceRichTextByItemV3(showItem, 1, nil, nil, customRichText, nil, FVector2D(44, 44)))
    self:SetPriceVisible(realPrice ~= 0)
  elseif self._tradeMode == ETradeMode.ShowNum then
    self._wtCurrencyRichText:SetText(string.format(ItemDetailConfig.Loc.itemNum, showNum))
    self:SetPriceVisible(showNum ~= 0)
  else
    local bForceDefault = true
    realPrice = Server.ShopServer:GetShopBuyPriceByItem(showItem)
    self._wtCurrencyRichText:SetText(ShopHelperTool.GetShopBuyPriceRichTextByItemV2(showItem, 1, false, bForceDefault, customRichText))
    self:SetPriceVisible(realPrice ~= 0)
  end
end

-- Original source @ItemDetailView.lua, lines 1223-1242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_SetSkinDesc]
ItemDetailView.SetSkinDesc = function(self)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return
  end
  if not self._skinDesc then
    return
  end
  if ItemHelperTool.GetMainTypeById(self._itemStruct.id) == EItemType.WeaponSkin then
    local weaponInfo = Facade.TableManager:GetTable("WeaponSkin/WeaponSkinDataTable")
    local desc = weaponInfo[self._itemStruct.id].SkinDescription
    self._skinDesc:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._skinDesc:SetText(desc)
  else
    self._skinDesc:SetVisibility(ESlateVisibility.Collapsed)
  end
  self._skinDesc:Collapsed()
end

-- Original source @ItemDetailView.lua, lines 1244-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_SetGiftBoxBg]
ItemDetailView.SetGiftBoxBg = function(self)
  if not self._giftBg then
    return
  end
  local itemFeature = self._itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Reward and (itemFeature:IsUndecipheredBrick() or itemFeature:IsDecipheredBrick()) then
    self._giftBg:SelfHitTestInvisible()
    self._giftBg:PlayWidgetAnim(self._giftBg.WBP_Itemview_Collections_loop_real, 0)
  else
    self._giftBg:Collapsed()
  end
end

-- Original source @ItemDetailView.lua, lines 1259-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UpdateWeaponBluePrint]
ItemDetailView.UpdateWeaponBluePrint = function(self)
  local itemFeature = self._itemStruct and self._itemStruct:GetFeature(EFeatureType.Weapon) or nil
  if itemFeature and ItemHelperTool.GetMainTypeById(self._itemStruct.id) ~= EItemType.WeaponSkin then
    self._wBluePrintItem:ResetData()
    self._wBluePrintItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local weaponPropInfo = self._itemStruct:GetRawPropInfo()
    local isWeaponBP = itemFeature:IsEquipWeaponBP()
    local skinId = self._itemStruct:Get_PropInfo_Weapon_SkinID()
    local skinGId = self._itemStruct:Get_PropInfo_Weapon_SkinGUID()
    local desc = self._itemStruct:GetRawDescObj()
    if skinId ~= 0 then
      self._wBluePrintItem:SetWeaponSkinID(skinId)
      self._wBluePrintItem:SetShowStyle(Module.CommonWidget.Config.EIVWeaponBPShowStyle.NameAndShading)
      self._wBluePrintItem:fRefreshFunc()
      self._wBluePrintItem:SetShowType(3)
      if ItemHelperTool.GetThirdTypeById(skinId) == 0 and isvalid(desc) then
        local mysticalPropInfo = desc:GetSkinInfo()
        if mysticalPropInfo then
          local wearText = ItemConfigTool.GetMysticalWearConfig(mysticalPropInfo.Wear) or ""
          local rateText = ""
          local ratityID = ItemConfigTool.GetItemRatityID(mysticalPropInfo.MysticalId)
          if ItemConfigTool.GetItemQuality(skinId) == 5 and Module.Inventory.Config.MysticalSkinRarityTxtMapping[ratityID] then
            rateText = string.format("%s|", Module.Inventory.Config.MysticalSkinRarityTxtMapping[ratityID])
          end
          self._wBluePrintItem:SetMysticalInfo(string.format(Module.ItemDetail.Config.Loc.MysticalSkinWearAndRarity, rateText, wearText))
        end
      end
    else
      local bIsHaveBlueprint, skinDatas = Server.CollectionServer:IsHaveBlueprint(self._itemStruct.id)
      if bIsHaveBlueprint then
        self._wBluePrintItem:SetShowStyle(Module.CommonWidget.Config.EIVWeaponBPShowStyle.ShadingAndNoEquipText)
        self._wBluePrintItem:SetWeaponSkinsNumber(#skinDatas)
        self._wBluePrintItem:fRefreshFunc()
        self._wBluePrintItem:SetShowType(3)
      else
        self._wBluePrintItem:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
  elseif self._itemStruct and self._itemStruct.InSlot and self._itemStruct.InSlot.SlotType == ESlotType.SafeBox then
    local safeBoxSkinID = 0
    if ItemOperaTool.CheckRunWarehouseLogic() then
      safeBoxSkinID = Server.CollectionServer.safeboxInfoEquiped
    else
      safeBoxSkinID = Module.Looting:GetSafeBoxSkinID()
    end
    if safeBoxSkinID ~= 0 and tonumber(self._itemStruct.id) % 10 == 4 then
      self._wBluePrintItem:ResetData()
      self._wBluePrintItem:SetWeaponSkinID(safeBoxSkinID)
      self._wBluePrintItem:SetShowStyle(Module.CommonWidget.Config.EIVWeaponBPShowStyle.NameAndShading)
      self._wBluePrintItem:fRefreshFunc()
      self._wBluePrintItem:SetShowType(3)
      self._wBluePrintItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wBluePrintItem:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    self._wBluePrintItem:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailView.lua, lines 1333-1335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetCloseBtnVisible]
ItemDetailView.SetCloseBtnVisible = function(self, bShow)
  self._wtItemDetailTitle:SetCloseBtnVisible(bShow)
end

-- Original source @ItemDetailView.lua, lines 1337-1341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:MarkOpenFromPop]
ItemDetailView.MarkOpenFromPop = function(self, bFromPop)
  self._bFromPop = bFromPop
  self._wtItemDetailTitle:MarkOpenFromPop(bFromPop)
  self._wtItemDetailContent:MarkOpenFromPop(bFromPop)
end

-- Original source @ItemDetailView.lua, lines 1343-1345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetCloseBtnCallback]
ItemDetailView.SetCloseBtnCallback = function(self, callback)
  self._wtItemDetailTitle:SetCloseBtnCallback(callback)
end

-- Original source @ItemDetailView.lua, lines 1347-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetModelPanelShowCallback]
ItemDetailView.SetModelPanelShowCallback = function(self, callback)
  self._fOnShowModelPanelCallback = callback
end

-- Original source @ItemDetailView.lua, lines 1361-1367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetItemBindBtnInVisible]
ItemDetailView.SetItemBindBtnInVisible = function(self)
  self._wtItemBindBtn:SetVisibility(ESlateVisibility.Collapsed)
  self._wtItemTeamBindBtn:SetVisibility(ESlateVisibility.Collapsed)
  if self._wtItemTeamBindCountText then
    self._wtItemTeamBindCountText:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailView.lua, lines 1369-1383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetLabelMarkBtnVisible]
ItemDetailView.SetLabelMarkBtnVisible = function(self, bVisible)
  if Facade.GameFlowManager:IsInOBMode() then
    self._wtLabelMarkBtn:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  if self._bInMp then
    self._wtLabelMarkBtn:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  if bVisible then
    self._wtLabelMarkBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtLabelMarkBtn:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailView.lua, lines 1385-1387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:ResetContentBtnCfg]
ItemDetailView.ResetContentBtnCfg = function(self)
  self._wtItemDetailContent:ResetContentBtnCfg()
end

-- Original source @ItemDetailView.lua, lines 1389-1391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:InitContentBtnCfg]
ItemDetailView.InitContentBtnCfg = function(self, bShowBtn, bItemContentBtn, btnParent, btnParentSlot, btnTypeList, btnNavId, floorSlot, btnCreateFinished, btnExtraParams)
  self._wtItemDetailContent:InitContentBtnCfg(bShowBtn, bItemContentBtn, btnParent, btnParentSlot, btnTypeList, btnNavId, floorSlot, btnCreateFinished, btnExtraParams)
end

-- Original source @ItemDetailView.lua, lines 1397-1399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetKeyDurabilityVisible]
ItemDetailView.SetKeyDurabilityVisible = function(self, bVisible)
  self._wtItemDetailContent:SetKeyDurabilityVisible(bVisible)
end

-- Original source @ItemDetailView.lua, lines 1401-1406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetContentHeight]
ItemDetailView.SetContentHeight = function(self, contentHeight, sizeboxHeight)
  self.contentHeight = contentHeight
  self._wtContentSizeBox:SetMaxDesiredHeight(contentHeight)
  self.SizeBox = self:Wnd("wItemViewSizeBox", LuaUIBaseView)
  self.SizeBox:SetMaxDesiredHeight(sizeboxHeight)
end

-- Original source @ItemDetailView.lua, lines 1408-1410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetBtnNum]
ItemDetailView.SetBtnNum = function(self, btnNum)
  self.btnNum = btnNum
end

-- Original source @ItemDetailView.lua, lines 1412-1418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:UpdateNewContentSizeBoxHeight]
ItemDetailView.UpdateNewContentSizeBoxHeight = function(self)
  if IsHD() then
    self._wtContentSizeBox:SetMaxDesiredHeight(self.contentHeight - math.max(math.floor(self.btnNum / 2) * (88 + (self.btnNum - 1) * 8), 88))
  else
    self._wtContentSizeBox:SetMaxDesiredHeight(self.contentHeight - math.max(math.floor(self.btnNum / 2) * (72 + (self.btnNum - 1) * 8), 72))
  end
end

-- Original source @ItemDetailView.lua, lines 1420-1422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:ResetNewContentSizeBoxHeight]
ItemDetailView.ResetNewContentSizeBoxHeight = function(self)
  self._wtContentSizeBox:SetMaxDesiredHeight(self.contentHeight)
end

-- Original source @ItemDetailView.lua, lines 1424-1426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetSourceDescVisible]
ItemDetailView.SetSourceDescVisible = function(self, bVisible)
  self._wtItemDetailContent:SetSourceDescVisible(bVisible)
end

-- Original source @ItemDetailView.lua, lines 1428-1430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetUsePlaceDescVisible]
ItemDetailView.SetUsePlaceDescVisible = function(self, bVisible)
  self._wtItemDetailContent:SetUsePlaceDescVisible(bVisible)
end

-- Original source @ItemDetailView.lua, lines 1432-1434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetAdjustBtnPosWhenIconHide]
ItemDetailView.SetAdjustBtnPosWhenIconHide = function(self, bVisible)
  self._wtItemDetailContent:SetAdjustBtnPosWhenIconHide(bVisible)
end

-- Original source @ItemDetailView.lua, lines 1436-1438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetWeaponAdapterVisible]
ItemDetailView.SetWeaponAdapterVisible = function(self, bVisible)
  self._wtItemDetailContent:SetWeaponAdapterVisible(bVisible)
end

-- Original source @ItemDetailView.lua, lines 1440-1442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetWeaponBulletVisible]
ItemDetailView.SetWeaponBulletVisible = function(self, bVisible)
  self._wtItemDetailContent:SetWeaponBulletVisible(bVisible)
end

-- Original source @ItemDetailView.lua, lines 1444-1446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetWeaponBulletUnEquipVisible]
ItemDetailView.SetWeaponBulletUnEquipVisible = function(self, bVisible)
  self._wtItemDetailContent:SetWeaponBulletUnEquipVisible(bVisible)
end

-- Original source @ItemDetailView.lua, lines 1448-1450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetSourceInfo]
ItemDetailView.SetSourceInfo = function(self, sourceInfo)
  self._wtItemDetailContent:SetSourceInfo(sourceInfo)
end

-- Original source @ItemDetailView.lua, lines 1452-1454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetUsePlaceInfo]
ItemDetailView.SetUsePlaceInfo = function(self, usePlaceInfo)
  self._wtItemDetailContent:SetUsePlaceInfo(usePlaceInfo)
end

-- Original source @ItemDetailView.lua, lines 1456-1458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetAdapterDragState]
ItemDetailView.SetAdapterDragState = function(self, bCanDrag)
  self._wtItemDetailContent:SetAdapterDragState(bCanDrag)
end

-- Original source @ItemDetailView.lua, lines 1460-1462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetBlindBoxCallBack]
ItemDetailView.SetBlindBoxCallBack = function(self, callbackFunc)
  Module.ItemDetail.Field:SetBlindBoxCallBack(callbackFunc)
end

-- Original source @ItemDetailView.lua, lines 1464-1466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetAdapterTipsShowButtonState]
ItemDetailView.SetAdapterTipsShowButtonState = function(self, bTipsShowBtton)
  self._wtItemDetailContent:SetAdapterTipsShowButtonState(bTipsShowBtton)
end

-- Original source @ItemDetailView.lua, lines 1468-1470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetAdapterFastUnequipState]
ItemDetailView.SetAdapterFastUnequipState = function(self, bCanFastUnequip)
  self._wtItemDetailContent:SetAdapterFastUnequipState(bCanFastUnequip)
end

-- Original source @ItemDetailView.lua, lines 1472-1474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetOnPoorWeaponState]
ItemDetailView.SetOnPoorWeaponState = function(self, bOnPoorWeapon)
  self._wtItemDetailContent:SetOnPoorWeaponState(bOnPoorWeapon)
end

-- Original source @ItemDetailView.lua, lines 1477-1479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetWeaponShowState]
ItemDetailView.SetWeaponShowState = function(self, showState)
  self._wtItemDetailContent:SetWeaponShowState(showState)
end

-- Original source @ItemDetailView.lua, lines 1481-1483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetTitleDiffShow]
ItemDetailView.SetTitleDiffShow = function(self, bShow, bUp)
end

-- Original source @ItemDetailView.lua, lines 1486-1488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetFromItemView]
ItemDetailView.SetFromItemView = function(self, bFromItemDetailView)
  self._wtItemDetailContent:SetFromItemView(bFromItemDetailView)
end

-- Original source @ItemDetailView.lua, lines 1490-1493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:PlayInAnimation]
ItemDetailView.PlayInAnimation = function(self, bShow, bUp)
  self:StopAnimation(self.Anima_AutoIn)
  self:PlayAnimation(self.Anima_AutoIn, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
end

-- Original source @ItemDetailView.lua, lines 1495-1497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetDragPanel]
ItemDetailView.SetDragPanel = function(self, dragWidget, parent)
  self._wtItemDetailTitle:SetDragPanel(dragWidget, parent)
end

-- Original source @ItemDetailView.lua, lines 1499-1501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetCanDragState]
ItemDetailView.SetCanDragState = function(self, bCanDrag)
  self._wtItemDetailTitle:SetCanDragState(bCanDrag)
end

-- Original source @ItemDetailView.lua, lines 1503-1506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetBigTipsAlignWidget]
ItemDetailView.SetBigTipsAlignWidget = function(self, widget)
  self._bigTipsAlignWidget = widget
  self._wtItemDetailContent:SetBigTipsAlignWidget(widget)
end

-- Original source @ItemDetailView.lua, lines 1508-1510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetBulletDamge]
ItemDetailView.SetBulletDamge = function(self, damage, armorDamage)
  self._wtItemDetailContent:SetBulletDamge(damage, armorDamage)
end

-- Original source @ItemDetailView.lua, lines 1512-1520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:Reset]
ItemDetailView.Reset = function(self)
  self._bShowIconItem = true
  self._bigTipsAlignWidget = self._wtItemDetailTitle
  self._tradeMode = ETradeMode.Sell
  if self._wtBtnPanel and self._wtBtnPanel.Collapsed then
    self._wtBtnPanel:Collapsed()
  end
  self._wtItemDetailContent:Reset()
end

-- Original source @ItemDetailView.lua, lines 1539-1541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:BindTopLeftSlotInit]
ItemDetailView.BindTopLeftSlotInit = function(self, fInitCallBack)
  self._fTopLeftSlotInitCB = fInitCallBack
end

-- Original source @ItemDetailView.lua, lines 1543-1545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:BindTopBtntSlotInit]
ItemDetailView.BindTopBtntSlotInit = function(self, fInitCallBack)
  self._fTopBtnSlotInitCB = fInitCallBack
end

-- Original source @ItemDetailView.lua, lines 1547-1549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:BindMiddleBtnSlotInit]
ItemDetailView.BindMiddleBtnSlotInit = function(self, fInitCallBack)
  self._fMiddleBtnSlotInitCB = fInitCallBack
end

-- Original source @ItemDetailView.lua, lines 1551-1553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:BindBottomBtnSlotInit]
ItemDetailView.BindBottomBtnSlotInit = function(self, fInitCallBack)
  self._fBottomBtnSlotInitCB = fInitCallBack
end

-- Original source @ItemDetailView.lua, lines 1555-1557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:BindFloorBtnSlotInit]
ItemDetailView.BindFloorBtnSlotInit = function(self, fInitCallBack)
  self._fFloorBtnSlotInitCB = fInitCallBack
end

-- Original source @ItemDetailView.lua, lines 1560-1562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:GetContentSlot]
ItemDetailView.GetContentSlot = function(self)
  return self._wContentSlot
end

-- Original source @ItemDetailView.lua, lines 1564-1566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:ScrollToContentEnd]
ItemDetailView.ScrollToContentEnd = function(self)
  self._wtScrollBoxContent:ScrollToContentEnd()
end

-- Original source @ItemDetailView.lua, lines 1568-1570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:ScrollToContentStart]
ItemDetailView.ScrollToContentStart = function(self)
  self._wtScrollBoxContent:ScrollToContentStart()
end

-- Original source @ItemDetailView.lua, lines 1572-1650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnScrolled]
ItemDetailView.OnScrolled = function(self, CurOffset)
  if self._onContentScrollCallback then
    self._onContentScrollCallback(CurOffset)
  end
  if 430 <= CurOffset then
    self._wtBtnPanel:SelfHitTestInvisible()
  elseif CurOffset < 430 then
    self._wtBtnPanel:Collapsed()
  end
end

-- Original source @ItemDetailView.lua, lines 1652-1675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnInputTypeChanged]
ItemDetailView.OnInputTypeChanged = function(self, InputType)
  if not IsHD() then
    return
  end
  local bIsGamepad = InputType == EGPInputType.Gamepad
  loginfo("[ItemDetailView] _OnInputTypeChanged: bIsGamepad=", tostring(bIsGamepad), ", _isBtnPanelShowing=", tostring(self._isBtnPanelShowing), ", _isGamepadSizeBoxActive=", tostring(self._isGamepadSizeBoxActive))
  self._isAdjustingScroll = true
  self._isBtnPanelShowing = false
  self._isGamepadSizeBoxActive = false
  self._lastScrollOffset = nil
  self._wtBtnPanel:Collapsed()
  if self._wtTopPlaceholder and isvalid(self._wtTopPlaceholder) then
    self._wtTopPlaceholder:ClearHeightOverride()
  end
  self._wtScrollBoxContent:JumpToOffset(0)
  loginfo("[ItemDetailView] _OnInputTypeChanged: Reset scroll to 0")
  Timer.DelayCall(0, function()
    self._isAdjustingScroll = false
  end)
end

-- Original source @ItemDetailView.lua, lines 1677-1685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_RegisterInputTypeChangeListener]
ItemDetailView.RegisterInputTypeChangeListener = function(self)
  if not IsHD() then
    return
  end
  if not self._OnInputTypeChangedHandle then
    self._OnInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
end

-- Original source @ItemDetailView.lua, lines 1687-1696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_UnregisterInputTypeChangeListener]
ItemDetailView.UnregisterInputTypeChangeListener = function(self)
  if not IsHD() then
    return
  end
  if self._OnInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnInputTypeChangedHandle)
    self._OnInputTypeChangedHandle = nil
  end
end

-- Original source @ItemDetailView.lua, lines 1698-1709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetContentScrollCallback]
ItemDetailView.SetContentScrollCallback = function(self, callback)
  if self._onContentScrollCallback then
    self._wtScrollBoxContent:RemoveEvent("OnUserScrolled")
    self:_UnregisterInputTypeChangeListener()
  end
  if callback then
    self._wtScrollBoxContent:Event("OnUserScrolled", self._OnScrolled, self)
    self:_RegisterInputTypeChangeListener()
  end
  self._onContentScrollCallback = callback
end

-- Original source @ItemDetailView.lua, lines 1712-1714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetWeaponAttrOffset]
ItemDetailView.SetWeaponAttrOffset = function(self, weaponAttrOffset, weaponAttrAlignment)
  self._wtItemDetailContent:SetWeaponAttrOffset(weaponAttrOffset, weaponAttrAlignment)
end

-- Original source @ItemDetailView.lua, lines 1721-1723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetWeaponTipsShowDirection]
ItemDetailView.SetWeaponTipsShowDirection = function(self, direction)
  self._wtItemDetailContent:SetWeaponTipsShowDirection(direction)
end

-- Original source @ItemDetailView.lua, lines 1729-1731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:PlayBreathAnimSource]
ItemDetailView.PlayBreathAnimSource = function(self, btnType, times)
  self._wtItemDetailContent:PlayBreathAnimSource(btnType, times)
end

-- Original source @ItemDetailView.lua, lines 1735-1737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:StopBreathAnimSource]
ItemDetailView.StopBreathAnimSource = function(self, btnType)
  self._wtItemDetailContent:StopBreathAnimSource(btnType)
end

-- Original source @ItemDetailView.lua, lines 1739-1741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:AddToDetailContent]
ItemDetailView.AddToDetailContent = function(self, widget)
  self._wtItemDetailContent:AddToContent(widget)
end

-- Original source @ItemDetailView.lua, lines 1743-1745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:ResetDetailContent]
ItemDetailView.ResetDetailContent = function(self)
  self._wtItemDetailContent:ResetContent()
end

-- Original source @ItemDetailView.lua, lines 1748-1750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetDefaultContentVisible]
ItemDetailView.SetDefaultContentVisible = function(self, bVisible)
  self._wtItemDetailContent:SetVisibility(bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
end

-- Original source @ItemDetailView.lua, lines 1752-1754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetAssemblyQuickOperationInfo]
ItemDetailView.SetAssemblyQuickOperationInfo = function(self, fUnEquipWeaponBulletCallback)
  self._wtItemDetailContent:SetAssemblyQuickOperationInfo(fUnEquipWeaponBulletCallback)
end

-- Original source @ItemDetailView.lua, lines 1756-1758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:GetSourceWeakUIIns]
ItemDetailView.GetSourceWeakUIIns = function(self)
  return self._wtItemDetailContent:GetSourceWeakUIIns()
end

-- Original source @ItemDetailView.lua, lines 1767-1772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:IsShowIconItem]
ItemDetailView.IsShowIconItem = function(self, bShow)
  if not self._wticonItem then
    return
  end
  self._bShowIconItem = bShow
end

-- Original source @ItemDetailView.lua, lines 1774-1781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_ShowCollectTip]
ItemDetailView.ShowCollectTip = function(self)
  if self.collectTipHandle then
    self:_HideCollectTip()
  else
    local text = self._wtLabelMarkBtn._bMark and ItemDetailConfig.Loc.uncollectItem or ItemDetailConfig.Loc.collectItem
    self.collectTipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(text, self._wtDFTipsAnchor)
  end
end

-- Original source @ItemDetailView.lua, lines 1783-1788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_HideCollectTip]
ItemDetailView.HideCollectTip = function(self)
  if self.collectTipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self.collectTipHandle, self._wtDFTipsAnchor)
    self.collectTipHandle = nil
  end
end

-- Original source @ItemDetailView.lua, lines 1790-1793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnCollectBtnClicked]
ItemDetailView.OnCollectBtnClicked = function(self)
  self:_HideCollectTip()
  self:_ShowCollectTip()
end

-- Original source @ItemDetailView.lua, lines 1796-1800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetDetailBtnClickedCallback]
ItemDetailView.SetDetailBtnClickedCallback = function(self, fCallback, callerIns)
  if fCallback then
    self._detailBtnCallbackfunc = SafeCallBack(fCallback, callerIns)
  end
end

-- Original source @ItemDetailView.lua, lines 1802-1806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetDetailBtnClickedCallback2]
ItemDetailView.SetDetailBtnClickedCallback2 = function(self, fCallback, callerIns)
  if fCallback then
    self._detailBtnCallbackfunc2 = SafeCallBack(fCallback, callerIns)
  end
end

-- Original source @ItemDetailView.lua, lines 1808-1812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnDetailButtonCallBack]
ItemDetailView.OnDetailButtonCallBack = function(self)
  if self._detailBtnCallbackfunc then
    self._detailBtnCallbackfunc()
  end
end

-- Original source @ItemDetailView.lua, lines 1814-1818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:_OnDetailButtonCallBack2]
ItemDetailView.OnDetailButtonCallBack2 = function(self)
  if self._detailBtnCallbackfunc2 then
    self._detailBtnCallbackfunc2()
  end
end

-- Original source @ItemDetailView.lua, lines 1821-1829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetDetailBtnVisible]
ItemDetailView.SetDetailBtnVisible = function(self, bVisible)
  if self._wtDetailButton then
    if bVisible then
      self._wtDetailButton:SelfHitTestInvisible()
    else
      self._wtDetailButton:Collapsed()
    end
  end
end

-- Original source @ItemDetailView.lua, lines 1831-1839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetDetailBtnVisible2]
ItemDetailView.SetDetailBtnVisible2 = function(self, bVisible)
  if self._wtDetailButton2 then
    if bVisible then
      self._wtDetailButton2:SelfHitTestInvisible()
    else
      self._wtDetailButton2:Collapsed()
    end
  end
end

-- Original source @ItemDetailView.lua, lines 1841-1846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetNeedHideUnequipBulletBtnState]
ItemDetailView.SetNeedHideUnequipBulletBtnState = function(self, state)
  self._bNeedHideUnequipBulletBtn = state
  if self._wtItemDetailContent.SetNeedHideUnequipBulletBtnState then
    self._wtItemDetailContent:SetNeedHideUnequipBulletBtnState(state)
  end
end

-- Original source @ItemDetailView.lua, lines 1848-1851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetOpenFoldDetail]
ItemDetailView.SetOpenFoldDetail = function(self, bOpenFoldDetail)
  self._bOpenFoldDetail = bOpenFoldDetail
  self._wtItemDetailTitle:SetOpenFoldDetail(bOpenFoldDetail)
end

-- Original source @ItemDetailView.lua, lines 1853-1855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:SetStatePlayAnimOnShow]
ItemDetailView.SetStatePlayAnimOnShow = function(self, state)
  self._bPlayAnimOnShow = state
end

-- Original source @ItemDetailView.lua, lines 1857-1859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailView][string:AddOtherBtnList]
ItemDetailView.AddOtherBtnList = function(self, btnList)
  self._wtItemDetailContent:AddOtherBtnList(btnList)
end

return ItemDetailView
