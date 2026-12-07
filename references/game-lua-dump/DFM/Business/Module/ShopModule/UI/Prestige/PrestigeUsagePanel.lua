-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel
-- Debug sources: @PrestigeUsagePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrestigeUsagePanel = {}

-- Original source @PrestigeUsagePanel.lua, lines 20-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:Ctor]
PrestigeUsagePanel.Ctor = function(self)
  local fCallbackIns = CreateCallBack(self.OnCloseBtnClicked, self)
  self._wtPopWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  self._wtPopWindow:BindCloseCallBack(fCallbackIns)
  self._wtImgMerchant = self:Wnd("wtImage_merchant", UIImage)
  self._wtTbCenterType = self:Wnd("wtTextBlock_centerType", UITextBlock)
  self._wtTbPrestigeLv = self:Wnd("wtTbPrestigeLv", UITextBlock)
  self._wtTbPrestigePreviewLv = self:Wnd("wtTbPrestigePreviewLv", UITextBlock)
  self._wtTbLvPercent = self:Wnd("wtTextBlock_LvPercent", UITextBlock)
  self._wtImgPrestige = self:Wnd("wtImage_prestige", UIImage)
  self._wtDFProgressBar = self:Wnd("WBP_DFCommonProgressBarV1", DFCommonProgressBarOnly)
  if self._wtDFProgressBar then
    self._wtPbPrestige = self._wtDFProgressBar.wtCommonProgressBar
    self._wtPbPrestige:SetType(2)
  end
  self._wtTaskContainer = self:Wnd("WBP_Prestige_TrainBox_Task", PrestigeUsageContainerView)
  self._wtUsageContainer = self:Wnd("WBP_Prestige_TrainBox_Use", PrestigeUsageContainerView)
  self._wtEmptySlot = self:Wnd("EmptySlot", UIWidgetBase)
  self._wtScrollGridBoxShop = UIUtil.WndScrollBox(self, "DFScrollGridBox_shopUnlock", self._OnGetItemCount, self._OnProcessItemWidget)
  self._curPreviewUnlockSItems = {}
  self._curSelectedIndex = -1
  self._DFVerticalBox_0 = self:Wnd("DFVerticalBox_0", UIWidgetBase)
end

-- Original source @PrestigeUsagePanel.lua, lines 62-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnShowBegin]
PrestigeUsagePanel.OnShowBegin = function(self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtRoleQualityUpdate, self.OnPrestigeInfoUpdate, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.OnPrestigeLvUpgraded, self)
  if IsHD() then
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._DFVerticalBox_0, self, "Hittest")
    end
    self._wtNavGroup:AddNavWidgetToArray(self._wtScrollGridBoxShop)
    self._wtNavGroup:AddNavWidgetToArray(self._wtUsageContainer)
    self._wtNavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
  end
end

-- Original source @PrestigeUsagePanel.lua, lines 80-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnHideBegin]
PrestigeUsagePanel.OnHideBegin = function(self)
  self:RemoveLuaEvent(Server.RoleInfoServer.Events.evtRoleQualityUpdate, self.OnPrestigeInfoUpdate)
  self:RemoveLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.OnPrestigeLvUpgraded)
  if IsHD() then
    WidgetUtil.RemoveNavigationGroup(self)
  end
end

-- Original source @PrestigeUsagePanel.lua, lines 90-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnHide]
PrestigeUsagePanel.OnHide = function(self)
  if self.emptyContent then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtEmptySlot)
    self.emptyContent = nil
  end
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @PrestigeUsagePanel.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnClose]
PrestigeUsagePanel.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtEmptySlot)
end

-- Original source @PrestigeUsagePanel.lua, lines 102-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:_OnGetItemCount]
PrestigeUsagePanel.OnGetItemCount = function(self)
  local count = #self._curPreviewUnlockSItems or 0
  return count
end

-- Original source @PrestigeUsagePanel.lua, lines 107-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:_OnProcessItemWidget]
PrestigeUsagePanel.OnProcessItemWidget = function(self, position, itemWidget)
  local shopItem = self._curPreviewUnlockSItems[position + 1]
  if shopItem then
    itemWidget:InitItem(shopItem.item)
    itemWidget:ShowBindingComp(true)
    local OnWidgetClickedIns = CreateCallBack(function(self, clickItemView)
      if self._curSelectedIndex ~= position then
        local lastIndex = self._curSelectedIndex
        self._curSelectedIndex = position
        self._wtScrollGridBoxShop:RefreshItem(lastIndex)
        self._wtScrollGridBoxShop:RefreshItem(self._curSelectedIndex)
      else
        local lastIndex = self._curSelectedIndex
        self._curSelectedIndex = -1
        self._wtScrollGridBoxShop:RefreshItem(lastIndex)
      end
    end, self)
    itemWidget:SetAdditionalClickCallback(OnWidgetClickedIns)
    local bSelected = self._curSelectedIndex == position
    itemWidget:SetSelected(bSelected)
    if position == 0 and UGPInputHelper.GetCurrentInputType(GetGameInstance()) == EGPInputType.Gamepad then
      itemWidget:SetCppValue("bIsFocusable", true)
      WidgetUtil.SetUserFocusToWidget(itemWidget, true)
    end
  else
    logerror("PrestigeUsagePanel:Missing type info for position", position)
  end
