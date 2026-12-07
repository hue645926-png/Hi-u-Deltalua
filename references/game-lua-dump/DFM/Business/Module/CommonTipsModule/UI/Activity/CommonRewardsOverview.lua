-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview
-- Debug sources: @CommonRewardsOverview.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonRewardsOverview = {}

-- Original source @CommonRewardsOverview.lua, lines 16-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:Ctor]
CommonRewardsOverview.Ctor = function(self)
  self._wtPopWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  self._wtPopWindow:BindCloseCallBack(function()
    Facade.UIManager:CloseUI(self)
  end)
  if DFHD_LUA == 1 then
    self._wtScrollView = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_94", self._OnGetRewardsCount, self._OnProcessItemWidget, nil, self._OnGetItemSize)
    self._wtScrollView:SetCPPValue("bUserCustomEveryItemSize", true)
  else
    self._wtScrollView = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_94", self._OnGetRewardsCount, self._OnProcessItemWidget)
  end
  self._wtDescPanel = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtDescTxt = self:Wnd("DFTextBlock_82", UITextBlock)
  self._wtTipsCheckBox = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  if IsHD() then
    self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_55", self._ShowTips, self._HideTips, nil)
  else
    self._wtTipsAnchor = self:Wnd("DFTipsAnchor_55", UIWidgetBase)
    self._wtTipsCheckBox:Event("OnCheckStateChanged", self._OnTipsCheckChanged, self)
  end
end

-- Original source @CommonRewardsOverview.lua, lines 56-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:OnInitExtraData]
CommonRewardsOverview.OnInitExtraData = function(self, curLevel, receivedLevel, level2RewardsMap, fClickCallback, title, desc, tips)
  self._curLevel = setdefault(curLevel, 1)
  self._receivedLevel = setdefault(receivedLevel, 0)
  self._receivedLevel = math.min(self._receivedLevel, self._curLevel)
  self._title = setdefault(title, Module.Activity.Config.Loc.MogenRewardText[1])
  self._desc = setdefault(desc, "")
  self._tips = setdefault(tips, "")
  self._level2RewardsMap = level2RewardsMap
  self._fClickCallback = fClickCallback
  self._wtScrollView:RefreshAllItems()
end

-- Original source @CommonRewardsOverview.lua, lines 71-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:OnOpen]
CommonRewardsOverview.OnOpen = function(self)
  self._wtPopWindow:SetTitle(self._title)
  if self._desc ~= "" then
    self._wtDescTxt:SetText(self._desc)
    self._wtDescPanel:SetVisibility(ESlateVisibility.Visible)
    self:SetCenter(10)
  else
    self._wtDescPanel:SetVisibility(ESlateVisibility.Collapsed)
    local totalCount = self:GetTotalRewardsCount()
    self:SetCenter(totalCount)
  end
  self:_AddMouseButtonDownEvent()
end

-- Original source @CommonRewardsOverview.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:OnShowBegin]
CommonRewardsOverview.OnShowBegin = function(self)
  self:_InitializeGamepadFeature()
  self:AddLuaEvent(Module.CommonTips.Config.Events.evtCommonRewardsOverviewRefresh, self._OnRewardsOverviewRefresh, self)
end

-- Original source @CommonRewardsOverview.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:OnHideBegin]
CommonRewardsOverview.OnHideBegin = function(self)
  self:_DisableGamepadFeature()
  self:RemoveAllLuaEvent()
end

-- Original source @CommonRewardsOverview.lua, lines 102-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:OnClose]
CommonRewardsOverview.OnClose = function(self)
  self:RemoveAllLuaEvent()
  self:_RemoveMouseButtonDownEvent()
end

-- Original source @CommonRewardsOverview.lua, lines 107-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:OnHide]
CommonRewardsOverview.OnHide = function(self)
  self:_HideTips()
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @CommonRewardsOverview.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_OnRewardsOverviewRefresh]
CommonRewardsOverview.OnRewardsOverviewRefresh = function(self, curLevel, receivedLevel)
  self._curLevel = setdefault(curLevel, 1)
  self._receivedLevel = setdefault(receivedLevel, 0)
  self._receivedLevel = math.min(self._receivedLevel, self._curLevel)
  self._wtScrollView:RefreshAllItems()
end

-- Original source @CommonRewardsOverview.lua, lines 126-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_OnGetRewardsCount]
CommonRewardsOverview.OnGetRewardsCount = function(self)
  local count = 0
  for level, _ in pairs(self._level2RewardsMap) do
    count = count + 1
  end
  return count
end

-- Original source @CommonRewardsOverview.lua, lines 134-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_OnProcessItemWidget]
CommonRewardsOverview.OnProcessItemWidget = function(self, position, itemWidget)
  local title, rewardsList = self:GetRewardsByPos(position)
  itemWidget:InitLevelItemMandel(title, rewardsList)
  if position < self._curLevel then
    itemWidget:BP_SetType(0)
  elseif position == self._curLevel then
    itemWidget:BP_SetType(1)
  elseif position > self._curLevel then
    itemWidget:BP_SetType(2)
  end
  if position <= self._receivedLevel then
    itemWidget:SetTakenRewardsState(true)
    itemWidget:SetCanRewardStatus(false)
    itemWidget:SetItemCallBack(self._fClickCallback)
  else
    itemWidget:SetTakenRewardsState(false)
    itemWidget:SetCanRewardStatus(position <= self._curLevel)
    itemWidget:RestoreItemCallBack()
  end
end

-- Original source @CommonRewardsOverview.lua, lines 160-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_AddMouseButtonDownEvent]
CommonRewardsOverview.AddMouseButtonDownEvent = function(self)
  loginfo("CommonRewardsOverview:AddMouseButtonDownEvent")
  local gameInst = GetGameInstance()
  if gameInst then
    self._mouseButtonDownHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
  end
