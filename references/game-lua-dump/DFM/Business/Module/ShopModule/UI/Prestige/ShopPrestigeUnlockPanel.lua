-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel
-- Debug sources: @ShopPrestigeUnlockPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopPrestigeUnlockPanel = {}

-- Original source @ShopPrestigeUnlockPanel.lua, lines 9-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel][string:Ctor]
ShopPrestigeUnlockPanel.Ctor = function(self)
  self._wtBg = self:Wnd("WBP_RewardBg", UIWidgetBase)
  self._wtJumpOver = self._wtBg:Wnd("wtJumpOver", CommonSkipOverBg)
  self._wtJumpOver:BindClickEvent(self._OnSkipBtnClick, self)
  self._wtSkipBtn = self._wtBg:Wnd("Button_134", UIButton)
  self._wtSkipBtn:Event("OnClicked", self._OnSkipBtnClick, self)
  self._curUnlockDatas = {}
  self._curSelectedIndex = 0
  self._wtScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox_Unlock", self.OnGetItemCount, self.OnProcessItemWidget)
end

-- Original source @ShopPrestigeUnlockPanel.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel][string:OnInitExtraData]
ShopPrestigeUnlockPanel.OnInitExtraData = function(self, mapMid2UnlockedShopItems)
  for mid, shopItemList in pairs(mapMid2UnlockedShopItems) do
    table.insert(self._curUnlockDatas, {mid = mid, shopItemList = shopItemList})
  end
end

-- Original source @ShopPrestigeUnlockPanel.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel][string:OnGetItemCount]
ShopPrestigeUnlockPanel.OnGetItemCount = function(self)
  loginfo("ShopPrestigeUnlockPanel:OnGetItemCount")
  local count = #self._curUnlockDatas
  return count
end

-- Original source @ShopPrestigeUnlockPanel.lua, lines 38-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel][string:OnProcessItemWidget]
ShopPrestigeUnlockPanel.OnProcessItemWidget = function(self, position, itemWidget)
  loginfo("ShopPrestigeUnlockPanel:OnProcessItemWidget", position, itemWidget)
  local unlockData = self._curUnlockDatas[position + 1]
  if unlockData then
    local function OnWidgetClicked()
      if self._curSelectedIndex ~= position then
        local lastIndex = self._curSelectedIndex
        
        self._curSelectedIndex = position
        self._wtScrollGridBox:RefreshItem(lastIndex)
        self._wtScrollGridBox:RefreshItem(self._curSelectedIndex)
        self._curSelectedItem = unlockData
        self:OnItemClicked(unlockData, itemWidget)
      end
    end
    
    itemWidget:InitByData(unlockData)
    itemWidget:SetCppValue("bHandleClick", true)
    itemWidget:SetCppValue("bSwallowClick", false)
    itemWidget.OnClicked = OnWidgetClicked
  else
    error("Missing type info for position", position)
  end
end

-- Original source @ShopPrestigeUnlockPanel.lua, lines 64-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel][string:OnItemClicked]
ShopPrestigeUnlockPanel.OnItemClicked = function(self, item, itemWidget)
end

-- Original source @ShopPrestigeUnlockPanel.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel][string:_OnSkipBtnClick]
ShopPrestigeUnlockPanel.OnSkipBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
  return {}
end

-- Original source @ShopPrestigeUnlockPanel.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel][string:OnOpen]
ShopPrestigeUnlockPanel.OnOpen = function(self)
  self:AddLuaEvent(Module.Shop.Config.evtToClosePrestigeReward, self._OnSkipBtnClick, self)
  self._wtScrollGridBox:RefreshAllItems()
end

-- Original source @ShopPrestigeUnlockPanel.lua, lines 77-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockPanel][string:OnClose]
ShopPrestigeUnlockPanel.OnClose = function(self)
  Module.Reward:ShowNextRewards()
  self:RemoveAllLuaEvent()
end

return ShopPrestigeUnlockPanel
