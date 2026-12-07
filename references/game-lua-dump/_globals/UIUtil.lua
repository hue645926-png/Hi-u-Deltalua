-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIUtil = {}

-- Original source @UIUtil.lua, lines 26-31.
-- First live path: PRIMARY._G[string:UIUtil][string:_AddDelegate]
UIUtil.UIUtil_AddDelegate = function(uiUserdata, delegateName)
  if UIUtil._mapUd2Delegates[uiUserdata] == nil then
    UIUtil._mapUd2Delegates[uiUserdata] = {}
  end
  UIUtil._mapUd2Delegates[uiUserdata][delegateName] = true
end

-- Original source @UIUtil.lua, lines 33-37.
-- First live path: PRIMARY._G[string:UIUtil][string:_RemoveDelegate]
UIUtil.UIUtil_RemoveDelegate = function(uiUserdata, delegateName)
  if UIUtil._mapUd2Delegates[uiUserdata] then
    UIUtil._mapUd2Delegates[uiUserdata][delegateName] = nil
  end
end

-- Original source @UIUtil.lua, lines 39-61.
-- First live path: PRIMARY._G[string:UIUtil][string:Event]
UIUtil.UIUtil_Event = function(uiUserdata, delegateName, fCallback, caller, ...)
  ensure(type(delegateName) == "string")
  local cppDelegateIns = uiUserdata[delegateName]
  if not cppDelegateIns then
    logframe(delegateName .. " not exists")
    return
  end
  UIUtil._AddDelegate(uiUserdata, delegateName)
  local fCallBackIns = CreateCallBack(fCallback, caller, ...)
  if type(cppDelegateIns) == "userdata" then
    if cppDelegateIns.Add then
      return cppDelegateIns:Add(fCallBackIns)
    elseif cppDelegateIns.Bind then
      return cppDelegateIns:Bind(fCallBackIns)
    end
  else
    logframe(tostring(cppDelegateIns) .. "  type is not correct", type(cppDelegateIns))
  end
end

-- Original source @UIUtil.lua, lines 63-76.
-- First live path: PRIMARY._G[string:UIUtil][string:RemoveEvent]
UIUtil.UIUtil_RemoveEvent = function(uiUserdata, delegateName)
  ensure(type(delegateName) == "string")
  local cppDelegateIns = uiUserdata[delegateName]
  if not cppDelegateIns then
    logframe(delegateName .. " not exists")
    return
  end
  UIUtil._RemoveDelegate(uiUserdata, delegateName)
  if type(cppDelegateIns) == "userdata" then
    cppDelegateIns:Clear()
  else
    logerror("current delegateName isnt matched with type 'userdata'", delegateName, uiUserdata)
  end
end

-- Original source @UIUtil.lua, lines 78-90.
-- First live path: PRIMARY._G[string:UIUtil][string:RemoveEventByHandle]
UIUtil.UIUtil_RemoveEventByHandle = function(uiUserdata, delegateName, handle)
  ensure(type(delegateName) == "string")
  local cppDelegateIns = uiUserdata[delegateName]
  if not cppDelegateIns then
    logframe(delegateName .. " not exists")
    return
  end
  if type(cppDelegateIns) == "userdata" then
    cppDelegateIns:Remove(handle)
  else
    logerror("current delegateName isnt matched with type 'userdata'", delegateName, uiUserdata)
  end
end

-- Original source @UIUtil.lua, lines 92-108.
-- First live path: PRIMARY._G[string:UIUtil][string:RemoveAllLuaEvent]
UIUtil.UIUtil_RemoveAllLuaEvent = function(uiUserdata)
  if UIUtil._mapUd2Delegates[uiUserdata] and next(UIUtil._mapUd2Delegates[uiUserdata]) then
    for _, delegateName in pairs(UIUtil._mapUd2Delegates[uiUserdata]) do
      local cppDelegateIns = uiUserdata[delegateName]
      if cppDelegateIns then
        if type(cppDelegateIns) == "userdata" then
          cppDelegateIns:Clear()
        else
          logerror("current delegateName isnt matched with type 'userdata'", delegateName, uiUserdata)
        end
      else
        logframe(delegateName .. " not exists")
      end
    end
    UIUtil._mapUd2Delegates[uiUserdata] = nil
  end
end

-- Original source @UIUtil.lua, lines 110-115.
-- First live path: PRIMARY._G[string:UIUtil][string:TryRemoveUWidgetDelegate]
UIUtil.UIUtil_TryRemoveUWidgetDelegate = function(widget, delegateName)
  if isinvalid(widget) then
    return
  end
  widget:RemoveEvent(delegateName)
end

-- Original source @UIUtil.lua, lines 120-129.
-- First live path: PRIMARY._G[string:UIUtil][string:WndCarouselPro]
UIUtil.UIUtil_WndCarouselPro = function(widget, namePrefix, fOnGetItemCount, fOnProcessCarouselItemWidget, fOnCarouselIndexChanged)
  local allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  local carouselProWidget = allMatch[1]
  carouselProWidget:SimpleInit(3, 3)
  carouselProWidget:Event("OnGetItemCount", fOnGetItemCount, widget)
  carouselProWidget:Event("OnLoadOuterData", fOnProcessCarouselItemWidget, widget)
  carouselProWidget:Event("OnPageChanged", fOnCarouselIndexChanged, widget)
  return carouselProWidget
end

-- Original source @UIUtil.lua, lines 131-152.
-- First live path: PRIMARY._G[string:UIUtil][string:SetActivePage]
UIUtil.UIUtil_SetActivePage = function(carouselProWidget, targetIdx)
  if carouselProWidget == nil then
    logerror("[ SWidgetCarouselPro ] ------------  carouselProWidget == nil, SetActivePage failed", carouselProWidget, "targetIdx:", targetIdx)
    return
  end
  if targetIdx == nil then
    logerror("[ SWidgetCarouselPro ] ------------  targetIdx == nil, SetActivePage failed", carouselProWidget)
    return
  end
  local RenderSize = carouselProWidget.RenderSize or 0
  if RenderSize <= 0 then
    logerror("[ SWidgetCarouselPro ] ------------  RenderSize is <= 0, SetActivePage failed", carouselProWidget, "targetIdx:", targetIdx)
    return
  end
  local PageSize = carouselProWidget.PageSize or 3
  logwarning("[ SWidgetCarouselPro ] ------------  UIUtil.SetActivePage(carouselProWidget, targetIdx)", carouselProWidget, "targetIdx:", targetIdx, "PageSize:", PageSize)
  if targetIdx >= PageSize or targetIdx < 0 then
    targetIdx = PageSize - 1
    logerror("targetIdx is out of range, correct to PageSize", targetIdx, PageSize)
  end
  carouselProWidget:SetActivePage(targetIdx)
end

-- Original source @UIUtil.lua, lines 154-159.
-- First live path: PRIMARY._G[string:UIUtil][string:BindCarouselProClickEvent]
UIUtil.UIUtil_BindCarouselProClickEvent = function(carouselProWidget, widget, fOnCarouselItemClicked)
  if carouselProWidget.Event and carouselProWidget.OnPageClicked then
    carouselProWidget:Event("OnPageClicked", fOnCarouselItemClicked, widget)
  end
  return carouselProWidget
end

-- Original source @UIUtil.lua, lines 161-166.
-- First live path: PRIMARY._G[string:UIUtil][string:BindCarouselProDragEvent]
UIUtil.UIUtil_BindCarouselProDragEvent = function(carouselProWidget, widget, fOnCarouselItemDragging)
  if carouselProWidget.Event and carouselProWidget.OnDragging then
    carouselProWidget:Event("OnDragging", fOnCarouselItemDragging, widget)
  end
  return carouselProWidget
end

-- Original source @UIUtil.lua, lines 168-173.
-- First live path: PRIMARY._G[string:UIUtil][string:BindCarouselCacheItemCountEvent]
UIUtil.UIUtil_BindCarouselCacheItemCountEvent = function(carouselProWidget, widget, fOnGetCacheItemCount)
  if carouselProWidget.Event and carouselProWidget.OnDragging then
    carouselProWidget:Event("OnGetCacheItemCount", fOnGetCacheItemCount, widget)
  end
  return carouselProWidget
