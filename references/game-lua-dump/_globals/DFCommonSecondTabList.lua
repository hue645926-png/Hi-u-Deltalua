-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCommonSecondTabList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCommonSecondTabList = {}

-- Original source @DFCommonSecondTabList.lua, lines 13-29.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:Ctor]
DFCommonSecondTabList.DFCommonSecondTabList_Ctor = function(self)
  self._wtDJWCommonTab = self:Wnd("DFCommonSecondTab", UIWidgetBase)
  self._wtDJWCommonTab:Event("OnTabIndexChange", self._OnTabIndexChange, self)
  self._wtDJWCommonTab:Event("OnGetMainItemCount", self._OnGetMainItemCount, self)
  self._wtDJWCommonTab:Event("OnGetSubItemCount", self._OnGetSubItemCount, self)
  self._wtDJWCommonTab:Event("OnProcessMainItemWidgetEvent", self._OnProcessMainItemWidgetEvent, self)
  self._wtDJWCommonTab:Event("OnProcessSubItemWidgetEvent", self._OnProcessSubItemWidgetEvent, self)
  self._wtDJWCommonTab:Event("OnProcessSubItemsUpdateFinished", self._OnProcessSubItemWidgetFinish, self)
  self._wtDJWCommonTab:Event("OnSubItemWidgetShow", self._OnSubItemWidgetShow, self)
  self._mainIndex = 1
  self._subIndex = 1
  self._secondWidgetTbl = {}
  self._OnSubItemWidgetShowEvent = LuaEvent:NewIns("DFCommonSecondTabList.OnSubItemWidgetShow")
  self._OnSubItemWidgetProcessEvent = LuaEvent:NewIns("DFCommonSecondTabList.OnSubItemWidgetProcess")
end

-- Original source @DFCommonSecondTabList.lua, lines 31-33.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:Destroy]
DFCommonSecondTabList.DFCommonSecondTabList_Destroy = function(self)
  self._secondWidgetTbl = {}
end

-- Original source @DFCommonSecondTabList.lua, lines 35-37.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:OnInitExtraData]
DFCommonSecondTabList.DFCommonSecondTabList_OnInitExtraData = function(self)
end

-- Original source @DFCommonSecondTabList.lua, lines 43-46.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:OnClose]
DFCommonSecondTabList.DFCommonSecondTabList_OnClose = function(self)
  self._OnSubItemWidgetShowEvent:RemoveAllListener()
  self._OnSubItemWidgetProcessEvent:RemoveAllListener()
end

-- Original source @DFCommonSecondTabList.lua, lines 48-50.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:AddSubItemWidgetShowListener]
DFCommonSecondTabList.DFCommonSecondTabList_AddSubItemWidgetShowListener = function(self, fcallback, callerIns)
  self._OnSubItemWidgetShowEvent:AddListener(fcallback, callerIns)
end

-- Original source @DFCommonSecondTabList.lua, lines 52-54.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:AddSubItemWidgetProcessListener]
DFCommonSecondTabList.DFCommonSecondTabList_AddSubItemWidgetProcessListener = function(self, fcallback, callerIns)
  self._OnSubItemWidgetProcessEvent:AddListener(fcallback, callerIns)
end

-- Original source @DFCommonSecondTabList.lua, lines 56-62.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:RefreshTabItem]
DFCommonSecondTabList.DFCommonSecondTabList_RefreshTabItem = function(self)
  loginfo("DFCommonSecondTabList:RefreshTabItem")
  self._wtDJWCommonTab:RefreshTabItem()
  if self._IndexChangeIns then
    self._IndexChangeIns(self._mainIndex, self._subIndex)
  end
end

-- Original source @DFCommonSecondTabList.lua, lines 64-71.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:SetTabIndex]
DFCommonSecondTabList.DFCommonSecondTabList_SetTabIndex = function(self, mainIndex, subIndex)
  self._mainIndex = mainIndex
  self._subIndex = subIndex
  self._wtDJWCommonTab:NativeSetTabIndex(mainIndex, subIndex)
  if self._IndexChangeIns then
    self._IndexChangeIns(mainIndex, subIndex)
  end
end

-- Original source @DFCommonSecondTabList.lua, lines 73-76.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:FreshMainTabByDataList]
DFCommonSecondTabList.DFCommonSecondTabList_FreshMainTabByDataList = function(self, mainTabList, fProcessSubTabCallback)
  self._mainTabList = mainTabList
  self._fProcessSubTabCallback = fProcessSubTabCallback
end

-- Original source @DFCommonSecondTabList.lua, lines 78-80.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:SetIndexChangeEvent]
DFCommonSecondTabList.DFCommonSecondTabList_SetIndexChangeEvent = function(self, callback, caller)
  self._IndexChangeIns = SafeCallBack(callback, caller)
end

-- Original source @DFCommonSecondTabList.lua, lines 82-89.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:_OnTabIndexChange]
DFCommonSecondTabList.DFCommonSecondTabList_OnTabIndexChange = function(self, mainIndex, subIndex)
  loginfo("DFCommonSecondTabList:_OnTabIndexChange", mainIndex, subIndex)
  self._mainIndex = mainIndex
  self._subIndex = subIndex
  if self._IndexChangeIns then
    self._IndexChangeIns(mainIndex, subIndex)
  end
