-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged
-- Debug sources: @SettlementPopCommonPaged.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementPopCommonPaged = {}

-- Original source @SettlementPopCommonPaged.lua, lines 20-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:Ctor]
SettlementPopCommonPaged.Ctor = function(self)
  loginfo("SettlementPopCommonPaged:Ctor ", tostring(self))
  self._tabBox = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._contentsPanel = self:Wnd("ChildrenPanel", UIWidgetBase)
  self._tabInfos = {}
  self._selectIdx = 1
  self._weakTabWidgets = {}
  self._weakContentWidgets = {}
  self._wtNextStepCSOB = self:Wnd("wtNextStepCSOB", CommonSkipOverBg)
  self._wtNextStepCSOB:BindClickEvent(self._CloseSelf, self)
  self._wtNextStepCSOB._needKeepBtn = true
  self._wtNextStepCSOB:SetEnableFullScreenClickToJump(true)
  if IsHD() then
    self._navMgr = NavigationAgent.Create(self)
    self._inputMgr = InputBindingAgent.New(self)
    self._wtKeyIconPrevTab = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
    self._wtKeyIconPrevTab:SetOnlyDisplayOnGamepad(true)
    self._wtKeyIconPrevTab:InitByDisplayInputActionName("Common_SwitchToPrevTab_Shoulder", true, 0, false)
    self._wtKeyIconNextTab = self:Wnd("WBP_CommonKeyIconBox_1", HDKeyIconBox)
    self._wtKeyIconNextTab:SetOnlyDisplayOnGamepad(true)
    self._wtKeyIconNextTab:InitByDisplayInputActionName("Common_SwitchToNextTab_Shoulder", true, 0, false)
    self._inputMgr:AddBinding("PrevTab", {
      actionName = "Common_SwitchToPrevTab_Shoulder",
      callback = self._OnPrevTab,
      caller = self
    }, true)
    self._inputMgr:AddBinding("NextTab", {
      actionName = "Common_SwitchToNextTab_Shoulder",
      callback = self._OnNextTab,
      caller = self
    }, true)
  end
end

-- Original source @SettlementPopCommonPaged.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:_CloseSelf]
SettlementPopCommonPaged.CloseSelf = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SettlementPopCommonPaged.lua, lines 71-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:PreloadContentUIs]
SettlementPopCommonPaged.PreloadContentUIs = function(tabInfos)
  local contentUISet = {}
  for _, tabInfo in ipairs(tabInfos) do
    contentUISet[tabInfo.tabUIID] = true
  end

  local function AsyncLoadOne(uiID)
    return Promise.New(function(resolve, reject)
      Facade.UIManager:AsyncLoadUIResOnly(uiID, resolve)
    end)
  end

  local promises = {}
  for uiID in pairs(contentUISet) do
    table.insert(promises, AsyncLoadOne(uiID))
  end
  return Promise.Combine(promises, "all")
end

-- Original source @SettlementPopCommonPaged.lua, lines 93-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:OnInitExtraData]
SettlementPopCommonPaged.OnInitExtraData = function(self, tabInfos, selectIdx, bInvokeCallback)
  self._tabInfos = tabInfos
  self._selectIdx = selectIdx or 1
  self._bInvokeCallback_OnOpenOnce = setdefault(bInvokeCallback, true)
  assert(self._selectIdx > 0 and self._selectIdx <= #self._tabInfos)
end

-- Original source @SettlementPopCommonPaged.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:OnOpen]
SettlementPopCommonPaged.OnOpen = function(self)
  self:ReInit(self._tabInfos, self._selectIdx, self._bInvokeCallback_OnOpenOnce)
  self._bInvokeCallback_OnOpenOnce = nil
end