end

-- Original source @UIUtil.lua, lines 178-185.
-- First live path: PRIMARY._G[string:UIUtil][string:WndCarouselProV2_Scroll]
UIUtil.UIUtil_WndCarouselProV2_Scroll = function(widget, namePrefix, fOnGetCarouselV2ItemCount, fOnProcessCarouselV2ItemWidget, fOnCarouselIndexChanged)
  local allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  local carouselProV2Widget = allMatch[1]
  carouselProV2Widget:Event("OnGetPageItemCount", fOnGetCarouselV2ItemCount, widget)
  carouselProV2Widget:Event("OnLoadOuterData", fOnProcessCarouselV2ItemWidget, widget)
  carouselProV2Widget:Event("OnPageChanged", fOnCarouselIndexChanged, widget)
  return carouselProV2Widget
end

-- Original source @UIUtil.lua, lines 187-197.
-- First live path: PRIMARY._G[string:UIUtil][string:SetTargetPageOnce]
UIUtil.UIUtil_SetTargetPageOnce = function(carouselProWidget, targetIdx)
  if carouselProWidget == nil then
    logerror("[ UDFExCommonCarouselProV2 ] ------------  carouselProWidget == nil, SetTargetPageOnce failed", carouselProWidget, "targetIdx:", targetIdx)
    return
  end
  if targetIdx == nil then
    logerror("[ UDFExCommonCarouselProV2 ] ------------  targetIdx == nil, SetTargetPageOnce failed", carouselProWidget)
    return
  end
  carouselProWidget:SetTargetPageOnce(targetIdx)
end

-- Original source @UIUtil.lua, lines 199-204.
-- First live path: PRIMARY._G[string:UIUtil][string:BindCarouselV2CacheItemCountEvent]
UIUtil.UIUtil_BindCarouselV2CacheItemCountEvent = function(carouselProWidget, widget, fOnGetCacheItemCount)
  if carouselProWidget.Event then
    carouselProWidget:Event("OnGetCacheItemCount", fOnGetCacheItemCount, widget)
  end
  return carouselProWidget
end

-- Original source @UIUtil.lua, lines 209-225.
-- First live path: PRIMARY._G[string:UIUtil][string:WndDropDownBox]
UIUtil.UIUtil_WndDropDownBox = function(widget, namePrefix, fOnCheckedIndexChanged, itemsKeyTextArr, itemsRightTextArr, initIndex)
  local allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  local dropDownBox = allMatch[1]
  if dropDownBox ~= nil then
    dropDownBox:Event("OnDropDownBoxIndexChanged", fOnCheckedIndexChanged, widget)
    
    function dropDownBox.SetTabIndex(dropDownBox, idx, bCallUserDelegate)
      bCallUserDelegate = setdefault(bCallUserDelegate, true)
      dropDownBox.__cppinst:SetTabIndex(idx, bCallUserDelegate)
    end
    
    if itemsKeyTextArr ~= nil and itemsRightTextArr ~= nil and initIndex ~= nil then
      UIUtil.InitDropDownBox(dropDownBox, itemsKeyTextArr, itemsRightTextArr, initIndex)
    end
  end
  return dropDownBox
end

-- Original source @UIUtil.lua, lines 227-231.
-- First live path: PRIMARY._G[string:UIUtil][string:InitDropDownBox]
UIUtil.UIUtil_InitDropDownBox = function(dropDownBox, itemsKeyTextArr, itemsRightTextArr, initIndex)
  dropDownBox.__cppinst:SetSubItems(itemsKeyTextArr, itemsRightTextArr)
  dropDownBox.__cppinst:SetTabIndex(initIndex, false)
  dropDownBox.__cppinst:RefreshDropDownBox(false)
end

-- Original source @UIUtil.lua, lines 233-236.
-- First live path: PRIMARY._G[string:UIUtil][string:SetDropDownBoxByIndex]
UIUtil.UIUtil_SetDropDownBoxByIndex = function(dropDownBox, initIndex)
  dropDownBox.__cppinst:SetTabIndex(initIndex, false)
  dropDownBox.__cppinst:RefreshDropDownBox(false)
end

-- Original source @UIUtil.lua, lines 241-261.
-- First live path: PRIMARY._G[string:UIUtil][string:WndTabGroupBox]
UIUtil.UIUtil_WndTabGroupBox = function(widget, namePrefix, fOnGetTabItemCount, fOnProcessTabItemWidget, fOnCheckedTabIndexChanged, fOnItemsUpdateFinished)
  local allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  local tabGroupBox = allMatch[1]
  tabGroupBox:Event("OnUserGetItemCount", fOnGetTabItemCount, widget)
  tabGroupBox:Event("OnUserProcessItemWidget", fOnProcessTabItemWidget, widget)
  tabGroupBox:Event("OnTabIndexChanged", fOnCheckedTabIndexChanged, widget)
  if fOnItemsUpdateFinished then
    tabGroupBox:Event("OnUserProcessItemsUpdateFinished", fOnItemsUpdateFinished, widget)
  end

  function tabGroupBox.SetTabIndex(tabGroupBox, idx, bCallUserDelegate)
    bCallUserDelegate = setdefault(bCallUserDelegate, true)
    tabGroupBox.__cppinst:SetTabIndex(idx, bCallUserDelegate)
  end

  UIThemeUtil.CheckIfAutoApplyTheme(tabGroupBox)
  return tabGroupBox
end

-- Original source @UIUtil.lua, lines 253-256.
-- First live path: PRIMARY.debug.registry[number:23368][string:_wtTabGroupTertiary][string:SetTabIndex]
UIUtil.wtTabGroupTertiary_SetTabIndex = function(tabGroupBox, idx, bCallUserDelegate)
  bCallUserDelegate = setdefault(bCallUserDelegate, true)
  tabGroupBox.__cppinst:SetTabIndex(idx, bCallUserDelegate)
end

-- Original source @UIUtil.lua, lines 263-288.
-- First live path: PRIMARY._G[string:UIUtil][string:WndTabGroupBoxClass2]
UIUtil.UIUtil_WndTabGroupBoxClass2 = function(widget, namePrefix, dataCountList, fOnUserCreateTabGroupItemWidget, fOnUserProcessSubItemWidget, fOnMainTabClicked, fOnSubTabClicked)
  local allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  local tabGroupBox = allMatch[1]
  if tabGroupBox.TabGroupDataCounts:Num() > 0 then
    for idx = 0, tabGroupBox.TabGroupDataCounts:Num() - 1 do
      tabGroupBox.TabGroupDataCounts:Remove(idx)
    end
  end
  for k, v in ipairs(dataCountList) do
    tabGroupBox.TabGroupDataCounts:Add(v)
  end
  tabGroupBox:InitTabGroupDataCounts(tabGroupBox.TabGroupDataCounts)
  tabGroupBox:Event("OnUserCreateTabGroupItemWidget", fOnUserCreateTabGroupItemWidget, widget)
  tabGroupBox:Event("OnUserProcessTabSubItemWidget", fOnUserProcessSubItemWidget, widget)
  tabGroupBox:Event("OnMainTabClicked", fOnMainTabClicked, widget)
  tabGroupBox:Event("OnSubTabClicked", fOnSubTabClicked, widget)
  return tabGroupBox
end

-- Original source @UIUtil.lua, lines 291-297.
-- First live path: PRIMARY._G[string:UIUtil][string:BindGroupEvent]
UIUtil.UIUtil_BindGroupEvent = function(widget, namePrefix, fOnMainTabClicked, fOnSubTabClicked)
  local allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  local tabGroupBox = allMatch[1]
  tabGroupBox:Event("OnMainTabClicked", fOnMainTabClicked, widget)
  tabGroupBox:Event("OnSubTabClicked", fOnSubTabClicked, widget)
  return tabGroupBox
end

