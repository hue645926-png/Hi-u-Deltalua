-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox
-- Debug sources: @ShopDropDownBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopDropDownBox = {}

-- Original source @ShopDropDownBox.lua, lines 28-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:Ctor]
ShopDropDownBox.Ctor = function(self)
  self._wtShopDropDownBox = UIUtil.WndDropDownBox(self, "WBP_DFCommonDropDownBox", self._OnDroDownItemIdxChanged)
  self.sortTabTxtList = {}
  if IsHD() then
    if self._wtShopDropDownBox.MenuAnchor then
      self._wtShopDropDownBox:Event("PostOnMenuOpenChanged_GamepadUsed", self._OnShopDropToggled, self)
    end
    local wtKeyIconBox = self._wtShopDropDownBox:Wnd("DFCommonCheckButton", UIWidgetBase):Wnd("wtKeyIcon", HDKeyIconBox)
    if wtKeyIconBox then
      wtKeyIconBox:Visible()
      wtKeyIconBox:SetOnlyDisplayOnGamepad(true)
      wtKeyIconBox:InitByDisplayInputActionName("OpenDropDownBox", true, 0, true)
    end
  end
end

-- Original source @ShopDropDownBox.lua, lines 48-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:OnInitExtraData]
ShopDropDownBox.OnInitExtraData = function(self)
end

-- Original source @ShopDropDownBox.lua, lines 54-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:OnShowBegin]
ShopDropDownBox.OnShowBegin = function(self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopOptTypeChanged, self.OnShopOptTypeChanged, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopFinished, self.OnShopFinished, self)
  self:AddLuaEvent(Server.ShopMysteryServer.Events.evtMysteryShopFinished, self.OnMysteryShopFinished, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopItemReGenerated, self.RefreshShopOrMysteryItems, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtTimeChangeFresh, self.RefreshShopOrMysteryItems, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.RefreshShopOrMysteryItems, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.RefreshShopOrMysteryItems, self)
  self:AddLuaEvent(Module.Shop.Config.evtCurMerchanLabelIdChanged, self.OnCurMerchanLabelIdChanged, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected, self)
  self:SetArrowDirection()
  if IsHD() then
    self:_InitGamepadInputs()
  end
end

-- Original source @ShopDropDownBox.lua, lines 75-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:OnHideBegin]
ShopDropDownBox.OnHideBegin = function(self)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopOptTypeChanged, self.OnShopOptTypeChanged)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopFinished, self.OnShopFinished)
  self:RemoveLuaEvent(Server.ShopMysteryServer.Events.evtMysteryShopFinished, self.OnMysteryShopFinished)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopItemReGenerated, self.RefreshShopOrMysteryItems)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtTimeChangeFresh, self.RefreshShopOrMysteryItems)
  self:RemoveLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.RefreshShopOrMysteryItems)
  self:RemoveLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.RefreshShopOrMysteryItems)
  self:RemoveLuaEvent(Module.Shop.Config.evtCurMerchanLabelIdChanged, self.OnCurMerchanLabelIdChanged)
  self:RemoveLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected)
  if IsHD() then
    self:_DisableGamepadInputs()
  end
end

-- Original source @ShopDropDownBox.lua, lines 98-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:SetArrowDirection]
ShopDropDownBox.SetArrowDirection = function(self)
  if self._wtShopDropDownBox and self._wtShopDropDownBox.BP_SetType then
    if DFHD_LUA == 1 then
      self._wtShopDropDownBox:BP_SetType(false)
    else
      self._wtShopDropDownBox:BP_SetType(true)
    end
  end
end

-- Original source @ShopDropDownBox.lua, lines 108-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_OnDroDownItemIdxChanged]
ShopDropDownBox.OnDroDownItemIdxChanged = function(self, curActiveIndex, lastActiveIndex)
  self:SendLogAnalysis()
  Module.Shop.Field:SetCurSelectedShopItem(nil)
  local labelNo1Idx, labelNo2Idx = Module.Shop.Field:GetCurSelectedLabelIdx()
  Module.Shop.Field:SetCurSelectedLabelIdx(labelNo1Idx, curActiveIndex + 1)
  self:SetArrowDirection()