end

-- Original source @PrestigeUsagePanel.lua, lines 140-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnInitExtraData]
PrestigeUsagePanel.OnInitExtraData = function(self, merchantId, needGoBtn)
  self.merchantId = merchantId
  self._needGoBtn = setdefault(needGoBtn, true)
end

-- Original source @PrestigeUsagePanel.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnPrestigeInfoUpdate]
PrestigeUsagePanel.OnPrestigeInfoUpdate = function(self)
  self:_FreshMerchantPrestigeByMid(self.merchantId)
end

-- Original source @PrestigeUsagePanel.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnPrestigeLvUpgraded]
PrestigeUsagePanel.OnPrestigeLvUpgraded = function(self, mapPid2LvChange)
  self:_FreshMerchantPrestigeByMid(self.merchantId)
end

-- Original source @PrestigeUsagePanel.lua, lines 154-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:_FreshMerchantPrestigeByMid]
PrestigeUsagePanel.FreshMerchantPrestigeByMid = function(self, merchantId)
  if merchantId then
    local merchantStruct = Server.ShopServer:GetMerchantStructById(merchantId)
    if merchantStruct and merchantStruct.traderConfig then
      local coverImgPath = merchantStruct:GetPrestigeConfig().cover_img_path
      self._wtImgMerchant:AsyncSetImagePath(coverImgPath, false)
      self._wtTbCenterType:SetText(StringUtil.SequentialFormat(Module.Shop.Config.Loc.CenterPrinciple, merchantStruct.traderConfig.TraderCenterType, merchantStruct.traderConfig.TraderName))
      local prestigeConfig = merchantStruct:GetPrestigeConfig()
      local prestigePath = prestigeConfig.sprite_path
      self._wtImgPrestige:AsyncSetImagePath(prestigePath)
      local prestigeData = merchantStruct:GetPrestigeData()
      local lvStr = StringUtil.SequentialFormat(Module.Shop.Config.Loc.PrestigeLvStr, prestigeData.level)
      self._wtTbPrestigeLv:SetText(lvStr)
      local maxLv = Server.RoleInfoServer:GetPrestigeMaxLv()
      if maxLv < prestigeData.level + 1 then
        self._bIsFullLv = true
        self._wtTbPrestigePreviewLv:SetText(Module.Shop.Config.Loc.FullLvStr)
      else
        self._bIsFullLv = false
        local nextlvStr = StringUtil.SequentialFormat(Module.Shop.Config.Loc.NextLvStr, prestigeData.level + 1)
        self._wtTbPrestigePreviewLv:SetText(nextlvStr)
      end
      self._wtPopWindow:SetTitle(StringUtil.SequentialFormat(Module.Shop.Config.Loc.PrestigeTitle, prestigeConfig.name))
      if maxLv <= prestigeData.level then
        self._wtPbPrestige:SetPercent(1)
        self._wtTbLvPercent:SetText(Module.Shop.Config.Loc.PrestigeMax)
      else
        local curValue, curScore = Server.RoleInfoServer:GetPrestigeCurValueAndScoreById(merchantStruct.prestigeId)
        if 0 < curScore then
          self._wtPbPrestige:SetPercent(curValue / curScore)
        else
          self._wtPbPrestige:SetPercent(0)
        end
        self._wtTbLvPercent:SetText("<customstyle color=\"Color_Highlight01\">" .. curValue .. "</>" .. "/" .. curScore)
      end
      self:_FreshUsageContainers(prestigeConfig, prestigeData)
      self:_FreshPrestigePreviewShopItems(prestigeConfig, prestigeData)
    end
  end
end