-- Original source @UIUtil.lua, lines 305-326.
-- First live path: PRIMARY._G[string:UIUtil][string:WndScrollGridBox]
UIUtil.UIUtil_WndScrollGridBox = function(widget, namePrefix, fOnGetItemCount, fOnProcessItemWidget, fOnItemsUpdateFinished, bClearWhenClose)
  bClearWhenClose = setdefault(bClearWhenClose, false)
  local allMatch
  if not bClearWhenClose then
    allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  else
    allMatch = widget:MultiWnd(namePrefix, UIScrollListView)
  end
  local scrollGridBox = allMatch[1]
  scrollGridBox:Event("OnGetItemCount", fOnGetItemCount, widget)
  scrollGridBox:Event("OnProcessItemWidget", fOnProcessItemWidget, widget)
  if fOnItemsUpdateFinished then
    scrollGridBox:Event("OnProcessItemsUpdateFinished", fOnItemsUpdateFinished, widget)
  end
  return scrollGridBox
end

-- Original source @UIUtil.lua, lines 331-372.
-- First live path: PRIMARY._G[string:UIUtil][string:WndWaterfallScrollBox]
UIUtil.UIUtil_WndWaterfallScrollBox = function(widget, namePrefix, fOnGetItemCount, fOnProcessItemWidget, itemUINavId, fOnGetItemSize, bClearWhenClose)
  bClearWhenClose = setdefault(bClearWhenClose, false)
  local allMatch
  if not bClearWhenClose then
    allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  else
    allMatch = widget:MultiWnd(namePrefix, UIScrollListView)
  end
  local scrollGridBox = allMatch[1]
  scrollGridBox:Event("OnGetItemCount", fOnGetItemCount, widget)
  scrollGridBox:Event("OnProcessItemWidget", fOnProcessItemWidget, widget)
  if fOnGetItemSize then
    scrollGridBox:Event("OnGetItemSize", fOnGetItemSize, widget)
  end
  if itemUINavId then
    local uiSettings = UITable[itemUINavId]
    if uiSettings then
      local fRegisterCurrentCreationSetting = import("LuaUIBaseView").RegisterCurrentCreationSetting
      
      local function _fOnBeforeCreateItem()
        fRegisterCurrentCreationSetting(uiSettings.BPClassName, uiSettings)
      end
      
      local function _fOnAfterCreateItem()
        fRegisterCurrentCreationSetting(nil, nil)
      end
      
      scrollGridBox:Event("OnBeforeCreateItem", _fOnBeforeCreateItem)
      scrollGridBox:Event("OnAfterCreateItem", _fOnAfterCreateItem)
    else
      logerror("WndWaterfallScrollBox UISettings is nil, please check!!!!", UIName2ID.GetNameByID(itemUINavId))
    end
  end
  return scrollGridBox
end

-- Original source @UIUtil.lua, lines 376-394.
-- First live path: PRIMARY._G[string:UIUtil][string:WndScrollBox]
UIUtil.UIUtil_WndScrollBox = function(widget, namePrefix, fOnGetItemCount, fOnProcessItemWidget, bClearWhenClose)
  bClearWhenClose = setdefault(bClearWhenClose, false)
  local allMatch
  if not bClearWhenClose then
    allMatch = widget:MultiWnd(namePrefix, UIWidgetBase)
  else
    allMatch = widget:MultiWnd(namePrefix, UIScrollListView)
  end
  local scrollBox = allMatch[1]
  scrollBox:Event("OnGetItemCount", fOnGetItemCount, widget)
  scrollBox:Event("OnProcessItemWidget", fOnProcessItemWidget, widget)
  return scrollBox
end

-- Original source @UIUtil.lua, lines 396-406.
-- First live path: PRIMARY._G[string:UIUtil][string:UpdateDeleteBtnVisible]
UIUtil.UIUtil_UpdateDeleteBtnVisible = function(wtBtnDelete, curText)
  if wtBtnDelete then
    if curText ~= "" then
      wtBtnDelete:SetVisibility(ESlateVisibility.Visible)
    else
      wtBtnDelete:SetVisibility(ESlateVisibility.Hidden)
    end
  end
end

-- Original source @UIUtil.lua, lines 409-454.
-- First live path: PRIMARY._G[string:UIUtil][string:WndInputBoxWithBtn]
UIUtil.UIUtil_WndInputBoxWithBtn = function(widget, namePrefix, maxLength, maxLengthTipStr, fOnChangedCallbackIns, fOnCommittedCallbackIns, fOnCommonBtnClicked, fGetSavedTextCallbackIns, fRealSaveTextCallbackIns)
  namePrefix = setdefault(namePrefix, "WBP_InputBoxWithBtn")
  local wtCommonInputBoxWithBtn = widget:Wnd(namePrefix, UIWidgetBase)
  local wtBtnDelete = wtCommonInputBoxWithBtn:Wnd("wtButtonDelete", UIButton)
  local fOnProcessChangedCallbackIns = CreateCallBack(function(wtCommonInputBoxWithBtn, fixText, commitType)
    UIUtil.UpdateDeleteBtnVisible(wtBtnDelete, fixText)
    if fOnChangedCallbackIns then
      fOnChangedCallbackIns(fixText, commitType)
    end
  end, wtCommonInputBoxWithBtn)
  local fOnProcessCommittedCallbackIns = CreateCallBack(function(wtCommonInputBoxWithBtn, fixText, commitType)
    UIUtil.UpdateDeleteBtnVisible(wtBtnDelete, fixText)
    if fOnCommittedCallbackIns then
      fOnCommittedCallbackIns(fixText, commitType)
    end
  end, wtCommonInputBoxWithBtn)
  local wtEditableTextBox = UIUtil.WndEditTextBlock(wtCommonInputBoxWithBtn, "wtDFEditableTextBox", maxLength, maxLengthTipStr, fOnProcessChangedCallbackIns, fOnProcessCommittedCallbackIns, fGetSavedTextCallbackIns, fRealSaveTextCallbackIns)
  wtBtnDelete:Event("OnClicked", UIUtil.OnInputDeleteBtnClicked, wtEditableTextBox, wtBtnDelete)
  UIUtil.UpdateDeleteBtnVisible(wtBtnDelete, wtEditableTextBox:GetText())
  wtCommonInputBoxWithBtn.wtBtnDelete = wtBtnDelete
  wtCommonInputBoxWithBtn.wtEditableTextBox = wtEditableTextBox

  local function fOnProcessCommonBtnClicked(wtCommonInputBoxWithBtn)
    local curText = wtCommonInputBoxWithBtn.wtEditableTextBox:GetText()
    if fOnCommonBtnClicked then
      fOnCommonBtnClicked(curText)
    end
  end

  local wtInputCommonBtn = wtCommonInputBoxWithBtn:Wnd("wtCommonIconBtnFind", DFCommonButtonOnly)
  wtInputCommonBtn:Event("OnClicked", fOnProcessCommonBtnClicked, wtCommonInputBoxWithBtn)
  wtCommonInputBoxWithBtn.SetText = CreateCallBack(function(wtCommonInputBoxWithBtn, targetTxt)
    targetTxt = targetTxt or ""
    if wtCommonInputBoxWithBtn.wtEditableTextBox and wtCommonInputBoxWithBtn.wtEditableTextBox.SetText then
      wtCommonInputBoxWithBtn.wtEditableTextBox:SetText(targetTxt)
      UIUtil.UpdateDeleteBtnVisible(wtBtnDelete, targetTxt)
    end
  end, wtCommonInputBoxWithBtn)
  wtCommonInputBoxWithBtn.wtInputCommonBtn = wtInputCommonBtn
  return wtCommonInputBoxWithBtn
end

-- Original source @UIUtil.lua, lines 456-462.
-- First live path: PRIMARY._G[string:UIUtil][string:OnInputDeleteBtnClicked]
UIUtil.UIUtil_OnInputDeleteBtnClicked = function(wtEditableTextBox, wtBtnDelete)
  loginfo("UIUtil.OnInputDeleteBtnClicked(wtEditableTextBox)")
  if wtEditableTextBox and wtEditableTextBox.SetText then
    wtEditableTextBox:SetText("")
    UIUtil.UpdateDeleteBtnVisible(wtBtnDelete, "")
  end