end

-- Original source @ShopDropDownBox.lua, lines 116-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:SendLogAnalysis]
ShopDropDownBox.SendLogAnalysis = function(self)
  local buttonId
  local labelNo1 = Module.Shop.Field:GetCurSelectedLabelNoID()
  if labelNo1 then
    buttonId = ELabelNo12ButtonId[labelNo1]
    if buttonId then
      LogAnalysisTool.SignButtonClicked(buttonId)
    else
      logerror("ShopDropDownBox:SendLogAnalysis()" .. labelNo1 .. "没有找到对应的按钮ID")
    end
  end
end

-- Original source @ShopDropDownBox.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:RefreshTabAndShopList]
ShopDropDownBox.RefreshTabAndShopList = function(self, shopOptType)
  self:GenLiveTabList()
  self:RefreshShopOrMysteryItems()
end

-- Original source @ShopDropDownBox.lua, lines 134-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:OnCurMerchanLabelIdChanged]
ShopDropDownBox.OnCurMerchanLabelIdChanged = function(self, labelNo1Id, labelNo2Id)
  local curLabelNo1ID = Module.Shop.Field:GetCurSelectedLabelNoID()
  if curLabelNo1ID and (self._labelNo1ID ~= curLabelNo1ID or self._labelNo2ID ~= labelNo2Id) then
    self:GenLiveTabList()
    self:RefreshShopOrMysteryItems()
  end
end

-- Original source @ShopDropDownBox.lua, lines 142-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:GenLiveTabList]
ShopDropDownBox.GenLiveTabList = function(self)
  local curShopFlitType = Module.Shop.Field:GetShopMainFlitType()
  if curShopFlitType == EShopFlitType.FliterFunction then
    local fShopItemFilterFunc = Module.Shop.Field:GetShopItemFliterFunc()
    self:_PreInitSubTabListByFlitFunc(fShopItemFilterFunc)
  elseif curShopFlitType == EShopFlitType.ExchangeId then
    local curTargetExchangeId = Module.Shop.Field:GetTargetExchangeId()
    self:_PreInitSubTabListByExchangeId(curTargetExchangeId)
  elseif curShopFlitType == EShopFlitType.MerchantId then
    local curTargetMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
    self:_PreInitSubTabListByMerchantId(curTargetMerchantId)
  end
  self._labelNo1ID, self._labelNo2ID = Module.Shop.Field:GetCurSelectedLabelNoID()
  self._merchantId = Module.Shop.Field:GetCurTargetMerchantId()
end

-- Original source @ShopDropDownBox.lua, lines 167-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_PreInitSubTabListByFlitFunc]
ShopDropDownBox.PreInitSubTabListByFlitFunc = function(self, fShopItemFilterFunc)
  if fShopItemFilterFunc then
    UIUtil.InitDropDownBox(self._wtShopDropDownBox, {
      Module.Shop.Config.Loc.ExchangeFliter
    }, {}, 0)
  end
end

-- Original source @ShopDropDownBox.lua, lines 173-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_PreInitSubTabListByExchangeId]
ShopDropDownBox.PreInitSubTabListByExchangeId = function(self, curTargetExchangeId)
  if curTargetExchangeId then
    local shopItem = Server.ShopServer:GetShopItemByExchangeId(curTargetExchangeId)
    local curTargetMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
    assertlog(curTargetMerchantId == shopItem.merchantId, "要跳转的商品不符合当前选中商人,请检查")
    self:_CommonInitSubTabListByParams(curTargetMerchantId, shopItem)
  end
end

-- Original source @ShopDropDownBox.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_PreInitSubTabListByMerchantId]
ShopDropDownBox.PreInitSubTabListByMerchantId = function(self, curTargetMerchantId)
  self:_CommonInitSubTabListByParams(curTargetMerchantId)
