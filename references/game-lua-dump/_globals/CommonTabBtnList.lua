-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonTabBtnList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTabBtnList = {}

-- Original source @CommonTabBtnList.lua, lines 10-12.
-- First live path: PRIMARY._G[string:CommonTabBtnList][string:Ctor]
CommonTabBtnList.CommonTabBtnList_Ctor = function(self)
  self._wtScrollForTabs = self:Wnd("ScrollBox_ForTabs", UIScrollBox)
end

-- Original source @CommonTabBtnList.lua, lines 14-15.
-- First live path: PRIMARY._G[string:CommonTabBtnList][string:OnOpen]
CommonTabBtnList.CommonTabBtnList_OnOpen = function(self)
end

-- Original source @CommonTabBtnList.lua, lines 17-28.
-- First live path: PRIMARY._G[string:CommonTabBtnList][string:GenLiveTabList]
CommonTabBtnList.CommonTabBtnList_GenLiveTabList = function(self, tabInfo, fMainTabCallback, fSubTabCallback, caller, bCreateALLSubTab)
  self._tabInfo = tabInfo
  if fMainTabCallback and caller then
    self._fMainTabCallback = CreateCallBack(fMainTabCallback, caller)
  end
  if fSubTabCallback and caller then
    self._fSubTabCallback = CreateCallBack(fSubTabCallback, caller)
  end
  self._bCreateALLSubTab = setdefault(bCreateALLSubTab, false)
  self:_PreInitSubTabList()
  self:_InitFilter()
end

-- Original source @CommonTabBtnList.lua, lines 32-39.
-- First live path: PRIMARY._G[string:CommonTabBtnList][string:_PreInitSubTabList]
CommonTabBtnList.CommonTabBtnList_PreInitSubTabList = function(self)
  self._tabStartIndexToJump = 1
  self._tabSubStartIndexToJump = 0
  Facade.UIManager:RemoveSubUIByParent(self, self._wtScrollForTab)
  self:_CommonInitSubTabList()
end

-- Original source @CommonTabBtnList.lua, lines 41-85.
-- First live path: PRIMARY._G[string:CommonTabBtnList][string:_CommonInitSubTabList]
CommonTabBtnList.CommonTabBtnList_CommonInitSubTabList = function(self)
  local tabInfo = self._tabInfo
  for mainIdx, mainTabInfo in ipairs(tabInfo) do
    local mainTabId = mainTabInfo.mainTabId
    local subTabList = mainTabInfo.subTabList
    local weakUIIns, instanceId = Module.CommonWidget:CreateMainTabLiveS2V1(self, self._wtScrollForTabs, nil, mainTabId)
    local commonMainTabLive = getfromweak(weakUIIns)
    commonMainTabLive:SetTabTitle(mainTabInfo.mainTabName)
    local length = #subTabList
    if 1 < length then
      if self._bCreateALLSubTab then
        local weakUIIns, instanceId = Module.CommonWidget:CreateSubTabLiveS2V1(self, commonMainTabLive.newVerticalBox, nil, 0)
        local commonSubTabLive = getfromweak(weakUIIns)
        commonMainTabLive:AddSubTabLiveToList(commonSubTabLive)
        commonSubTabLive:SetTabTitle(Module.CommonWidget.Config.Loc.SubALLTabTitle)
      end
      for subIdx, subTabInfo in ipairs(subTabList) do
        local subTabId = subTabInfo.subTabId
        local Order = subTabInfo.subTabOrder
        loginfo("通用页签:", mainTabId, "-", subTabId, "-", Order)
        if subTabId then
          local weakUIIns, instanceId = Module.CommonWidget:CreateSubTabLiveS2(self, commonMainTabLive.newVerticalBox, nil, subTabId)
          local commonSubTabLive = getfromweak(weakUIIns)
          commonMainTabLive:AddSubTabLiveToList(commonSubTabLive)
          commonSubTabLive:SetTabTitle(subTabInfo.subTabName)
        end
      end
    else
    end
  end
end

-- Original source @CommonTabBtnList.lua, lines 88-116.
-- First live path: PRIMARY._G[string:CommonTabBtnList][string:_InitFilter]
CommonTabBtnList.CommonTabBtnList_InitFilter = function(self)
  self._mainTabs = {}
  self._subTabs = {}
  for idx, mainTab in pairs(self:Wnd("ScrollBox_ForTabs", UIScrollBox):GetAllChildren()) do
    local mainTabIdx = idx + 1
    self._mainTabs[mainTabIdx] = mainTab
    local subTabIdx = 0
    if mainTab.GetSubTabLiveList then
      for _, subTab in pairs(mainTab:GetSubTabLiveList()) do
        subTabIdx = subTabIdx + 1
        self._subTabs[mainTabIdx] = self._subTabs[mainTabIdx] or {}
        self._subTabs[mainTabIdx][subTabIdx] = subTab
      end
    end
  end
  local tabsParams = {
    mainTabList = self._mainTabs,
    subTabList = self._subTabs,
    tabStartIndex = self._tabStartIndexToJump,
    tabSubStartIndex = self._tabSubStartIndexToJump,
    fMainTabCallback = self._OnMainTabClicked,
    fSubTabCallback = self._OnSubTabClicked,
    caller = self,
    bAllowClickOnSameTab = true,
    bCallOnCreate = true
  }
  self._wtTabComponent = Module.CommonWidget:CreateTabComponent(tabsParams)
end

-- Original source @CommonTabBtnList.lua, lines 119-129.
-- First live path: PRIMARY._G[string:CommonTabBtnList][string:_OnMainTabClicked]
CommonTabBtnList.CommonTabBtnList_OnMainTabClicked = function(self, mainIndex, subIndex, component)
  logwarning("_OnMainTabClicked(mainIndex, subIndex, component)", mainIndex, subIndex, component)
  if self._fMainTabCallback then
    local mainTabId = self._mainTabs[mainIndex].tabId
    local subTabId = 0
    if subIndex ~= 0 then
      subTabId = self._subTabs[mainIndex][subIndex].tabId
    end
    self._fMainTabCallback(mainTabId, subTabId)
  end
end

-- Original source @CommonTabBtnList.lua, lines 132-141.
-- First live path: PRIMARY._G[string:CommonTabBtnList][string:_OnSubTabClicked]
CommonTabBtnList.CommonTabBtnList_OnSubTabClicked = function(self, mainIndex, subIndex, component)
  if self._fSubTabCallback then
    local mainTabId = self._mainTabs[mainIndex].tabId
    local subTabId = 0
    if subIndex ~= 0 then
      subTabId = self._subTabs[mainIndex][subIndex].tabId
    end
    self._fSubTabCallback(mainTabId, subTabId)
  end
end

return CommonTabBtnList