end

-- Original source @UIUtil.lua, lines 483-492.
-- First live path: PRIMARY._G[string:UIUtil][string:WndEditTextBlock]
UIUtil.UIUtil_WndEditTextBlock = function(widget, namePrefix, maxLength, maxLengthTipStr, fOnChangedCallbackIns, fOnCommittedCallbackIns, fGetSavedTextCallbackIns, fRealSaveTextCallbackIns)
  maxLengthTipStr = setdefault(maxLengthTipStr, CommonConfig.Loc.MaxLength)
  maxLength = setdefault(maxLength, -1)
  local wtEditText = widget:Wnd(namePrefix, UITextBlock)
  if wtEditText then
    wtEditText:Event("OnTextChanged", table.partial(UIUtil._OnPresetTextChange, maxLength, maxLengthTipStr, fOnChangedCallbackIns), wtEditText)
    wtEditText:Event("OnTextCommitted", table.partial(UIUtil._OnPresetTextCommitted, maxLength, maxLengthTipStr, fOnCommittedCallbackIns, fGetSavedTextCallbackIns, fRealSaveTextCallbackIns), wtEditText)
  end
  return wtEditText
end

-- Original source @UIUtil.lua, lines 494-505.
-- First live path: PRIMARY._G[string:UIUtil][string:_TryMaxLength]
UIUtil.UIUtil_TryMaxLength = function(text, maxLength, maxLengthTipStr)
  maxLengthTipStr = setdefault(maxLengthTipStr, CommonConfig.Loc.MaxLength)
  local width, fixText
  fixText = text
  if 0 < maxLength then
    width, fixText = StringUtil.GetShowWidthV2(text, maxLength)
    if tostring(fixText) ~= tostring(text) then
      LuaGlobalEvents.evtManagerShowTip:Invoke(maxLengthTipStr)
    end
  end
  return width, fixText
end

-- Original source @UIUtil.lua, lines 507-520.
-- First live path: PRIMARY._G[string:UIUtil][string:_OnPresetTextChange]
UIUtil.UIUtil_OnPresetTextChange = function(maxLength, maxLengthTipStr, fOnChangedCallbackIns, wtEditText, text)
  local width, fixText = UIUtil._TryMaxLength(text, maxLength, maxLengthTipStr)
  local rawText = wtEditText:GetText()
  if tostring(fixText) ~= tostring(rawText) then
    wtEditText:SetText(fixText)
  end
  if fOnChangedCallbackIns then
    fOnChangedCallbackIns(fixText)
  end
end

-- Original source @UIUtil.lua, lines 522-542.
-- First live path: PRIMARY._G[string:UIUtil][string:_OnPresetTextCommitted]
UIUtil.UIUtil_OnPresetTextCommitted = function(maxLength, maxLengthTipStr, fOnCommittedCallbackIns, fGetSavedTextCallbackIns, fRealSaveTextCallbackIns, wtEditText, text, commitType)
  if commitType == ETextCommit.OnCleared or commitType == ETextCommit.OnUserMovedFocus then
    local width, fixText = UIUtil._TryMaxLength(text, maxLength, maxLengthTipStr)
    if fGetSavedTextCallbackIns then
      local savedText = fGetSavedTextCallbackIns() or ""
      if tostring(fixText) ~= tostring(savedText) then
        if fRealSaveTextCallbackIns then
          fRealSaveTextCallbackIns(fixText, commitType)
        end
      else
        logframe("UIUtil._OnPresetTextCommitted 对比后没有变化，不触发保存")
      end
    end
    if fOnCommittedCallbackIns then
      fOnCommittedCallbackIns(fixText, commitType)
    end
  end
end

-- Original source @UIUtil.lua, lines 554-567.
-- First live path: PRIMARY._G[string:UIUtil][string:WndTipsAnchor]
UIUtil.UIUtil_WndTipsAnchor = function(widget, name, fOnShowTips, fOnHideTips, overrideCaller)
  local tipsAnchor = widget:Wnd(name, UILightWidget)
  if tipsAnchor then
    local caller = overrideCaller or widget
    if fOnShowTips then
      tipsAnchor:Event("OnShowTipsEvent", fOnShowTips, caller)
    end
    if fOnHideTips then
      tipsAnchor:Event("OnHideTipsEvent", fOnHideTips, caller)
    end
  end
  return tipsAnchor
end

-- Original source @UIUtil.lua, lines 569-572.
-- First live path: PRIMARY._G[string:UIUtil][string:RemoveTipsAnchorEvent]
UIUtil.UIUtil_RemoveTipsAnchorEvent = function(widget)
  UIUtil.TryRemoveUWidgetDelegate(widget, "OnShowTipsEvent")
  UIUtil.TryRemoveUWidgetDelegate(widget, "OnHideTipsEvent")
end

-- Original source @UIUtil.lua, lines 583-595.
-- First live path: PRIMARY._G[string:UIUtil][string:WndMultiItems]
UIUtil.UIUtil_WndMultiItems = function(widget, fmt, maxCount, widgetLuaClass)
  local outWidgets = {}
  if 1 < maxCount then
    for idx = 1, maxCount do
      local targetWidgetName = string.format(fmt, idx)
      local targetWidget = widget:Wnd(targetWidgetName, widgetLuaClass)
      table.insert(outWidgets, targetWidget)
    end
  end
  return outWidgets
end

-- Original source @UIUtil.lua, lines 613-627.
-- First live path: PRIMARY._G[string:UIUtil][string:IsAOverlapByB]
UIUtil.UIUtil_IsAOverlapByB = function(boundingBoxA, boundingBoxB)
  if DEFAULT_OVERLAP_NEW == true then
    local V4BoundingBoxA = FVector4(boundingBoxA.X, boundingBoxA.Y, boundingBoxA.W, boundingBoxA.H)
    local V4BoundingBoxB = FVector4(boundingBoxB.X, boundingBoxB.Y, boundingBoxB.W, boundingBoxB.H)
    local V2CorrectVector = FVector2D(0, 0)
    return UGPUserInterfaceUtil.IsAOverlapByB(V4BoundingBoxA, V4BoundingBoxB, V2CorrectVector)
  else
    return UIUtil.IsAOverlapByB_Ori(boundingBoxA, boundingBoxB)
  end
end

-- Original source @UIUtil.lua, lines 629-674.
-- First live path: PRIMARY._G[string:UIUtil][string:IsAOverlapByB_Ori]
UIUtil.UIUtil_IsAOverlapByB_Ori = function(boundingBoxA, boundingBoxB)
  local aMinX = boundingBoxA.X
  local aMinY = boundingBoxA.Y
  local aMaxX = boundingBoxA.W
  local aMaxY = boundingBoxA.H
  local bMinX = boundingBoxB.X
  local bMinY = boundingBoxB.Y
  local bMaxX = boundingBoxB.W
  local bMaxY = boundingBoxB.H
  local correctVector2D = {X = 0, Y = 0}
  local aSize = (aMaxX - aMinX) * (aMaxY - aMinY)
  local bSize = (bMaxX - bMinX) * (bMaxY - bMinY)
  if not VersionUtil.IsShipping() then
    logframe("UIUtil.IsAOverlapByB(boundingBoxA, boundingBoxB)")
    logframe("----------------------boundingBoxA：", boundingBoxA.X, boundingBoxA.Y, boundingBoxA.W, boundingBoxA.H)
    logframe("----------------------boundingBoxB：", boundingBoxB.X, boundingBoxB.Y, boundingBoxB.W, boundingBoxB.H)
  end
  if aMinX >= bMinX and aMinY >= bMinY and aMaxX <= bMaxX and aMaxY <= bMaxY then
    return true, correctVector2D
  else
    if aSize <= bSize then
      if aMinX < bMinX then
        correctVector2D.X = bMinX - aMinX
      end
      if aMinY < bMinY then
        correctVector2D.Y = bMinY - aMinY
      end
      if aMaxX > bMaxX then
        correctVector2D.X = bMaxX - aMaxX
      end
      if aMaxY > bMaxY then
        correctVector2D.Y = bMaxY - aMaxY
      end
    else
      logframe("boundingBoxA cant overlaped by boundingBoxB, it is bigger than b")
    end
    return false, correctVector2D
  end
