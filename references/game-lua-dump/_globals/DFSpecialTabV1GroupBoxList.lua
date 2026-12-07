-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFSpecialTabV1GroupBoxList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFSpecialTabV1GroupBoxList = {}

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 20-32.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:Ctor]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_Ctor = function(self)
  self._wtTabGroupMainBox = UIUtil.WndTabGroupBox(self, "wtDFSpecialTabV1GroupBox", self._OnGetMainTabItemCount, self._OnProcessMainTabItemWidget, self.OnCheckedTabIndexChanged)
  self.mainTabDataList = {}
  self.curSelectedMainIdx = DefaultIdx
  self.curSelectedSubIdx = -1
  self._wtUpMask = self:Wnd("wtUpMask", UIWidgetBase)
  self._wtDownMask = self:Wnd("wtDownMask", UIWidgetBase)
  self._idxChangedCallbackIns = nil
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 34-36.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:Destroy]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_Destroy = function(self)
  self._idxChangedCallbackIns = nil
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 38-42.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:OnInitExtraData]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_OnInitExtraData = function(self, mainTabDataList)
  if mainTabDataList then
    self:InitTabGroupData(mainTabDataList)
  end
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 44-46.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:OnOpen]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_OnOpen = function(self)
  self:FreshMainTabByDataList(self.mainTabDataList)
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 48-51.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:OnShow]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_OnShow = function(self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtEquipPanelNavChange, self.SetTabIndex, self)
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 53-55.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:OnHide]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 57-61.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:SetCallback]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_SetCallback = function(self, fCallback, caller, ...)
  if fCallback then
    self._idxChangedCallbackIns = CreateCallBack(fCallback, caller, ...)
  end
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 64-66.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:InitTabGroupData]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_InitTabGroupData = function(self, mainTabDataList)
  self.mainTabDataList = mainTabDataList
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 68-73.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:FreshMainTabByDataList]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_FreshMainTabByDataList = function(self, mainTabDataList)
  if self.mainTabDataList ~= mainTabDataList then
    self.mainTabDataList = mainTabDataList
  end
  self._wtTabGroupMainBox:RefreshTab()
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 79-81.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:_OnGetMainTabItemCount]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_OnGetMainTabItemCount = function(self)
  return #self.mainTabDataList or 0
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 83-100.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:_OnProcessMainTabItemWidget]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_OnProcessMainTabItemWidget = function(self, position, mainTabItem)
  logframe("DFSpecialTabV1GroupBoxList:_OnProcessMainTabItemWidget(position, topTabItem)", position, mainTabItem)
  local dataIdx = position + 1
  local mainTabData = self.mainTabDataList[dataIdx]
  if not mainTabData then
    return
  end
  mainTabItem:AsyncSetImageIconPathAllState(mainTabData.iconPath)
  if mainTabItem and mainTabItem.SetBtnIndex then
    mainTabItem:SetBtnIndex(dataIdx)
  end
  if dataIdx == #self.mainTabDataList and mainTabItem.HideDotLine then
    mainTabItem:HideDotLine(true)
  else
    mainTabItem:HideDotLine(false)
  end
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 102-108.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:OnCheckedTabIndexChanged]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_OnCheckedTabIndexChanged = function(self, idx)
  logwarning("DFSpecialTabV1GroupBoxList:OnTabIndexChanged(tabItem)", idx)
  self.curSelectedMainIdx = idx
  if self._idxChangedCallbackIns then
    self._idxChangedCallbackIns(idx, self.curSelectedSubIdx)
  end
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 110-112.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:SetTabIndex]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_SetTabIndex = function(self, idx, bUseFunc)
  self._wtTabGroupMainBox:SetTabIndex(idx, bUseFunc)
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 114-129.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:ShowTabHightLight]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_ShowTabHightLight = function(self, bShow, tabIndex, bIsSnapHint, bPutInAnim)
  if not bShow then
    for idx = 1, #self.mainTabDataList do
      local buttonView = self._wtTabGroupMainBox.ScrollGridBox:GetItemByIndex(idx - 1)
      if buttonView then
        buttonView:SetIsShowHighlight(false)
      end
    end
  else
    local buttonView = self._wtTabGroupMainBox.ScrollGridBox:GetItemByIndex(tabIndex - 1)
    if buttonView then
      buttonView:SetIsShowHighlight(true, bIsSnapHint, bPutInAnim)
    end
  end
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 131-147.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:_AutoScrollVisible]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_AutoScrollVisible = function(self, bDirection, bVisible)
  if bDirection then
    self._wtUpMask = self:Wnd("wtUpMask", UIWidgetBase)
    if not bVisible then
      self._wtUpMask:Visible()
    else
      self._wtUpMask:Collapsed()
    end
  else
    self.wtDownMask = self:Wnd("wtDownMask", UIWidgetBase)
    if not bVisible then
      self.wtDownMask:Visible()
    else
      self.wtDownMask:Collapsed()
    end
  end
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 149-155.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:ShowUpMask]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_ShowUpMask = function(self, bShow)
  if bShow then
    self._wtUpMask:Visible()
  else
    self._wtUpMask:Collapsed()
  end
end

-- Original source @DFSpecialTabV1GroupBoxList.lua, lines 157-163.
-- First live path: PRIMARY._G[string:DFSpecialTabV1GroupBoxList][string:ShowDownMask]
DFSpecialTabV1GroupBoxList.DFSpecialTabV1GroupBoxList_ShowDownMask = function(self, bShow)
  if bShow then
    self._wtDownMask:Visible()
  else
    self._wtDownMask:Collapsed()
  end
end

return DFSpecialTabV1GroupBoxList
