-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView
-- Debug sources: @ShopChooseMerchantView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopChooseMerchantView = {}

-- Original source @ShopChooseMerchantView.lua, lines 17-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:Ctor]
ShopChooseMerchantView.Ctor = function(self)
  self._wtScrollGridMerchantBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox_merchant", self.OnGetMerchantItemCount, self.OnProcessMerchantItemWidget, self.OnMerchantItemsUpdateFinished)
  self._merchantIdList = {}
  self._PLAY_SHOW_ANIM_MAX_COUNT = 5
  self._CELL_ROW_COUNT = 1
  self._animStartDelayTime = self.BP_merchantInStartDelay or 0.05
  self._animDeltaTime = self.BP_merchantInDelta or 0.05
  self._showAnimFinishList = {}
  self._hideAnimFinishList = {}
  self._curSelectedIdx = 1
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  else
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.HideInfo)
  end
end

-- Original source @ShopChooseMerchantView.lua, lines 39-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnOpen]
ShopChooseMerchantView.OnOpen = function(self)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    local tab = Module.IrisSafeHouse.Config.MobileSOLChallengeMainPanelTabInfo[2]
    if tab then
      Module.CommonBar:RegStackUITopBarTitle(self, tab.name)
    end
  else
    Module.CommonBar:RegStackUITopBarTitle(self, Module.Shop.Config.Loc.MerchantTitle)
  end
end

-- Original source @ShopChooseMerchantView.lua, lines 52-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnShowBegin]
ShopChooseMerchantView.OnShowBegin = function(self)
  Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.GuideDepartmentOpened, true)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self.OnMerchantDataFresh, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtTimeChangeFresh, self.OnTimeChangeFresh, self)
  self._showAnimFinishList = {}
  self._hideAnimFinishList = {}
  self.bHideProcess = false
  Server.ShopServer:FreshMerchantsOnly(CreateCallBack(function(self)
    self:_FreshMerchantDataList()
  end, self))
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIShopChooseOpen)
  if IsHD() then
    self:_InitGamepadInputs()
  end
end

-- Original source @ShopChooseMerchantView.lua, lines 77-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnHideBegin]
ShopChooseMerchantView.OnHideBegin = function(self)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self.OnMerchantDataFresh)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtTimeChangeFresh, self.OnTimeChangeFresh)
  self._showAnimFinishList = {}
  self._hideAnimFinishList = {}
  self.bHideProcess = true
  self._wtScrollGridMerchantBox:RefreshAllItems()
  if IsHD() then
    self:_DisableGamepadInputs()
  end
end

-- Original source @ShopChooseMerchantView.lua, lines 95-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnActivate]
ShopChooseMerchantView.OnActivate = function(self)
end

-- Original source @ShopChooseMerchantView.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnDeactivate]
ShopChooseMerchantView.OnDeactivate = function(self)
  Module.CommonWidget:ClearIVCommonItemTemplateMini()
end

-- Original source @ShopChooseMerchantView.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnClose]
ShopChooseMerchantView.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ShopChooseMerchantView.lua, lines 110-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnGetMerchantItemCount]
ShopChooseMerchantView.OnGetMerchantItemCount = function(self)
  loginfo("ShopChooseMerchantView:OnGetMerchantItemCount")
  local count = #self._merchantIdList
  return count
end

-- Original source @ShopChooseMerchantView.lua, lines 116-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnProcessMerchantItemWidget]
ShopChooseMerchantView.OnProcessMerchantItemWidget = function(self, position, itemWidget)
  loginfo("ShopChooseMerchantView:OnProcessMerchantItemWidget", position, itemWidget)
  local mid = self._merchantIdList[position + 1]
  if mid then
    self._curSelectedIndex = position
    itemWidget:FreshMerchantByMid(mid)
    local rowIdx = position / self._CELL_ROW_COUNT
    if self.bHideProcess then
      if rowIdx < self._PLAY_SHOW_ANIM_MAX_COUNT and not self._showAnimFinishList[position] then
        itemWidget:PlayHideAni(rowIdx * self._animDeltaTime + self._animStartDelayTime)
        self._showAnimFinishList[position] = true
      end
    elseif rowIdx < self._PLAY_SHOW_ANIM_MAX_COUNT and not self._hideAnimFinishList[position] then
      itemWidget:PlayShowAni(rowIdx * self._animDeltaTime + self._animStartDelayTime)
      self._hideAnimFinishList[position] = true
    end
    local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.merchantId)
    if specGuideItemInfo and mid == tonumber(specGuideItemInfo[1]) then
      Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyShopChoose, itemWidget)
    end
  else
    logwarning("Missing type info for position", position)
  end