end

-- Original source @UIUtil.lua, lines 679-727.
-- First live path: PRIMARY._G[string:UIUtil][string:GetCorrectPosition]
UIUtil.UIUtil_GetCorrectPosition = function(adjustWidget, targetPos, deltaSpacing, containerWidget, bUseDesiredSize)
  bUseDesiredSize = setdefault(bUseDesiredSize, false)
  adjustWidget:ForceLayoutPrepass()
  local widgetSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(adjustWidget)
  widgetSlot:SetAnchors(topLeftAnchor)
  deltaSpacing = setdefault(deltaSpacing, defaultDeltaSpacing)
  targetPos = setdefault(targetPos, widgetSlot:GetPosition())
  local widgetAlignment = widgetSlot:GetAlignment()
  local widgetSize
  if bUseDesiredSize then
    widgetSize = adjustWidget:GetDesiredSize()
  else
    widgetSize = widgetSlot:GetSize()
  end
  local widgetPos = targetPos
  local screenSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
  local boundingBoxA = {
    X = widgetPos.X + -widgetAlignment.X * widgetSize.X,
    Y = widgetPos.Y + -widgetAlignment.Y * widgetSize.Y,
    W = widgetPos.X + (1 - widgetAlignment.X) * widgetSize.X,
    H = widgetPos.Y + (1 - widgetAlignment.Y) * widgetSize.Y
  }
  local boundingBoxB = {
    X = 0 + deltaSpacing,
    Y = 0 + deltaSpacing,
    W = screenSize.X / UWidgetLayoutLibrary.GetViewportScale(containerWidget or adjustWidget) - deltaSpacing,
    H = screenSize.Y / UWidgetLayoutLibrary.GetViewportScale(containerWidget or adjustWidget) - deltaSpacing
  }
  local bOverlaped, correctVector2D = UIUtil.IsAOverlapByB(boundingBoxA, boundingBoxB)
  if not bOverlaped then
    widgetPos.X = widgetPos.X + correctVector2D.X
    widgetPos.Y = widgetPos.Y + correctVector2D.Y
    return widgetPos, bOverlaped
  else
    return widgetPos, bOverlaped
  end
end

-- Original source @UIUtil.lua, lines 731-738.
-- First live path: PRIMARY._G[string:UIUtil][string:CorrectPositionInViewport]
UIUtil.UIUtil_CorrectPositionInViewport = function(adjustWidget, deltaSpacing, bUseDesiredSize)
  deltaSpacing = setdefault(deltaSpacing, defaultDeltaSpacing)
  local widgetSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(adjustWidget)
  local widgetCorrectPos, bOverlaped = UIUtil.GetCorrectPosition(adjustWidget, widgetSlot:GetPosition(), deltaSpacing, nil, bUseDesiredSize)
  widgetSlot:SetPosition(widgetCorrectPos)
  return bOverlaped
end

-- Original source @UIUtil.lua, lines 743-750.
-- First live path: PRIMARY._G[string:UIUtil][string:CorrectPositionInContainer]
UIUtil.UIUtil_CorrectPositionInContainer = function(adjustWidget, containerWidget, deltaSpacing)
  deltaSpacing = setdefault(deltaSpacing, defaultDeltaSpacing)
  local widgetSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(adjustWidget)
  local widgetCorrectPos, bOverlaped = UIUtil.GetCorrectPosition(adjustWidget, widgetSlot:GetPosition(), deltaSpacing, containerWidget)
  widgetSlot:SetPosition(widgetCorrectPos)
  return bOverlaped
end

-- Original source @UIUtil.lua, lines 754-771.
-- First live path: PRIMARY._G[string:UIUtil][string:CheckPositionIsOutOfScreen]
UIUtil.UIUtil_CheckPositionIsOutOfScreen = function(adjustWidget, targetPos)
  local leftOrRight = EUIPlaceDirection.Left
  local upOrDown = EUIPlaceDirection.Down
  local widgetPos = FVector2D(targetPos.X, targetPos.Y)
  local widgetCorrectPos, bOverlaped = UIUtil.GetCorrectPosition(adjustWidget, targetPos, 0)
  if widgetCorrectPos.X - widgetPos.X > 0 then
    leftOrRight = EUIPlaceDirection.Right
  else
    leftOrRight = EUIPlaceDirection.Left
  end
  if widgetCorrectPos.Y - widgetPos.Y > 0 then
    upOrDown = EUIPlaceDirection.Down
  else
    upOrDown = EUIPlaceDirection.Up
  end
  return leftOrRight, upOrDown
end

-- Original source @UIUtil.lua, lines 784-857.
-- First live path: PRIMARY._G[string:UIUtil][string:AttachWidgetTo]
UIUtil.UIUtil_AttachWidgetTo = function(containerWidget, adjustWidget, alignWidget, deltaSpacing, adjustAttachAlignment, alignAttachAlignment)
  assertlog(alignWidget, "UIUtil.AttachWidgetTo(...) alignWidget is nil, please check")
  assertlog(adjustWidget, "UIUtil.AttachWidgetTo(...) adjustWidget is nil, please check")
  deltaSpacing = setdefault(deltaSpacing, defaultDeltaSpacing)
  local containerGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(containerWidget)
  local containerAbsPosLT = containerGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local safePadding = Facade.UIManager:GetFrameSafeZonePadding()
  local localSafePadding = containerGeometry:AbsoluteToLocal(containerAbsPosLT + FVector2D(safePadding.Left, safePadding.Bottom))
  local containerLocalSize = containerGeometry:GetLocalSize()
  local adjustWidgetSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(adjustWidget)
  adjustWidgetSlot:SetAnchors(topLeftAnchor)
  local adjustWidgetLocalPos, adjustLocalSize, adjustWidgetAlignment = UIUtil._GenWidgetCalcInfo(containerWidget, adjustWidget)
  local alignWidgetLocalPos, alignLocalSize, alignWidgetAlignment = UIUtil._GenWidgetCalcInfo(containerWidget, alignWidget)
  if alignWidgetLocalPos.X < containerLocalSize.X * 0.5 then
    adjustAttachAlignment = setdefault(adjustAttachAlignment, LuaGlobalConst.TOP_LEFT_VECTOR)
    alignAttachAlignment = setdefault(alignAttachAlignment, LuaGlobalConst.TOP_RIGHT_VECTOR)
  else
    adjustAttachAlignment = setdefault(adjustAttachAlignment, LuaGlobalConst.TOP_RIGHT_VECTOR)
    alignAttachAlignment = setdefault(alignAttachAlignment, LuaGlobalConst.TOP_LEFT_VECTOR)
  end
  if IsInEditor() then
    local boundingBoxA = {
      X = adjustWidgetLocalPos.X + -adjustWidgetAlignment.X * adjustLocalSize.X,
      Y = adjustWidgetLocalPos.Y + -adjustWidgetAlignment.Y * adjustLocalSize.Y,
      W = adjustWidgetLocalPos.X + (1 - adjustWidgetAlignment.X) * adjustLocalSize.X,
      H = adjustWidgetLocalPos.Y + (1 - adjustWidgetAlignment.Y) * adjustLocalSize.Y
    }
    local boundingBoxB = {
      X = alignWidgetLocalPos.X + -alignWidgetAlignment.X * alignLocalSize.X,
      Y = alignWidgetLocalPos.Y + -alignWidgetAlignment.Y * alignLocalSize.Y,
      W = alignWidgetLocalPos.X + (1 - alignWidgetAlignment.X) * alignLocalSize.X,
      H = alignWidgetLocalPos.Y + (1 - alignWidgetAlignment.Y) * alignLocalSize.Y
    }
    loginfo("UIUtil.AttachWidgetTo")
    loginfo("----------------------boundingBoxA：", boundingBoxA.X, boundingBoxA.Y, boundingBoxA.W, boundingBoxA.H)
    loginfo("----------------------boundingBoxB：", boundingBoxB.X, boundingBoxB.Y, boundingBoxB.W, boundingBoxB.H)
  end
  local targetLocalPos = FVector2D(0, 0)
  targetLocalPos.X = alignWidgetLocalPos.X - alignWidgetAlignment.X * alignLocalSize.X
  targetLocalPos.Y = alignWidgetLocalPos.Y - alignWidgetAlignment.Y * alignLocalSize.Y
  targetLocalPos.X = targetLocalPos.X + adjustWidgetAlignment.X * adjustLocalSize.X
  targetLocalPos.Y = targetLocalPos.Y + adjustWidgetAlignment.Y * adjustLocalSize.Y
  targetLocalPos.X = targetLocalPos.X + alignAttachAlignment.X * (alignLocalSize.X + deltaSpacing)
  targetLocalPos.Y = targetLocalPos.Y + alignAttachAlignment.Y * (alignLocalSize.Y + deltaSpacing)
  targetLocalPos.X = targetLocalPos.X - adjustAttachAlignment.X * (adjustLocalSize.X + deltaSpacing)
  targetLocalPos.Y = targetLocalPos.Y - adjustAttachAlignment.Y * (adjustLocalSize.Y + deltaSpacing)
  targetLocalPos.X = targetLocalPos.X - localSafePadding.X
  targetLocalPos.Y = targetLocalPos.Y + localSafePadding.Y
  adjustWidgetSlot:SetPosition(targetLocalPos)