-- Original source @PrestigeUsagePanel.lua, lines 206-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:_FreshPrestigePreviewShopItems]
PrestigeUsagePanel.FreshPrestigePreviewShopItems = function(self, prestigeConfig, prestigeData)
  self._curPreviewUnlockSItems = {}
  local mapPid2LvChange = {}
  if not self._bIsFullLv then
    mapPid2LvChange = {
      [prestigeData.card_id] = {
        newLv = prestigeData.level + 1,
        oldLv = prestigeData.level
      }
    }
  else
    mapPid2LvChange = {
      [prestigeData.card_id] = {
        newLv = prestigeData.level,
        oldLv = 0
      }
    }
  end
  local mapMid2UnlockedShopItems = Server.ShopServer:GeUnlockShopItemMapByPrestigeLvUp(mapPid2LvChange)
  for merchantId, shopItemList in pairs(mapMid2UnlockedShopItems) do
    if merchantId == self.merchantId then
      for _, shopItem in ipairs(shopItemList) do
        table.insert(self._curPreviewUnlockSItems, shopItem)
      end
    end
  end
  if #self._curPreviewUnlockSItems == 0 then
    if not self.emptyContent then
      local weakEmptyContent = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtEmptySlot)
      self.emptyContent = getfromweak(weakEmptyContent)
      if self.emptyContent then
        self.emptyContent:BP_SetText(ShopConfig.Loc.NoShopItem)
      end
    end
    self._wtEmptySlot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtScrollGridBoxShop:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtScrollGridBoxShop:RefreshAllItems()
    self._wtScrollGridBoxShop:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtEmptySlot:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @PrestigeUsagePanel.lua, lines 253-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:_FreshUsageContainers]
PrestigeUsagePanel.FreshUsageContainers = function(self, prestigeConfig, prestigeData)
  logwarning("PrestigeUsagePanel:_FreshUsageContainers QuestId:", prestigeConfig.quest_id)
  local roleQualityTable = Module.RoleInfo.Config.CardTable
  local questLineDesc = ""
  local questLineInfo
  if prestigeConfig.quest_id ~= nil then
    local roleQualityRow = roleQualityTable[tostring(prestigeConfig.quality_id)]
    if roleQualityRow then
      questLineDesc = roleQualityTable[tostring(prestigeConfig.quality_id)].DescriptionQuest
    end
    questLineInfo = Server.QuestServer:GetQuestLineInfoById(tonumber(prestigeConfig.quest_id))
  end
  local fOnJumpCallbackIns = CreateCallBack(function(self)
    if questLineInfo == nil or questLineInfo:IsLineOpend() == false then
      Module.CommonTips:ShowSimpleTip(Module.Quest.Config.Loc.questLineLocked2)
      return
    end
    local questid2Jumpid = {
      [1001] = 1609100001,
      [1002] = 1609100002,
      [1003] = 1609100003,
      [1004] = 1609100004,
      [1006] = 1609100005
    }
    Module.Jump:JumpByID(questid2Jumpid[prestigeConfig.quest_id])
  end, self)
  if questLineInfo == nil then
    self._needGoBtn = false
  end
  local desc = questLineDesc ~= "" and questLineDesc or Module.Shop.Config.Loc.QuestDescNil
  local taskInfo = {
    desStr = desc,
    fBtnCallback = fOnJumpCallbackIns,
    jumpState = self._needGoBtn
  }
  local taskDataList = {taskInfo}
  self._wtTaskContainer:FreshUsageDataList(taskDataList)
  self._wtTaskContainer:SetTitle(Module.Shop.Config.Loc.GetPrestigeTitle)
  local usageDataList = {}
  if prestigeConfig.quality_usages ~= nill then
    for k, v in ipairs(prestigeConfig.quality_usages) do
      loginfo("PrestigeUsagePanel:_FreshUsageContainers Usages:", v.type, v.desc)
      local fOnJumpCallbackIns = CreateCallBack(function(self)
        if v.type == "Shop" then
          Module.Shop:ShowMainPanel(v.target)
        else
          if v.type == "SafeHouse" then
            Module.BlackSite:Jump(v.target, true)
          else
          end
        end
        ShopViewLogic.ClosePrestigePopPanelForJump()
      end, self)
      local usageInfo = {
        desStr = v.desc,
        type = v.type,
        fBtnCallback = fOnJumpCallbackIns,
        jumpState = self._needGoBtn
      }
      table.insert(usageDataList, usageInfo)
    end
  end
  self._wtUsageContainer:FreshUsageDataList(usageDataList)
  self._wtUsageContainer:SetTitle(Module.Shop.Config.Loc.UsePrestigeTitle)
end

-- Original source @PrestigeUsagePanel.lua, lines 319-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnCloseBtnClicked]
PrestigeUsagePanel.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @PrestigeUsagePanel.lua, lines 323-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.PrestigeUsagePanel][string:OnNavBack]
PrestigeUsagePanel.OnNavBack = function(self)
  return false
end

return PrestigeUsagePanel