end

-- Original source @ShopDropDownBox.lua, lines 186-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_CommonInitSubTabListByParams]
ShopDropDownBox.CommonInitSubTabListByParams = function(self, curTargetMerchantId, shopItem)
  if curTargetMerchantId then
    local sortLabelNo1DataList = Module.Shop.Field:GetSortLabelNo1DataListByMid(curTargetMerchantId)
    local bNeedFindJumpIdx = shopItem ~= nil
    local labelNo1Idx, labelNo2Idx = Module.Shop.Field:GetCurSelectedLabelIdx()
    local defaultSubIdx = labelNo2Idx
    local sortTabTxtList = {}
    for mainIdx, sortLabelNo1Data in ipairs(sortLabelNo1DataList) do
      local mainId = sortLabelNo1Data.mainId
      local pageInfoRowList = sortLabelNo1Data.pageInfoRowList
      if labelNo1Idx == mainIdx then
        local length = #pageInfoRowList
        if 1 < length then
          for subIdx, pageInfoRow in ipairs(pageInfoRowList) do
            local subId = pageInfoRow.LabelNo2
            local labelNo2Name = pageInfoRow.LabelNo2Name
            table.insert(sortTabTxtList, labelNo2Name)
            if bNeedFindJumpIdx and subId ~= 0 and shopItem.labelNo1 == mainId and shopItem.labelNo2 == subId then
              defaultSubIdx = subIdx
              bNeedFindJumpIdx = false
              logwarning("ShopModuleJump 当前需要跳转到目标页签[父子]：", mainIdx, subIdx)
            end
          end
        elseif bNeedFindJumpIdx and shopItem.labelNo1 == mainId then
          defaultSubIdx = 1
          bNeedFindJumpIdx = false
          logwarning("ShopModuleJump 当前需要跳转到目标页签[只有父]：", mainIdx, 1)
        end
      end
    end
    if 0 < #sortTabTxtList then
      UIUtil.InitDropDownBox(self._wtShopDropDownBox, sortTabTxtList, {}, defaultSubIdx - 1)
      self._wtShopDropDownBox.DFCommonCheckButton:SetIsShowIcon(true)
      self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      UIUtil.InitDropDownBox(self._wtShopDropDownBox, {
        Module.Shop.Config.Loc.ShopLabel2First
      }, {}, 0)
      self._wtShopDropDownBox.DFCommonCheckButton:SetIsShowIcon(false)
      self:SetVisibility(ESlateVisibility.Collapsed)
    end
    Module.Shop.Config.evtShopDropDownListGen:Invoke(sortTabTxtList)
    self.sortTabTxtList = sortTabTxtList
  end
end

-- Original source @ShopDropDownBox.lua, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:RefreshMysteryShopItems]
ShopDropDownBox.RefreshMysteryShopItems = function(self)
  Server.ShopMysteryServer:FreshMysteryShopItems()
end

-- Original source @ShopDropDownBox.lua, lines 244-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:OnShopOptTypeChanged]
ShopDropDownBox.OnShopOptTypeChanged = function(self, optType)
  if not Module.Shop.Field:GetTargetExchangeId() then
    self:GenLiveTabList()
    self:RefreshShopOrMysteryItems()
  end
end

-- Original source @ShopDropDownBox.lua, lines 251-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_OnRelayConnected]
ShopDropDownBox.OnRelayConnected = function(self)
  logwarning("ShopDropDownBox:_OnRelayConnected 刷新当前商品列表")
  self:RefreshShopOrMysteryItems()
end

-- Original source @ShopDropDownBox.lua, lines 256-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:RefreshShopOrMysteryItems]
ShopDropDownBox.RefreshShopOrMysteryItems = function(self)
  local isMystery = Module.Shop.Field:GetIsMystery()
  if isMystery then
    self:RefreshMysteryShopItems()
  else
    self:RefreshShopItems()
  end