end

-- Original source @UIUtil.lua, lines 861-911.
-- First live path: PRIMARY._G[string:UIUtil][string:AttachWidgetToMouse].<upvalue:_AttachWidgetToMouse>
UIUtil.UIUtil_AttachWidgetToMouse = function(containerWidget, adjustWidget, deltaSpacing, adjustAttachAlignment, correctDeltaSpacing)
  deltaSpacing = setdefault(deltaSpacing, defaultMouseDeltaSpacing)
  local containerGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(containerWidget)
  local containerAbsPosLT = containerGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local safePadding = Facade.UIManager:GetFrameSafeZonePadding()
  local localSafePadding = containerGeometry:AbsoluteToLocal(containerAbsPosLT + FVector2D(safePadding.Left, safePadding.Bottom))
  local containerLocalSize = containerGeometry:GetLocalSize()
  local adjustWidgetSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(adjustWidget)
  adjustWidgetSlot:SetAnchors(topLeftAnchor)
  local adjustWidgetLocalPos, adjustLocalSize, adjustWidgetAlignment = UIUtil._GenWidgetCalcInfo(containerWidget, adjustWidget, true)
  local mousePos = UIUtil._GenMouseCalcInfo(containerWidget, true)
  if mousePos.X < containerLocalSize.X * 0.5 then
    adjustAttachAlignment = setdefault(adjustAttachAlignment, LuaGlobalConst.TOP_LEFT_VECTOR)
  else
    adjustAttachAlignment = setdefault(adjustAttachAlignment, LuaGlobalConst.TOP_RIGHT_VECTOR)
  end
  local targetLocalPos = FVector2D(0, 0)
  targetLocalPos.X = mousePos.X
  targetLocalPos.Y = mousePos.Y
  targetLocalPos.X = targetLocalPos.X + adjustWidgetAlignment.X * adjustLocalSize.X
  targetLocalPos.Y = targetLocalPos.Y + adjustWidgetAlignment.Y * adjustLocalSize.Y
  targetLocalPos.X = targetLocalPos.X + deltaSpacing.X
  targetLocalPos.Y = targetLocalPos.Y + deltaSpacing.Y
  targetLocalPos.X = targetLocalPos.X - adjustAttachAlignment.X * adjustLocalSize.X
  targetLocalPos.Y = targetLocalPos.Y - adjustAttachAlignment.Y * adjustLocalSize.Y
  targetLocalPos.X = targetLocalPos.X - localSafePadding.X
  targetLocalPos.Y = targetLocalPos.Y + localSafePadding.Y
  local widgetCorrectPos, bOverlaped = UIUtil.GetCorrectPosition(adjustWidget, targetLocalPos, correctDeltaSpacing, containerWidget, true)
  adjustWidgetSlot:SetPosition(widgetCorrectPos)
end

-- Original source @UIUtil.lua, lines 921-933.
-- First live path: PRIMARY._G[string:UIUtil][string:AttachWidgetToMouse]
UIUtil.UIUtil_AttachWidgetToMouse__L921_933 = function(containerWidget, adjustWidget, deltaSpacing, adjustAttachAlignment, correctDeltaSpacing)
  local function funcProxy()
    if hasdestroy(adjustWidget) then
      UIUtil.DetachWidgetFromMouse(adjustWidget)
    else
      _AttachWidgetToMouse(containerWidget, adjustWidget, deltaSpacing, adjustAttachAlignment, correctDeltaSpacing)
    end
  end

  local handle = Facade.UIManager:GetInputMonitor():AddMouseMoveListener(funcProxy)
  uiInst2MouseMoveHandleMap[adjustWidget] = handle
  funcProxy()
end

-- Original source @UIUtil.lua, lines 935-975.
-- First live path: PRIMARY._G[string:UIUtil][string:AttachWidgetToMouse2].<upvalue:_AttachWidgetToMouse2>
UIUtil.UIUtil_AttachWidgetToMouse2 = function(adjustWidget, screenSpacing, mouseSpacing)
  screenSpacing = setdefault(screenSpacing, defaultMouseDeltaSpacing)
  mouseSpacing = setdefault(mouseSpacing, defaultMouseDeltaSpacing)
  local mousePosPlatform = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  local viewportGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(GetGameInstance())
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local mouseToViewportPos = viewportGeometry:AbsoluteToLocal(mousePosPlatform)
  local bLeftScreen = mouseToViewportPos.X < viewportLocalSize.X * 0.5
  local bTopScreen = mouseToViewportPos.Y < viewportLocalSize.Y * 0.5
  local alignment = FVector2D(0, 0)
  if not bLeftScreen then
    alignment.X = 1
    mouseSpacing = FVector2D(mouseSpacing.X * -1, mouseSpacing.Y)
  end
  if not bTopScreen then
    alignment.Y = 1
    mouseSpacing = FVector2D(mouseSpacing.X, mouseSpacing.Y * -1)
  end
  mouseToViewportPos = mouseToViewportPos + mouseSpacing
  mouseToViewportPos.X = math.max(screenSpacing.X, math.min(mouseToViewportPos.X, viewportLocalSize.X - screenSpacing.X))
  mouseToViewportPos.Y = math.max(screenSpacing.Y, math.min(mouseToViewportPos.Y, viewportLocalSize.Y - screenSpacing.Y))
  mousePosPlatform = viewportGeometry:LocalToAbsolute(mouseToViewportPos)
  local parentWidget = adjustWidget:GetParent()
  local parentWidgetGeometry = parentWidget:GetCachedGeometry()
  local mouseToParentPos = parentWidgetGeometry:AbsoluteToLocal(mousePosPlatform)
  local slot = adjustWidget.Slot
  slot:SetAlignment(alignment)
  slot:SetPosition(mouseToParentPos)
  slot:SetAutoSize(true)
  slot:SetAnchors(topLeftAnchor)
end

-- Original source @UIUtil.lua, lines 980-992.
-- First live path: PRIMARY._G[string:UIUtil][string:AttachWidgetToMouse2]
UIUtil.UIUtil_AttachWidgetToMouse2__L980_992 = function(adjustWidget, screenSpacing, mouseSpacing)
  local function funcProxy()
    if hasdestroy(adjustWidget) or not adjustWidget:GetParent() then
      UIUtil.DetachWidgetFromMouse(adjustWidget)
    else
      _AttachWidgetToMouse2(adjustWidget, screenSpacing, mouseSpacing)
    end
  end

  local handle = Facade.UIManager:GetInputMonitor():AddMouseMoveListener(funcProxy)
  uiInst2MouseMoveHandleMap[adjustWidget] = handle
  funcProxy()
end

