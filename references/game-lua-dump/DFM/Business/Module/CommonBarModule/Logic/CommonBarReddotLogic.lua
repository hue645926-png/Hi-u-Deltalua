-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic
-- Debug sources: @CommonBarReddotLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarReddotLogic = {}

-- Original source @CommonBarReddotLogic.lua, lines 10-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:ClearReddotProxyListByGroup]
CommonBarReddotLogic.ClearReddotProxyListByGroup = function(groupName)
  local proxyList = CommonBarReddotLogic._mapGroupName2ProxyList[groupName]
  if proxyList and next(proxyList) then
    for _, proxy in ipairs(proxyList) do
      if proxy.bNewReddotTrie then
        Module.ReddotTrie:UnRegisterStaticReddotDot(proxy.curProxy)
      else
        logerror("CommonBarReddotLogic.ClearReddotProxyListByGroup 旧红点遗址", groupName)
      end
    end
  end
  CommonBarReddotLogic._mapGroupName2ProxyList[groupName] = {}
  loginfo("[ 红点迁移 ] CommonBarReddotLogic.ClearReddotProxyListByGroup", groupName)
end

-- Original source @CommonBarReddotLogic.lua, lines 28-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:UpdateReddotByGroup]
CommonBarReddotLogic.UpdateReddotByGroup = function(topTabGroupRegInfo, wtTabGroup, groupName, placeOffsetV2D)
  if topTabGroupRegInfo.bNewReddotTrie then
    CommonBarReddotLogic.UpdateReddotTrieByGroup(topTabGroupRegInfo, wtTabGroup, groupName, placeOffsetV2D)
  else
    CommonBarReddotLogic.UpdateReddotOldByGroup(topTabGroupRegInfo, wtTabGroup, groupName, placeOffsetV2D)
  end
  loginfo("[ 红点迁移 ] CommonBarReddotLogic.UpdateReddotByGroup", groupName)
end

-- Original source @CommonBarReddotLogic.lua, lines 38-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:UpdateReddotTrieByGroup]
CommonBarReddotLogic.UpdateReddotTrieByGroup = function(topTabGroupRegInfo, wtTabGroup, groupName, placeOffsetV2D)
  local reddotTrieRegItemList = topTabGroupRegInfo.reddotTrieRegItemList
  if reddotTrieRegItemList and next(reddotTrieRegItemList) then
    for i, reddotTrieRegItem in ipairs(reddotTrieRegItemList) do
      local targetWidget = wtTabGroup:GetChildTabByIndex(i)
      if targetWidget then
        local tabSize = targetWidget:GetDesiredSize()
        local curProxy = CommonBarReddotLogic.RegReddotTrie(targetWidget, groupName, reddotTrieRegItem, nil, FVector2D(tabSize.X - 30, 50))
      end
    end
  end
  logwarning("[ 红点迁移 ] 新红点 CommonBarReddotLogic.UpdateReddotTrieByGroup", groupName)
end

-- Original source @CommonBarReddotLogic.lua, lines 54-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:RegReddotTrie]
CommonBarReddotLogic.RegReddotTrie = function(targetWidget, groupName, reddotTrieRegItem, fPlaceOperation, placeOffsetV2D)
  local curProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(targetWidget, reddotTrieRegItem.reddotDataConfigWithStyleList)
  local reddotParams = {
    placeMode = EReddotPlaceMode.Custom,
    fPlaceOperation = fPlaceOperation,
    placeOffset = placeOffsetV2D
  }
  curProxy:SetData(reddotParams)
  curProxy:UpdateDotVisibility()
  if groupName and groupName ~= "" then
    declare_if_nil(CommonBarReddotLogic._mapGroupName2ProxyList, groupName, {})
    table.insert(CommonBarReddotLogic._mapGroupName2ProxyList[groupName], {
      uiNavId = reddotTrieRegItem.uiNavId,
      curProxy = curProxy,
      bNewReddotTrie = true
    })
  end
  loginfo("[ 红点迁移 ] ----- 注册 新红点 CommonBarReddotLogic.RegReddotTrie", targetWidget, groupName, reddotTrieRegItem, fPlaceOperation, placeOffsetV2D)
  return curProxy
end

-- Original source @CommonBarReddotLogic.lua, lines 78-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:UpdateReddotOldByGroup]
CommonBarReddotLogic.UpdateReddotOldByGroup = function(topTabGroupRegInfo, wtTabGroup, groupName, placeOffsetV2D)
  local reddotRegItemList = topTabGroupRegInfo.reddotRegItemList
  if reddotRegItemList and next(reddotRegItemList) then
    for i, reddotRegItem in ipairs(reddotRegItemList) do
      if next(reddotRegItem) then
        local targetWidget = wtTabGroup:GetChildTabByIndex(i)
        if targetWidget then
          local tabSize = targetWidget:GetDesiredSize()
          local curProxy = CommonBarReddotLogic.RegReddotOld(targetWidget, groupName, reddotRegItem, nil, FVector2D(tabSize.X - 30, 50))
          logwarning()
        end
      end
    end
  end
  loginfo("[ 红点迁移 ] 旧红点 CommonBarReddotLogic.UpdateReddotOldByGroup", groupName)
end

-- Original source @CommonBarReddotLogic.lua, lines 100-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:RegReddotOld]
CommonBarReddotLogic.RegReddotOld = function(targetWidget, groupName, reddotRegItem, fPlaceOperation, placeOffsetV2D)
  loginfo("[ 红点迁移(已废弃) ] ----- 注册 旧红点 CommonBarReddotLogic.RegReddotOld", targetWidget, groupName, reddotRegItem, fPlaceOperation, placeOffsetV2D)
  return curProxy