end

-- Original source @DFCommonSecondTabList.lua, lines 91-93.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:_OnGetMainItemCount]
DFCommonSecondTabList.DFCommonSecondTabList_OnGetMainItemCount = function(self)
  return #self._mainTabList
end

-- Original source @DFCommonSecondTabList.lua, lines 95-97.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:_OnGetSubItemCount]
DFCommonSecondTabList.DFCommonSecondTabList_OnGetSubItemCount = function(self)
  return #self._mainTabList[self._mainIndex].subTabDataList
end

-- Original source @DFCommonSecondTabList.lua, lines 99-118.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:_OnProcessMainItemWidgetEvent]
DFCommonSecondTabList.DFCommonSecondTabList_OnProcessMainItemWidgetEvent = function(self, position, widget)
  self._processedMainIndex = position
  local mainText = self._mainTabList[position].mainTabText
  local checkButton = widget:Wnd("DFCommonCheckButton", UIWidgetBase)
  checkButton:SetMainTitleText4AllState(mainText)
  if #self._mainTabList[position].subTabDataList == 0 then
    if position == self._mainIndex then
      self._wtDJWCommonTab.SubTabListWidget:Collapsed()
    end
    widget:Wnd("DFImage_Arrow", UIWidgetBase):Collapsed()
  else
    widget:Wnd("DFImage_Arrow", UIWidgetBase):Visible()
  end
  if IsHD() and isvalid(self._wtDJWCommonTab) and isvalid(widget) and self._wtDJWCommonTab.CurIndex == position then
    WidgetUtil.SetUserFocusToWidget(widget, true)
  end
end

-- Original source @DFCommonSecondTabList.lua, lines 120-130.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:_OnProcessSubItemWidgetEvent]
DFCommonSecondTabList.DFCommonSecondTabList_OnProcessSubItemWidgetEvent = function(self, position, widget)
  local subText = self._mainTabList[self._mainIndex].subTabDataList[position].subTabText
  table.insert(self._secondWidgetTbl, widget)
  widget:BP_SetMainTitle(subText)
  if self._fProcessSubTabCallback then
    self._fProcessSubTabCallback(self._processedMainIndex, position, widget)
  end
  local fHoverkCb = CreateCallBack(self.OnSubBtnItemHover, self, widget, position)
  widget:BindHoverCallback(fHoverkCb)
  self._OnSubItemWidgetProcessEvent:Invoke(position, widget)
end

-- Original source @DFCommonSecondTabList.lua, lines 132-136.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:OnSubBtnItemHover]
DFCommonSecondTabList.DFCommonSecondTabList_OnSubBtnItemHover = function(self, widget, position)
  if self._fHoverSubItemCallback then
    self._fHoverSubItemCallback(self._fHoverCaller, widget, position)
  end
end

-- Original source @DFCommonSecondTabList.lua, lines 137-140.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:BindHoverSubItemCallback]
DFCommonSecondTabList.DFCommonSecondTabList_BindHoverSubItemCallback = function(self, fHoverCallback, fHoverCaller)
  self._fHoverSubItemCallback = fHoverCallback
  self._fHoverCaller = fHoverCaller
end

-- Original source @DFCommonSecondTabList.lua, lines 142-144.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:GetFirstSubItem]
DFCommonSecondTabList.DFCommonSecondTabList_GetFirstSubItem = function(self)
  return self._secondWidgetTbl[1]
end

-- Original source @DFCommonSecondTabList.lua, lines 146-150.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:_OnProcessSubItemWidgetFinish]
DFCommonSecondTabList.DFCommonSecondTabList_OnProcessSubItemWidgetFinish = function(self)
  self._childWidgets = self._secondWidgetTbl
  self._secondWidgetTbl = {}
  self._processedMainIndex = nil
end

-- Original source @DFCommonSecondTabList.lua, lines 152-154.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:SetNotDefaultSeleted]
DFCommonSecondTabList.DFCommonSecondTabList_SetNotDefaultSeleted = function(self)
  self._wtDJWCommonTab:SetNotDefaultSeleted()
end

-- Original source @DFCommonSecondTabList.lua, lines 156-158.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:SetConsumeMouseWheel]
DFCommonSecondTabList.DFCommonSecondTabList_SetConsumeMouseWheel = function(self, NewConsumeMouseWheel)
  self._wtDJWCommonTab.MainTabList:SetConsumeMouseWheel(NewConsumeMouseWheel)
end

-- Original source @DFCommonSecondTabList.lua, lines 160-162.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:GetSubListBox]
DFCommonSecondTabList.DFCommonSecondTabList_GetSubListBox = function(self)
  return self._wtDJWCommonTab.SubTabListWidget
end

-- Original source @DFCommonSecondTabList.lua, lines 164-166.
-- First live path: PRIMARY._G[string:DFCommonSecondTabList][string:_OnSubItemWidgetShow]
DFCommonSecondTabList.DFCommonSecondTabList_OnSubItemWidgetShow = function(self)
  self._OnSubItemWidgetShowEvent:Invoke()
end

return DFCommonSecondTabList