-- Original source @UIUtil.lua, lines 994-1000.
-- First live path: PRIMARY._G[string:UIUtil][string:DetachWidgetFromMouse]
UIUtil.UIUtil_DetachWidgetFromMouse = function(uiInst)
  local handle = uiInst2MouseMoveHandleMap[uiInst]
  if handle then
    Facade.UIManager:GetInputMonitor():RemoveMouseMoveListener(handle)
    uiInst2MouseMoveHandleMap[uiInst] = nil
  end
end

-- Original source @UIUtil.lua, lines 1002-1023.
-- First live path: PRIMARY._G[string:UIUtil][string:_GenWidgetCalcInfo]
UIUtil.UIUtil_GenWidgetCalcInfo = function(containerWidget, widget, bRelativeToContainer)
  widget:ForceLayoutPrepass()
  local containerGeometry
  if bRelativeToContainer then
    containerWidget:ForceLayoutPrepass()
    containerGeometry = containerWidget:GetCachedGeometry()
  else
    containerGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(containerWidget)
  end
  local wigetGeometry = widget:GetCachedGeometry()
  local wigetSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(widget)
  local widgetLocalSize = wigetGeometry:GetLocalSize()
  local wigetAlignment = wigetSlot and wigetSlot.GetAlignment and wigetSlot:GetAlignment() or LuaGlobalConst.TOP_LEFT_VECTOR
  local wigetAbsolutePos = wigetGeometry:GetAbsolutePositionAtCoordinates(wigetAlignment)
  local wigetLocalPos = containerGeometry:AbsoluteToLocal(wigetAbsolutePos)
  return wigetLocalPos, widgetLocalSize, wigetAlignment
end

-- Original source @UIUtil.lua, lines 1025-1038.
-- First live path: PRIMARY._G[string:UIUtil][string:_GenMouseCalcInfo]
UIUtil.UIUtil_GenMouseCalcInfo = function(containerWidget, bRelativeToContainer)
  local containerGeometry
  if bRelativeToContainer then
    containerWidget:ForceLayoutPrepass()
    containerGeometry = containerWidget:GetCachedGeometry()
  else
    containerGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(containerWidget)
  end
  local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  local mouseLocalPos = containerGeometry:AbsoluteToLocal(mousePos)
  return mouseLocalPos
end

-- Original source @UIUtil.lua, lines 1043-1046.
-- First live path: PRIMARY._G[string:UIUtil][string:AddWidgetToParent_Full]
UIUtil.UIUtil_AddWidgetToParent_Full = function(widget, parent)
  parent:AddChild(widget)
  UIUtil.SetWidgetToParent_Full(widget, parent)
end

-- Original source @UIUtil.lua, lines 1053-1069.
-- First live path: PRIMARY._G[string:UIUtil][string:SetWidgetToParent_Full]
UIUtil.UIUtil_SetWidgetToParent_Full = function(widget, parent)
  local parentClass = LAI.GetObjectClass(parent)
  local slot
  if parentClass == UOverlay or parentClass == UDFOverlay then
    local overlaySlot = UWidgetLayoutLibrary.SlotAsOverlaySlot(widget)
    if overlaySlot then
      overlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
      overlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
    end
  elseif parentClass == UCanvasPanel or parentClass == UDFCanvasPanel then
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(widget)
    if canvasSlot then
      canvasSlot:SetAnchors(fullAnchor)
      canvasSlot:SetOffsets(fullOffset)
    end
  end
end

-- Original source @UIUtil.lua, lines 1072-1102.
-- First live path: PRIMARY._G[string:UIUtil][string:CheckAbsolutePointInsideWidget]
UIUtil.UIUtil_CheckAbsolutePointInsideWidget = function(widget, absolutePosition)
  local bIsValid = isvalid(widget) and widget.GetCachedGeometry
  if not bIsValid then
    return false
  end
  local boundingBoxA = {
    X = absolutePosition.X,
    Y = absolutePosition.Y,
    W = absolutePosition.X,
    H = absolutePosition.Y
  }
  local widgetGeometry = widget:GetCachedGeometry()
  bIsValid = isvalid(widgetGeometry) and widgetGeometry.GetAbsolutePositionAtCoordinates and widgetGeometry.GetAbsoluteSize
  if not bIsValid then
    return false
  end
  local wigetAbsolutePos = widgetGeometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.TOP_LEFT_VECTOR)
  local widgetAbsSize = widgetGeometry:GetAbsoluteSize()
  local boundingBoxB = {
    X = wigetAbsolutePos.X,
    Y = wigetAbsolutePos.Y,
    W = wigetAbsolutePos.X + widgetAbsSize.X,
    H = wigetAbsolutePos.Y + widgetAbsSize.Y
  }
  return UIUtil.IsAOverlapByB(boundingBoxA, boundingBoxB)
end

-- Original source @UIUtil.lua, lines 1104-1124.
-- First live path: PRIMARY._G[string:UIUtil][string:CheckAbsolutePointInsideViewport]
UIUtil.UIUtil_CheckAbsolutePointInsideViewport = function(widget, absolutePosition)
  local safePadding = Facade.UIManager:GetFrameSafeZonePadding()
  local boundingBoxA = {
    X = absolutePosition.X,
    Y = absolutePosition.Y,
    W = absolutePosition.X,
    H = absolutePosition.Y
  }
  local viewportGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(widget)
  local viewportAbsolutePos = viewportGeometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.TOP_LEFT_VECTOR)
  local viewportAbsSize = viewportGeometry:GetAbsoluteSize()
  local boundingBoxB = {
    X = viewportAbsolutePos.X,
    Y = viewportAbsolutePos.Y,
    W = viewportAbsolutePos.X + viewportAbsSize.X,
    H = viewportAbsolutePos.Y + viewportAbsSize.Y
  }
  return UIUtil.IsAOverlapByB(boundingBoxA, boundingBoxB)
end

-- Original source @UIUtil.lua, lines 1130-1163.
-- First live path: PRIMARY._G[string:UIUtil][string:UpdateItemWithFun]
UIUtil.UIUtil_UpdateItemWithFun = function(content, uiNavID, datas, items, onUpdateItemFun)
  local lastIndex = 0
  local index = 1
  if datas then
    for key, value in pairs(datas) do
      local item
      if index > #items then
        local function OnCreateSubUIFinished(newItem)
          if newItem then
            table.insert(items, newItem)
            
            item = newItem
            content:AddChild(item)
            item:SelfHitTestInvisible()
            onUpdateItemFun(item, value, index)
            lastIndex = index
            index = index + 1
          end
        end
        
        Facade.UIManager:AsyncCreateSubUI(uiNavID, OnCreateSubUIFinished)
      else
        item = items[index]
        item:SelfHitTestInvisible()
        onUpdateItemFun(item, value, index)
        lastIndex = index
        index = index + 1
      end
    end
  end
  for index = lastIndex + 1, #items do
    if items[index] then
      items[index]:Collapsed()
    end
  end
end

-- Original source @UIUtil.lua, lines 1166-1200.
-- First live path: PRIMARY._G[string:UIUtil][string:SyncUpdateItemWithFun]
UIUtil.UIUtil_SyncUpdateItemWithFun = function(ownerIns, content, uiNavID, datas, items, onUpdateItemFun)
  local lastIndex = 0
  local index = 1
  if datas then
    for key, value in pairs(datas) do
      local item
      if index > #items then
        local function OnCreateSubUIFinished(newItem)
          if newItem then
            table.insert(items, newItem)
            
            item = newItem
            content:AddChild(item)
            item:SelfHitTestInvisible()
            onUpdateItemFun(item, value, index)
            lastIndex = index
            index = index + 1
          end
        end
        
        local newItem = Facade.UIManager:CreateSubUIBindOwner(ownerIns, uiNavID)
        OnCreateSubUIFinished(newItem)
      else
        item = items[index]
        item:SelfHitTestInvisible()
        onUpdateItemFun(item, value, index)
        lastIndex = index
        index = index + 1
      end
    end
  end
  for index = lastIndex + 1, #items do
    if items[index] then
      items[index]:Collapsed()
    end
  end