-- Original source @SettlementPopCommonPaged.lua, lines 107-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:ReInit]
SettlementPopCommonPaged.ReInit = function(self, tabInfos, selectIdx, bInvokeCallback)
  self._tabInfos = tabInfos
  self._selectIdx = selectIdx or 1
  assert(self._selectIdx > 0 and self._selectIdx <= #self._tabInfos)
  Facade.UIManager:ClearSubUIByParent(self, self._tabBox)
  Facade.UIManager:ClearSubUIByParent(self, self._contentsPanel)
  self._weakTabWidgets = {}
  self._weakContentWidgets = {}
  for i, tabInfo in ipairs(tabInfos) do
    local weakWidget = Facade.UIManager:AddSubUI(self, UIName2ID.SettlementBattleMainButton, self._tabBox)
    local tabWidget = getfromweak(weakWidget)
    if not tabWidget then
      return
    end
    tabWidget:SetText(tabInfo.tabName)
    tabWidget:SetSelected(i == self._selectIdx)
    tabWidget:SetClickCallback(CreateCallBack(function()
      self:SwitchTab(i, true)
    end, self))
    self._weakTabWidgets[i] = weakWidget
    local weakWidget = Facade.UIManager:AddSubUI(self, tabInfo.tabUIID, self._contentsPanel, nil, table.unpack(tabInfo.tabUIExtraParams or {}))
    local contentWidget = getfromweak(weakWidget)
    if not contentWidget then
      return
    end
    self._weakContentWidgets[i] = weakWidget
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(contentWidget)
    local anchors = FAnchors()
    anchors.Minimum = FVector2D(0, 0)
    anchors.Maximum = FVector2D(1, 1)
    canvasSlot:SetAnchors(anchors)
    canvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
    if i == self._selectIdx then
      if bInvokeCallback and tabInfo.fPostOpenTab then
        tabInfo.fPostOpenTab(contentWidget)
      end
    else
      SettlementPopCommonPaged._SwitchVisibility(contentWidget, false, tabInfo.switchMethod)
    end
  end
end

-- Original source @SettlementPopCommonPaged.lua, lines 156-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:SwitchTab]
SettlementPopCommonPaged.SwitchTab = function(self, tabIdx, bInvokeCallback)
  assert(0 < tabIdx and tabIdx <= #self._tabInfos)
  if self._selectIdx == tabIdx then
    return
  end
  self._selectIdx = tabIdx
  for i, tabInfo in ipairs(self._tabInfos) do
    local tabWidget = getfromweak(self._weakTabWidgets[i])
    if tabWidget then
      tabWidget:SetSelected(i == tabIdx)
    end
    local contentWidget = getfromweak(self._weakContentWidgets[i])
    if contentWidget then
      SettlementPopCommonPaged._SwitchVisibility(contentWidget, i == tabIdx, tabInfo.switchMethod)
      if i == tabIdx and bInvokeCallback and tabInfo and tabInfo.fPostOpenTab then
        tabInfo.fPostOpenTab(contentWidget)
      end
    end
  end
end

-- Original source @SettlementPopCommonPaged.lua, lines 182-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:_OnPrevTab]
SettlementPopCommonPaged.OnPrevTab = function(self)
  local newIdx = self._selectIdx - 1
  if newIdx < 1 then
    newIdx = #self._tabInfos
  end
  self:SwitchTab(newIdx, true)
end

-- Original source @SettlementPopCommonPaged.lua, lines 190-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:_OnNextTab]
SettlementPopCommonPaged.OnNextTab = function(self)
  local newIdx = self._selectIdx + 1
  if newIdx > #self._tabInfos then
    newIdx = 1
  end
  self:SwitchTab(newIdx, true)
end

-- Original source @SettlementPopCommonPaged.lua, lines 198-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:OnShowBegin]
SettlementPopCommonPaged.OnShowBegin = function(self)
  if IsHD() then
    self._wtNextStepCSOB:AddJumpInputAction()
    if #self._tabInfos > 1 then
      self._inputMgr:Activate("PrevTab")
      self._inputMgr:Activate("NextTab")
    end
  end
end

-- Original source @SettlementPopCommonPaged.lua, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:OnHideBegin]
SettlementPopCommonPaged.OnHideBegin = function(self)
  if IsHD() then
    self._wtNextStepCSOB:RemoveJumpInputAction()
    self._inputMgr:Deactivate("PrevTab")
    self._inputMgr:Deactivate("NextTab")
  end
end

-- Original source @SettlementPopCommonPaged.lua, lines 216-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:OnClose]
SettlementPopCommonPaged.OnClose = function(self)
  if IsHD() then
    self._inputMgr:DeactivateAll()
  end
end

-- Original source @SettlementPopCommonPaged.lua, lines 222-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:_SwitchVisibility]
SettlementPopCommonPaged.SwitchVisibility = function(target, bVisible, method)
  if method == "showhide" then
    if bVisible then
      target:SelfHitTestInvisible()
    end
    if not bVisible or not target:Show() then
      local _ = target:Hide()
    end
  else
    target:SetVisibility(bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  end
end

-- Original source @SettlementPopCommonPaged.lua, lines 234-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:DoShow]
SettlementPopCommonPaged.DoShow = function(tabInfos, selectIdx, bInvokeCallback)
  SettlementPopCommonPaged.PreloadContentUIs(tabInfos):Then(function(...)
    Facade.UIManager:AsyncShowUI(UIName2ID.SettlementPopCommonPaged, nil, nil, tabInfos, selectIdx, bInvokeCallback)
  end)
end

-- Original source @SettlementPopCommonPaged.lua, lines 240-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.Common.SettlementPopCommonPaged][string:__DoTest]
SettlementPopCommonPaged.DoTest = function()
  local tabInfos = {
    {
      tabName = "Tab1",
      tabUIID = UIName2ID.SettlementPeakRankResultList,
      switchMethod = "showhide"
    },
    {
      tabName = "Tab2",
      tabUIID = UIName2ID.SettlementPeakGraphView,
      switchMethod = "showhide"
    }
  }
  SettlementPopCommonPaged.PreloadContentUIs(tabInfos):Then(function(...)
    Facade.UIManager:AsyncShowUI(UIName2ID.SettlementPopCommonPaged, nil, nil, tabInfos, 2, true)
  end)
end

return SettlementPopCommonPaged