end

-- Original source @ShopChooseMerchantView.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnMerchantItemsUpdateFinished]
ShopChooseMerchantView.OnMerchantItemsUpdateFinished = function(self)
  self:ScrollToMerchantReddot()
end

-- Original source @ShopChooseMerchantView.lua, lines 155-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:ScrollToMerchantReddot]
ShopChooseMerchantView.ScrollToMerchantReddot = function(self)
  if self._merchantIdList then
    local data2 = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Shop, "DoRaffle")
    for idx, id in ipairs(self._merchantIdList) do
      local key = string.format("NewUnlock_Merchant%s", id)
      local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Shop, key)
      if data and data:GetReddotFlag() then
        self._wtScrollGridMerchantBox:ScrollToItem(idx - 1, true, true, 10, 0, false)
        return
      end
    end
    if data2 and data2:GetReddotFlag() then
      self._wtScrollGridMerchantBox:ScrollToItem(Module.Shop.Config.ResearchMerchantId - 1, true, true, 10, 0, false)
    end
  end
end

-- Original source @ShopChooseMerchantView.lua, lines 172-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnAnimFinished]
ShopChooseMerchantView.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Shop_ChooseMerchantView_in then
    Module.Shop.Config.evtShopChooseOpenFinish:Invoke()
  end
end

-- Original source @ShopChooseMerchantView.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnMerchantDataFresh]
ShopChooseMerchantView.OnMerchantDataFresh = function(self)
  self:_FreshMerchantDataList()
end

-- Original source @ShopChooseMerchantView.lua, lines 186-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:_FreshMerchantDataList]
ShopChooseMerchantView.FreshMerchantDataList = function(self)
  self._merchantIdList = Server.ShopServer:GetMerchantIdList()
  self.bHideProcess = false
  self._wtScrollGridMerchantBox:RefreshAllItems()
end

-- Original source @ShopChooseMerchantView.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnCloseDetailBtnClick]
ShopChooseMerchantView.OnCloseDetailBtnClick = function(self)
  self._wtCanvasVipCardDetail:Collapsed()
end

-- Original source @ShopChooseMerchantView.lua, lines 197-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:OnInfoBtnClick]
ShopChooseMerchantView.OnInfoBtnClick = function(self)
  local fOnLoadFinished = CreateCallBack(function(self, uiIns)
    Module.CommonBar:SetInfoBtnVisible(false)
    Module.CommonBar:BindInfoHandler(nil)
    uiIns:AddCloseCallBack(function()
      Module.CommonBar:SetInfoBtnVisible(true)
      Module.CommonBar:BindInfoHandler(self.OnInfoBtnClick, self)
    end)
  end, self)
  Facade.UIManager:AsyncShowUI(UIName2ID.ShopPopInstruction, fOnLoadFinished)
end

-- Original source @ShopChooseMerchantView.lua, lines 210-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:_InitGamepadInputs]
ShopChooseMerchantView.InitGamepadInputs = function(self)
  if not self:IsVisible() then
    return
  end
  self:_DisableGamepadInputs()
  if not self._navGroup then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self, self, "Hittest")
    self._navGroup:AddNavWidgetToArray(self._wtScrollGridMerchantBox)
    self._navGroup:SetAnalogCursorStickySlowdownFactor(1.0)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroup)
  end
end

-- Original source @ShopChooseMerchantView.lua, lines 227-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseMerchantView][string:_DisableGamepadInputs]
ShopChooseMerchantView.DisableGamepadInputs = function(self)
  if self._navGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
end

return ShopChooseMerchantView