end

-- Original source @UIUtil.lua, lines 1205-1211.
-- First live path: PRIMARY._G[string:UIUtil][string:GetLuaClass]
UIUtil.UIUtil_GetLuaClass = function(cppIns)
  local className = LAI.GetObjectClassName(cppIns)
  local newLuaClass = UIBPCls2LuaPath[className]
  if newLuaClass then
    return newLuaClass or ""
  end
end

-- Original source @UIUtil.lua, lines 1213-1225.
-- First live path: PRIMARY._G[string:UIUtil][string:GetLuaClassByCppClsName]
UIUtil.UIUtil_GetLuaClassByCppClsName = function(cppClsName)
  local luaPath = UIBPCls2LuaPath[cppClsName]
  if luaPath then
    return luaPath
  end
  local uiNavID = UIBPCls2ID[cppClsName]
  local UISettings = UITable[uiNavID]
  if UISettings and UISettings.LuaPath then
    return UISettings.LuaPath
  end
  logframe("[HUD 统一接入 Debug] 无法通过此蓝图ClassName找到对应UITable配置, 将使用默认lua基类绑定:", cppClsName)
  return nil
end

-- Original source @UIUtil.lua, lines 1227-1239.
-- First live path: PRIMARY._G[string:UIUtil][string:GetCppClsNameByBPPath]
UIUtil.UIUtil_GetCppClsNameByBPPath = function(bpPath)
  if UIBPPath2Cls[bpPath] then
    return UIBPPath2Cls[bpPath]
  else
    local bpClassName = string.match(bpPath, ".*%.(.*)")
    if not string.isempty(bpClassName) then
      bpClassName = bpClassName .. "_C"
      logframe("[HUD 统一接入 Debug] 无法通过此蓝图bpPath找到对应ClassName, 使用拼接方式转换得出:", bpPath, bpClassName)
      return bpClassName
    end
  end
  return nil
end

-- Original source @UIUtil.lua, lines 1241-1248.
-- First live path: PRIMARY._G[string:UIUtil][string:IsGeometryValid]
UIUtil.UIUtil_IsGeometryValid = function(geometry)
  if geometry == nil or type(geometry) ~= "userdata" then
    return false
  end
  local size = geometry.Size
  return size.X > 0.01 and 0.01 < size.Y
end

-- Original source @UIUtil.lua, lines 1253-1255.
-- First live path: PRIMARY._G[string:UIUtil][string:SimplePlayAnim]
UIUtil.UIUtil_SimplePlayAnim = function(bpIns, anim)
  bpIns:PlayAnimation(anim, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @UIUtil.lua, lines 1257-1266.
-- First live path: PRIMARY._G[string:UIUtil][string:CheckVisibilityIsVisible]
UIUtil.UIUtil_CheckVisibilityIsVisible = function(visibility)
  if visibility == ESlateVisibility.Visible or visibility == ESlateVisibility.HitTestInvisible or visibility == ESlateVisibility.HitTestSelfOnly or visibility == ESlateVisibility.SelfHitTestInvisible then
    return true
  else
    return false
  end
end

-- Original source @UIUtil.lua, lines 1268-1282.
-- First live path: PRIMARY._G[string:UIUtil][string:GetDebugVisibility2String]
UIUtil.UIUtil_GetDebugVisibility2String = function(visibility)
  if visibility == ESlateVisibility.Visible then
    return "ESlateVisibility.Visible"
  elseif visibility == ESlateVisibility.HitTestInvisible then
    return "ESlateVisibility.HitTestInvisible"
  elseif visibility == ESlateVisibility.HitTestSelfOnly then
    return "ESlateVisibility.HitTestSelfOnly"
  elseif visibility == ESlateVisibility.SelfHitTestInvisible then
    return "ESlateVisibility.SelfHitTestInvisible"
  elseif visibility == ESlateVisibility.Collapsed then
    return "ESlateVisibility.Collapsed"
  elseif visibility == ESlateVisibility.Hidden then
    return "ESlateVisibility.Hidden"
  end
end

-- Original source @UIUtil.lua, lines 1285-1294.
-- First live path: PRIMARY._G[string:UIUtil][string:EnableUIs]
UIUtil.UIUtil_EnableUIs = function()
  for _, layerType in pairs(EUILayer) do
    Facade.UIManager:SetLayerVisible(layerType, true, ELayerRuleChangeReason.BusinessPending)
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "EnableAllScreenMessages", nil)
end

-- Original source @UIUtil.lua, lines 1296-1305.
-- First live path: PRIMARY._G[string:UIUtil][string:DisableUIs]
UIUtil.UIUtil_DisableUIs = function()
  for _, layerType in pairs(EUILayer) do
    Facade.UIManager:SetLayerVisible(layerType, false, ELayerRuleChangeReason.BusinessPending)
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "DisableAllScreenMessages", nil)
end

-- Original source @UIUtil.lua, lines 1308-1333.
-- First live path: PRIMARY._G[string:UIUtil][string:AddScrollBoxClickStopScroll]
UIUtil.UIUtil_AddScrollBoxClickStopScroll = function(scrollBoxWidget, caller)
  local weakUIIns = setmetatable({}, weakmeta)
  weakUIIns[1] = scrollBoxWidget
  if not scrollBoxWidget then
    logerror("UIUtil.AddScrollBoxClickStopScroll scrollBoxWidget is nil")
    return
  end
  if not scrollBoxWidget.EndInertialScrolling then
    logerror("UIUtil.AddScrollBoxClickStopScroll scrollBoxWidget.EndInertialScrolling is nil")
    return
  end
  local UDFMGameHudDelegates = import("DFMGameHudDelegates")

  local function func(caller, mouseEvent)
    local scrollBoxWidget = weakUIIns[1]
    local absolutePoint = mouseEvent:GetScreenSpacePosition()
    local bInside = UIUtil.CheckAbsolutePointInsideWidget(scrollBoxWidget, absolutePoint)
    loginfo("ScrollBoxClickStopScroll", bInside)
    if bInside then
      scrollBoxWidget:EndInertialScrolling()
    end
  end

  local buttonDownHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(func, caller)
  return buttonDownHandle
end

-- Original source @UIUtil.lua, lines 1335-1342.
-- First live path: PRIMARY._G[string:UIUtil][string:RemoveScrollBoxClickStopScroll]
UIUtil.UIUtil_RemoveScrollBoxClickStopScroll = function(handle)
  if handle then
    local UDFMGameHudDelegates = import("DFMGameHudDelegates")
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(handle)
  else
    logerror("UIUtil.RemoveScrollBoxClickStopScroll handle is nil")
  end
end

-- Original source @UIUtil.lua, lines 1346-1349.
-- First live path: PRIMARY._G[string:UIUtil][string:GetAsyncGid]
UIUtil.UIUtil_GetAsyncGid = function()
  asyncGidBase = asyncGidBase + 1
  return asyncGidBase
end

-- Original source @UIUtil.lua, lines 1357-1364.
-- First live path: PRIMARY._G[string:UIUtil][string:CreateCacheInfo]
UIUtil.UIUtil_CreateCacheInfo = function(uiNavId, ...)
  local cacheInfo = {
    UINavID = uiNavId,
    params = {
      ...
    }
  }
  cacheInfo.params.n = select("#", ...)
  return cacheInfo
end

-- Original source @UIUtil.lua, lines 1366-1386.
-- First live path: PRIMARY._G[string:UIUtil][string:UnbindLuaCppRef]
UIUtil.UIUtil_UnbindLuaCppRef = function(uiIns)
  if uiIns then
    rawset(uiIns, "_wndWidgets", {})
    rawset(uiIns, "_childWidgets", {})
    rawset(uiIns, "_mapName2Widget", {})
    if isvalid(uiIns) and uiIns.GetCppInst then
      local cppInst = uiIns:GetCppInst()
      if isvalid(cppInst) and uiIns.HasInjectLua and uiIns:HasInjectLua() and not uiIns._dontClearLuaInject then
        ULuautils.ClearLuaInject(uiIns)
      end
    end
  end
end

return UIUtil
