-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UIDataStruct.WaterfallBase
-- Debug source: @WaterfallBase.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UIDataStruct/WaterfallBase.lua
-- Native chunk: module_bytecode/000124_WaterfallBase.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local WaterfallBase = class("WaterfallBase", CppObject)
local NavigationAgent = require("DFM.Business.DataStruct.Common.Agent.NavigationAgent")
local Table = require("DFM.Business.DataStruct.Common.Base.Table")
local F = require("DFM.Business.DataStruct.Common.Base.Functional")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local EUIState = LuaUIBaseView.EUIState

function WaterfallBase:Wnd(owner, widgetName, optCppClassOrIndexBase)
  local findWidgets = owner:MultiWnd(widgetName, UIWidgetBase)
  if findWidgets and findWidgets[1] then
    local waterfallBase = WaterfallBase:NewOn(findWidgets[1], owner)
    if optCppClassOrIndexBase then
      if type(optCppClassOrIndexBase) == "number" then
        waterfallBase.indexBase = optCppClassOrIndexBase
      elseif type(optCppClassOrIndexBase) == "string" then
        if optCppClassOrIndexBase:find("WaterfallScrollView") or optCppClassOrIndexBase:find("DFWaterfallScrollView") then
          waterfallBase.indexBase = 1
        else
          waterfallBase.indexBase = 0
        end
      end
    else
      waterfallBase.indexBase = 0
    end
    return waterfallBase
  end
end

function WaterfallBase:EnableClosedUIGuard(bEnable)
  self.closeGuardEnable = bEnable
end

local function fIsLifecycleAlive(obj)
  local state = obj._curUIState
  if state == nil then
    return true
  end
  return state < EUIState.Close
end

function WaterfallBase:CloseGuardCheck(optChild, optAlwaysCheck)
  if not self.closeGuardEnable and not optAlwaysCheck then
    return true
  end
  local owner = getfromweak(self.weakOwner)
  if not owner then
    return false
  end
  if not fIsLifecycleAlive(owner) then
    return false
  end
  if optChild and not fIsLifecycleAlive(optChild) then
    return false
  end
  return true
end

function WaterfallBase:Ctor(owner)
  self.indexBase = 1
  self.itemsInfo = {}
  self.navGroup = nil
  self.bAutoRefresh = true
  self.weakOwner = makeweak(owner)
  self.closeGuardEnable = true
  self.defProcessWidgetFunc = nil
  self.defRecycleWidgetFunc = nil
  self:Event("OnGetItemCount", self._OnGetItemCount, self)
  self:Event("OnProcessItemWidget", self._OnProcessWidget, self)
end

function WaterfallBase:DestroyNavGroup()
  if self.navGroup then
    WidgetUtil.RemoveOneNavigationGroup(self.navGroup)
    self.navGroup = nil
  end
end

function WaterfallBase:_OnGetItemCount()
  if not self:CloseGuardCheck() then
    return 0
  end
  return #self.itemsInfo
end

function WaterfallBase:_IndexC2L(index)
  return index + (1 - self.indexBase)
end

function WaterfallBase:_IndexL2C(index)
  return index - (1 - self.indexBase)
end

function WaterfallBase:_OnProcessWidget(index, widget)
  if not self:CloseGuardCheck(widget) then
    return
  end
  index = self:_IndexC2L(index)
  self:DoRecycle(widget)
  local initFunc = self.itemsInfo[index].overrideInitFunc or self.defProcessWidgetFunc
  if initFunc then
    initFunc(widget, self.itemsInfo[index].data)
  end
  widget.__waterfallItemInfo = self.itemsInfo[index]
  if self.navGroup then
    self.navGroup:AddNavWidgetToArray(widget)
  end
end

function WaterfallBase:DoRecycle(widget)
  if not self:CloseGuardCheck(widget) then
    return
  end
  if not widget.__waterfallItemInfo then
    return
  end
  local itemInfo = widget.__waterfallItemInfo
  local recycleFunc = itemInfo.overrideRecycleFunc or self.defRecycleWidgetFunc
  if recycleFunc then
    recycleFunc(widget)
  end
  widget.__waterfallItemInfo = nil
end

function WaterfallBase:ToggleAutoRefresh(bAutoRefresh)
  self.bAutoRefresh = bAutoRefresh
  if self.bAutoRefresh then
    self:RefreshAllItems()
  end
end

function WaterfallBase:RefreshAllItemsIndividually()
  for i = 1, #self.itemsInfo do
    local cppIdx = self:_IndexL2C(i)
    self:RefreshItem(cppIdx)
  end
end

function WaterfallBase:RefreshItemAt(idx)
  local cppIdx = self:_IndexL2C(idx)
  self:RefreshItem(cppIdx)
end

function WaterfallBase:InsertItem(itemData, idx, optOverrideInitFunc, optOverrideRecycleFunc)
  if idx == nil then
    idx = #self.itemsInfo + 1
  end
  if idx <= 0 or idx > #self.itemsInfo + 1 then
    return
  end
  table.insert(self.itemsInfo, {
    data = itemData,
    overrideInitFunc = optOverrideInitFunc,
    overrideRecycleFunc = optOverrideRecycleFunc
  })
  if self.bAutoRefresh then
    self:RefreshAllItems()
  end
end

function WaterfallBase:RemoveItem(idx)
  if idx <= 0 or idx > #self.itemsInfo then
    return
  end
  table.remove(self.itemsInfo, idx)
  if self.bAutoRefresh then
    self:RefreshAllItems()
  end
end

function WaterfallBase:GetWidgetAt(idx)
  return self:GetItemByIndex(idx - 1 + self.indexBase)
end

function WaterfallBase:UpdateItemData(itemData, idx)
  if idx <= 0 or idx > #self.itemsInfo then
    return
  end
  self.itemsInfo[idx].data = itemData
  if self.bAutoRefresh then
    self:RefreshItem(idx)
  end
end

function WaterfallBase:DataAt(idx)
  return self.itemsInfo[idx].data
end

function WaterfallBase:SetDataAt(idx, value)
  self.itemsInfo[idx].data = value
end

function WaterfallBase:WidgetToIndex(widget)
  assert(self.GetIndexByItem, "GetIndexByItem not supported by this kind of widget!")
  local idx = self:GetIndexByItem(widget)
  if idx == -1 then
    return nil
  end
  idx = idx - self.indexBase + 1
  return idx
end

function WaterfallBase:WidgetToData(widget)
  local idx = self:WidgetToIndex(widget)
  if idx then
    return self.itemsInfo[idx].data
  end
end

function WaterfallBase:ClearItems()
  self.itemsInfo = {}
  if self.bAutoRefresh then
    self:RefreshAllItems()
  end
end

function WaterfallBase:Len()
  return #self.itemsInfo
end

return WaterfallBase