end

-- Original source @CommonRewardsOverview.lua, lines 168-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_RemoveMouseButtonDownEvent]
CommonRewardsOverview.RemoveMouseButtonDownEvent = function(self)
  loginfo("CommonRewardsOverview:RemoveMouseButtonDownEvent")
  if self._mouseButtonDownHandle then
    local gameInst = GetGameInstance()
    if gameInst then
      self._mouseButtonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnMouseButtonDown)
    end
  end
end

-- Original source @CommonRewardsOverview.lua, lines 178-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_OnMouseButtonDown]
CommonRewardsOverview.OnMouseButtonDown = function(self, mouseEvent)
  local screenPosition = mouseEvent:GetScreenSpacePosition()
  local seasonDescBtnGeometry = self._wtTipsCheckBox:GetCachedGeometry()
  local isUnderSeasonDescBtn = USlateBlueprintLibrary.IsUnderLocation(seasonDescBtnGeometry, screenPosition)
  if not isUnderSeasonDescBtn then
    self:_HideTips()
  end
end

-- Original source @CommonRewardsOverview.lua, lines 193-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:GetRewardsByPos]
CommonRewardsOverview.GetRewardsByPos = function(self, position)
  return self._level2RewardsMap[position].title, self._level2RewardsMap[position].rewards
end

-- Original source @CommonRewardsOverview.lua, lines 205-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:GetTotalRewardsCount]
CommonRewardsOverview.GetTotalRewardsCount = function(self)
  local count = 0
  for _, rewardgroup in pairs(self._level2RewardsMap) do
    for _, reward in pairs(rewardgroup.rewards) do
      count = count + 1
    end
  end
  return count - 1
end

-- Original source @CommonRewardsOverview.lua, lines 215-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_OnGetItemSize]
CommonRewardsOverview.OnGetItemSize = function(self, position)
  local title, rewardsList = self:GetRewardsByPos(position)
  local width = 0
  local baseSize = 256
  local basePadding = 20
  if rewardsList then
    width = #rewardsList * (baseSize + basePadding)
  end
  return FVector2D(width, 256)
end

-- Original source @CommonRewardsOverview.lua, lines 232-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_ShowTips]
CommonRewardsOverview.ShowTips = function(self)
  self:_HideTips()
  if self._tips then
    local contens = {
      {
        id = UIName2ID.Assembled_CommonMessageTips_V1,
        data = {
          textContent = self._tips
        }
      }
    }
    self._wtTipsCheckBox:SetSelectState(true)
    self._tTipsHandler = Module.CommonTips:ShowAssembledTips(contens, self._wtTipsAnchor)
  end
end

-- Original source @CommonRewardsOverview.lua, lines 248-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_HideTips]
CommonRewardsOverview.HideTips = function(self)
  if self._tTipsHandler then
    Module.CommonTips:RemoveAssembledTips(self._tTipsHandler)
    self._wtTipsCheckBox:SetSelectState(false)
    self._tTipsHandler = nil
  end
end

-- Original source @CommonRewardsOverview.lua, lines 256-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_OnTipsCheckChanged]
CommonRewardsOverview.OnTipsCheckChanged = function(self, bCheck)
  if bCheck then
    self:_ShowTips()
  else
    self:_HideTips()
  end
end

-- Original source @CommonRewardsOverview.lua, lines 270-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:OnNavBack]
CommonRewardsOverview.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

-- Original source @CommonRewardsOverview.lua, lines 276-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_InitializeGamepadFeature]
CommonRewardsOverview.InitializeGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._scrollViewNavGroup then
    self._scrollViewNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollView, self, "Hittest")
    if self._scrollViewNavGroup then
      self._scrollViewNavGroup:AddNavWidgetToArray(self._wtScrollView)
      self._scrollViewNavGroup:SetScrollRecipient(self._wtScrollView)
      self._scrollViewNavGroup:MarkIsStackControlGroup()
      WidgetUtil.BindCustomBoundaryNavRule(self._scrollViewNavGroup, self._CustomBoundaryRule, self)
    end
  end
  if self._tips ~= "" and not self._showTipsHandle then
    self._showTipsHandle = self:AddInputActionBinding("SanityUse", EInputEvent.IE_Pressed, function()
      self._wtTipsCheckBox:SelfClick()
    end, self, EDisplayInputActionPriority.UI_Pop)
    self._wtTipsCheckBox:AddDisplayKeyIconBox("SanityUse")
  end
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._scrollViewNavGroup)
end

-- Original source @CommonRewardsOverview.lua, lines 304-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_CustomBoundaryRule]
CommonRewardsOverview.CustomBoundaryRule = function(self, direction)
  if direction == EUINavigation.Right then
    self._wtScrollView:ScrollToIndex(1)
    local item = self._wtScrollView:GetItemByIndex(1)
    return item
  elseif direction == EUINavigation.Left then
    local lastIdx = self:_OnGetRewardsCount()
    self._wtScrollView:ScrollToIndex(lastIdx)
    local item = self._wtScrollView:GetItemByIndex(lastIdx)
    return item
  else
    return nil
  end
end

-- Original source @CommonRewardsOverview.lua, lines 319-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Activity.CommonRewardsOverview][string:_DisableGamepadFeature]
CommonRewardsOverview.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._scrollViewNavGroup then
    self._scrollViewNavGroup = nil
    WidgetUtil.RemoveNavigationGroup(self)
  end
  if self._showTipsHandle then
    self:RemoveInputActionBinding(self._showTipsHandle)
    self._showTipsHandle = nil
  end
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

return CommonRewardsOverview