end

-- Original source @CommonBarReddotLogic.lua, lines 129-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:NormalizeTopTabGroupRegInfo]
CommonBarReddotLogic.NormalizeTopTabGroupRegInfo = function(topTabGroupRegInfo, tabLevel)
  topTabGroupRegInfo.initIdx = setdefault(topTabGroupRegInfo.initIdx, 1)
  topTabGroupRegInfo.defalutIdx = setdefault(topTabGroupRegInfo.defalutIdx, 1)
  topTabGroupRegInfo.bTriggerCallback = setdefault(topTabGroupRegInfo.bTriggerCallback, true)
  topTabGroupRegInfo.bPostCallbackWhenPop = setdefault(topTabGroupRegInfo.bPostCallbackWhenPop, true)
  topTabGroupRegInfo.bReInitChildWidgets = setdefault(topTabGroupRegInfo.bReInitChildWidgets, true)
  topTabGroupRegInfo.bNewReddotTrie = setdefault(topTabGroupRegInfo.bNewReddotTrie, false)
  topTabGroupRegInfo.reddotRegItemList = setdefault(topTabGroupRegInfo.reddotRegItemList, {})
  topTabGroupRegInfo.reddotTrieRegItemList = setdefault(topTabGroupRegInfo.reddotTrieRegItemList, {})
  topTabGroupRegInfo.themeIDList = setdefault(topTabGroupRegInfo.themeIDList, {})
  topTabGroupRegInfo.stackDefaultThemeID = setdefault(topTabGroupRegInfo.stackDefaultThemeID, NONE_THEME_ID)
  topTabGroupRegInfo.tabIdxListGen = {}
  topTabGroupRegInfo.__has_normalized__ = true
  if topTabGroupRegInfo.tabTxtList and next(topTabGroupRegInfo.tabTxtList) or topTabGroupRegInfo.imgPathList and next(topTabGroupRegInfo.imgPathList) then
    local txtLength = topTabGroupRegInfo.tabTxtList and #topTabGroupRegInfo.tabTxtList or 0
    local imgLength = topTabGroupRegInfo.imgPathList and #topTabGroupRegInfo.imgPathList or 0
    if txtLength ~= imgLength and imgLength ~= 0 then
      logerror("当前二级界面注册页签时，文本数量和图标数量不匹配，请修复", debug.traceback())
    end
    local maxLength = txtLength > imgLength and txtLength or imgLength
    if 0 < maxLength then
      for i = 1, maxLength do
        table.insert(topTabGroupRegInfo.tabIdxListGen, i)
      end
    end
  end
  if tabLevel then
    if 1 < tabLevel then
      local parentTopTabGroupRegInfo = Module.CommonBar.Field:GetTabGroupRegInfoCache(tabLevel - 1)
      if parentTopTabGroupRegInfo and parentTopTabGroupRegInfo.themeIDList then
        local parentIndex = Module.CommonBar:GetCurrentTopTabIndex(tabLevel - 1)
        local themeID = parentTopTabGroupRegInfo.themeIDList[parentIndex + 1]
        if themeID and (next(topTabGroupRegInfo.themeIDList) == nil or next(topTabGroupRegInfo.themeIDList) <= 0) then
          for k, tabIdx in ipairs(topTabGroupRegInfo.tabIdxListGen) do
            table.insert(topTabGroupRegInfo.themeIDList, themeID)
            logerror("当前级界面注册页签时, 默认未填的主题id被父级覆盖, 需要请传入", themeID)
          end
        end
      end
    end
    if next(topTabGroupRegInfo.themeIDList) == nil or next(topTabGroupRegInfo.themeIDList) <= 0 then
      for k, tabIdx in ipairs(topTabGroupRegInfo.tabIdxListGen) do
        table.insert(topTabGroupRegInfo.themeIDList, NONE_THEME_ID)
        logerror("当前级界面注册页签时, 父级不存在, 默认无主题, 需要请传入", NONE_THEME_ID)
      end
    end
  end
  return topTabGroupRegInfo
end

-- Original source @CommonBarReddotLogic.lua, lines 187-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:OverrideTopTabGroupInfoIdx]
CommonBarReddotLogic.OverrideTopTabGroupInfoIdx = function(topTabGroupRegInfo, tabLevel, initIdx)
  if not topTabGroupRegInfo.__has_normalized__ then
    CommonBarReddotLogic.NormalizeTopTabGroupRegInfo(topTabGroupRegInfo, tabLevel)
  end
  if topTabGroupRegInfo and initIdx and type(initIdx) == "number" and topTabGroupRegInfo.tabIdxListGen and next(topTabGroupRegInfo.tabIdxListGen) and initIdx <= #topTabGroupRegInfo.tabIdxListGen then
    topTabGroupRegInfo.initIdx = initIdx
    topTabGroupRegInfo.defalutIdx = initIdx
    logwarning("CommonBarReddotLogic.OverrideTopTabGroupInfoIdx initIdx & defalutIdx update!!!", topTabGroupRegInfo, initIdx, " tabLevel:", tabLevel)
    return
  end
  logerror("CommonBarReddotLogic.OverrideTopTabGroupInfoIdx initIdx & defalutIdx update failed", topTabGroupRegInfo, initIdx, " tabLevel:", tabLevel)
end

return CommonBarReddotLogic