end

-- Original source @ShopDropDownBox.lua, lines 266-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:RefreshShopItems]
ShopDropDownBox.RefreshShopItems = function(self)
  local labelNo1Idx, labelNo2Idx = Module.Shop.Field:GetCurSelectedLabelIdx()
  self:_FetchShopItemsByTab(labelNo1Idx, labelNo2Idx)
end

-- Original source @ShopDropDownBox.lua, lines 271-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_FetchShopItemsByTab]
ShopDropDownBox.FetchShopItemsByTab = function(self, labelNo1Idx, labelNo2Idx)
  local fShopItemFilterFunc = Module.Shop.Field:GetShopItemFliterFunc()
  if fShopItemFilterFunc then
    logwarning("_FetchShopItemsByTab 筛选兑换")
    local allPageIdList = Module.Shop.Field:GetAllTabPageIdList()
    Server.ShopServer:FreshFliterPageShopItems(allPageIdList, fShopItemFilterFunc)
  else
    local curLabelNo1, curLabelNo2 = Module.Shop.Field:GetCurSelectedLabelNoID()
    curLabelNo2 = labelNo2Idx == 1 and 0 or curLabelNo2
    Server.ShopServer:FreshPageShopItems(curLabelNo1, curLabelNo2)
  end
end

-- Original source @ShopDropDownBox.lua, lines 293-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:OnShopFinished]
ShopDropDownBox.OnShopFinished = function(self, singlePropMsg)
  if singlePropMsg.bSuccess then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIShopBuySuccess)
  else
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIShopBuyError)
  end
end

-- Original source @ShopDropDownBox.lua, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:OnMysteryShopFinished]
ShopDropDownBox.OnMysteryShopFinished = function(self, singleMysteryPropMsg)
  self:RefreshMysteryShopItems()
end

-- Original source @ShopDropDownBox.lua, lines 311-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_InitGamepadInputs]
ShopDropDownBox.InitGamepadInputs = function(self)
  if not self:IsVisible() then
    return
  end
  self:_DisableGamepadInputs()
end

-- Original source @ShopDropDownBox.lua, lines 331-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_DisableGamepadInputs]
ShopDropDownBox.DisableGamepadInputs = function(self)
  self:_OnShopDropToggled(false)
end

-- Original source @ShopDropDownBox.lua, lines 340-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:_OnShopDropToggled]
ShopDropDownBox.OnShopDropToggled = function(self, bOpen)
  if bOpen then
    if not self._dropNavGroup then
      self._dropNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtShopDropDownBox.ScrollGridBox, self._wtShopDropDownBox, "Hittest")
      self._dropNavGroup:AddNavWidgetToArray(self._wtShopDropDownBox.ScrollGridBox)
      self._dropNavGroup:SetScrollRecipient(self._wtShopDropDownBox.ScrollGridBox)
      self._dropNavGroup:MarkIsStackControlGroup()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._dropNavGroup)
    end
    if not self._closeDropHandle then
      self._closeDropHandle = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._wtShopDropDownBox.CloseMenu, self._wtShopDropDownBox, EDisplayInputActionPriority.UI_Pop)
    end
  else
    if self._dropNavGroup then
      WidgetUtil.RemoveNavigationGroup(self._wtShopDropDownBox)
      self._dropNavGroup = nil
    end
    if self._closeDropHandle then
      self:RemoveInputActionBinding(self._closeDropHandle)
      self._closeDropHandle = nil
    end
  end
end

-- Original source @ShopDropDownBox.lua, lines 367-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopDropDownBox][string:ShowOrCloseMenu]
ShopDropDownBox.ShowOrCloseMenu = function(self)
  if self._wtShopDropDownBox:IsMenuShow() then
    self._wtShopDropDownBox:CloseMenu()
  else
    self._wtShopDropDownBox:OpenMenu()
  end
end

return ShopDropDownBox
