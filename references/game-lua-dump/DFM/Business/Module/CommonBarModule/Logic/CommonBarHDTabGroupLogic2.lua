-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2
-- Debug sources: @CommonBarHDTabGroupLogic2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarHDTabGroupLogic2 = {}

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:OnceOpenFirstTab]
CommonBarHDTabGroupLogic2.OnceOpenFirstTab = function()
  return _onceOpenFirstTab
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 16-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:ChangeStackUITab]
CommonBarHDTabGroupLogic2.ChangeStackUITab = function(UINavIDOrList, pushFunc)
  _isChangingPrimaryTab = _isChangingPrimaryTab + 1
  local curUIInst = Facade.UIManager:GetCurrentStackUI()
  curUIInst = getfromweak(curUIInst)
  if curUIInst and CommonBarHDTabGroupLogic.IsPrimaryTabUI(curUIInst) then
    Facade.UIManager:PopStackUIByNum(1, true, true)
  end
  _isChangingPrimaryTab = _isChangingPrimaryTab - 1
  pushFunc()
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 28-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:ChangeStackUITabByNavID]
CommonBarHDTabGroupLogic2.ChangeStackUITabByNavID = function(uiNavID)
  _isChangingPrimaryTab = _isChangingPrimaryTab + 1
  local curUIInst = Facade.UIManager:GetCurrentStackUI()
  curUIInst = getfromweak(curUIInst)
  if curUIInst and CommonBarHDTabGroupLogic.IsPrimaryTabUI(curUIInst) then
    Facade.UIManager:PopStackUIByNum(1, true, true)
  end
  _isChangingPrimaryTab = _isChangingPrimaryTab - 1
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  for _, tmpInfo in ipairs(primaryTabInfo) do
    local content = tmpInfo.contents[uiNavID]
    if content and content.openFunc then
      content.openFunc()
      return
    end
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:IsChangingPrimaryTab]
CommonBarHDTabGroupLogic2.IsChangingPrimaryTab = function()
  return 0 < _isChangingPrimaryTab
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 51-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:GetPrimaryOpenFuncByIndex]
CommonBarHDTabGroupLogic2.GetPrimaryOpenFuncByIndex = function(index)
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  local tabData = primaryTabInfo[index]
  if tabData.indexFunc then
    return tabData.indexFunc()
  else
    return 1
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 61-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:GetPrimaryTabNames]
CommonBarHDTabGroupLogic2.GetPrimaryTabNames = function()
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  local names = {}
  if primaryTabInfo then
    for _, tabData in ipairs(primaryTabInfo) do
      table.insert(names, tabData.name)
    end
  end
  return names
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 72-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:GetPrimaryReddotIsNewTrieList]
CommonBarHDTabGroupLogic2.GetPrimaryReddotIsNewTrieList = function()
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  local reddotIsNewTrieList = {}
  for _, tabData in ipairs(primaryTabInfo) do
    tabData.bNewReddotTrie = setdefault(tabData.bNewReddotTrie, true)
    table.insert(reddotIsNewTrieList, tabData.bNewReddotTrie)
  end
  return reddotIsNewTrieList
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 82-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:GetPrimaryTabReddotInfo]
CommonBarHDTabGroupLogic2.GetPrimaryTabReddotInfo = function()
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  local reddotTabRegItemList = {}
  for _, tabData in ipairs(primaryTabInfo) do
    if tabData.reddotTabRegItem and next(tabData.reddotTabRegItem) then
      logerror("[ 红点迁移 ] 仍在使用旧红点模块的 Tab 请迁移配置", tabData.name)
    else
      tabData.reddotTabRegItem = {}
    end
    table.insert(reddotTabRegItemList, tabData.reddotTabRegItem)
  end
  return reddotTabRegItemList
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 96-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:GetPrimaryTabReddotTrieInfo]
CommonBarHDTabGroupLogic2.GetPrimaryTabReddotTrieInfo = function()
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  local reddotTrieTabRegItemList = {}
  for _, tabData in ipairs(primaryTabInfo) do
    table.insert(reddotTrieTabRegItemList, tabData.reddotTrieTabRegItem)
  end
  return reddotTrieTabRegItemList
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 105-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:GetPrimaryLockDataList]
CommonBarHDTabGroupLogic2.GetPrimaryLockDataList = function()
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  local lockDataList = {}
  for i, tabData in ipairs(primaryTabInfo) do
    lockDataList[i] = tabData.lockData
  end
  return lockDataList
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 114-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:IsPrimaryTabUI]
CommonBarHDTabGroupLogic2.IsPrimaryTabUI = function(uiIns)
  local index = Module.CommonBar.Field:GetUIIndexInPrimaryTabGroupHD(uiIns)
  return index ~= nil
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:IsPrimaryTabUIID]
CommonBarHDTabGroupLogic2.IsPrimaryTabUIID = function(navID)
  return Module.CommonBar.Field:IsPrimaryTabUIID(navID)
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 123-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:HasPrimarySubTab]
CommonBarHDTabGroupLogic2.HasPrimarySubTab = function(uiIns)
  local index = Module.CommonBar.Field:GetUIIndexInPrimaryTabGroupHD(uiIns)
  if index ~= nil then
    local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
    local tabInfo = primaryTabInfo[index]
    return tabInfo.sub ~= nil
  end
  return false
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 133-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:_OpenPrimaryTabByIndex]
CommonBarHDTabGroupLogic2.OpenPrimaryTabByIndex = function(index)
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  if primaryTabInfo then
    local tabInfo = primaryTabInfo[index]
    local contentData
    if tabInfo.idFunc then
      local contentID = tabInfo.idFunc()
      contentData = tabInfo.contents[contentID]
    elseif tabInfo.sub then
      local contentID = tabInfo.sub[1].id
      contentData = tabInfo.contents[contentID]
    else
      local contentID = next(tabInfo.contents)
      contentData = tabInfo.contents[contentID]
    end
    local topBar = Module.CommonBar.Field:GetTopBar()
    if topBar and not hasdestroy(topBar) then
      topBar:SetTopTabGroup({}, 2)
    end
    contentData.openFunc()
    if tabInfo.logBtnClick then
      tabInfo.logBtnClick()
    end
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 160-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:_OpenPrimarySubTabByIndex]
CommonBarHDTabGroupLogic2.OpenPrimarySubTabByIndex = function(primaryIndex, subIndex)
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  local tabInfo = primaryTabInfo[primaryIndex]
  local contentData
  local contentID = tabInfo.sub[subIndex].id
  contentData = tabInfo.contents[contentID]
  contentData.openFunc()
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 171-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:OnPrimaryTabChanged]
CommonBarHDTabGroupLogic2.OnPrimaryTabChanged = function(curIndex, lastIndex)
  Timer.DelayCall(0, function()
    if 0 < lastIndex then
      if curIndex == lastIndex then
        return
      end
      _isChangingPrimaryTab = _isChangingPrimaryTab + 1
      local curUIInst = Facade.UIManager:GetCurrentStackUI()
      curUIInst = getfromweak(curUIInst)
      if curUIInst and CommonBarHDTabGroupLogic.IsPrimaryTabUI(curUIInst) then
        if 1 < Facade.UIManager:GetStackUICount() then
          Facade.UIManager:PopAllUI(false, true, MapPopAllUIReason2Str.ChangePrimaryTab)
        end
        Facade.UIManager:PopStackUIByNum(1, true, true)
      end
      _isChangingPrimaryTab = _isChangingPrimaryTab - 1
      CommonBarHDTabGroupLogic._OpenPrimaryTabByIndex(curIndex)
    end
  end)
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 195-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:OnPrimarySubTabChanged]
CommonBarHDTabGroupLogic2.OnPrimarySubTabChanged = function(primaryIndex, curIndex, lastIndex)
  if 0 < lastIndex then
    if curIndex == lastIndex then
      return
    end
    _isChangingPrimaryTab = _isChangingPrimaryTab + 1
    local curUIInst = Facade.UIManager:GetCurrentStackUI()
    curUIInst = getfromweak(curUIInst)
    if curUIInst and CommonBarHDTabGroupLogic.IsPrimaryTabUI(curUIInst) then
      Facade.UIManager:PopStackUIByNum(1, true, true)
    end
    _isChangingPrimaryTab = _isChangingPrimaryTab - 1
    CommonBarHDTabGroupLogic._OpenPrimarySubTabByIndex(primaryIndex, curIndex)
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 213-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:ShowPrimaryTabGroup]
CommonBarHDTabGroupLogic2.ShowPrimaryTabGroup = function(index, bTabOnly)
  local topBar = Module.CommonBar.Field:GetTopBar()
  local topTabGroupInfo = {}
  topTabGroupInfo.defalutIdx = index
  topTabGroupInfo.bTriggerCallback = true
  topTabGroupInfo.bReInitChildWidgets = true
  topTabGroupInfo.tabTxtList = CommonBarHDTabGroupLogic.GetPrimaryTabNames()
  topTabGroupInfo.fCallbackIns = CommonBarHDTabGroupLogic.OnPrimaryTabChanged
  local reddotIsNewTrieList = CommonBarHDTabGroupLogic.GetPrimaryReddotIsNewTrieList()
  local bNewReddotTrieFinal = true
  for k, bNewReddotTrie in ipairs(reddotIsNewTrieList) do
    if not bNewReddotTrie then
      bNewReddotTrieFinal = false
      break
    end
  end
  topTabGroupInfo.bNewReddotTrie = bNewReddotTrieFinal
  if bNewReddotTrieFinal then
    topTabGroupInfo.reddotTrieRegItemList = CommonBarHDTabGroupLogic.GetPrimaryTabReddotTrieInfo()
  else
    topTabGroupInfo.reddotRegItemList = CommonBarHDTabGroupLogic.GetPrimaryTabReddotInfo()
  end
  topTabGroupInfo.lockDataList = CommonBarHDTabGroupLogic.GetPrimaryLockDataList()
  if not bTabOnly and not CommonBarHDTabGroupLogic.IsShowingPrimaryTabGroup() then
    CommonBarHDTabGroupLogic._OpenPrimaryTabByIndex(index)
  end
  local bInvoke = true
  if bTabOnly then
    bInvoke = false
  end
  if topBar and not hasdestroy(topBar) then
    topBar:SetTopTabGroup({}, 2)
    topBar:SetTopTabGroup(topTabGroupInfo, 1, nil, bInvoke)
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 258-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:BackToFirstPrimaryTab]
CommonBarHDTabGroupLogic2.BackToFirstPrimaryTab = function()
  _isChangingPrimaryTab = _isChangingPrimaryTab + 1
  _isChangingPrimaryTab = _isChangingPrimaryTab - 1
  local topBar = Module.CommonBar.Field:GetTopBar()
  if topBar and not hasdestroy(topBar) then
    topBar:CheckTopTabGroup(1, true, 1)
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 268-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:CheckPrimaryTabIndex]
CommonBarHDTabGroupLogic2.CheckPrimaryTabIndex = function(index)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if topBar and not hasdestroy(topBar) and topBar:GetCurrentTopTabIndex(1) ~= index then
    topBar:SetTopTabGroup({}, 2)
    topBar:CheckTopTabGroup(index, false, 1)
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 279-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:GetSubTabs]
CommonBarHDTabGroupLogic2.GetSubTabs = function(index)
  local primaryTabInfo = Module.CommonBar.Field:GetPrimaryTabInfoHD()
  local tabInfo = primaryTabInfo[index]
  if tabInfo.sub then
    local subTabGroupInfo = {}
    local subIDList = {}
    local subTabs = tabInfo.sub
    local defaultIndex = 1
    local tabTxtList = {}
    local reddotRegItemList = {}
    local reddotTrieRegItemList = {}
    local lockDataList = {}
    local imgPathList = {}
    for _, subTab in ipairs(subTabs) do
      table.insert(tabTxtList, subTab.name)
      table.insert(subIDList, subTab.id)
      table.insert(reddotRegItemList, subTab.reddotTabRegItem or {})
      table.insert(reddotTrieRegItemList, subTab.reddotTrieTabRegItem or {})
      table.insert(lockDataList, subTab.lockData or {})
      if subTab.iconID then
        table.insert(imgPathList, ResImageUtil.GetImgPathByID(subTab.iconID) or nil)
      end
    end
    subTabGroupInfo.defaultIndex = defaultIndex
    subTabGroupInfo.bTriggerCallback = true
    subTabGroupInfo.bReInitChildWidgets = true
    subTabGroupInfo.tabTxtList = tabTxtList
    
    function subTabGroupInfo.fCallbackIns(curIndex, lastIndex)
      CommonBarHDTabGroupLogic.OnPrimarySubTabChanged(index, curIndex, lastIndex)
    end
    
    subTabGroupInfo.bNewReddotTrie = setdefault(subTabGroupInfo.bNewReddotTrie, true)
    subTabGroupInfo.reddotRegItemList = reddotRegItemList
    subTabGroupInfo.reddotTrieRegItemList = reddotTrieRegItemList
    subTabGroupInfo.lockDataList = lockDataList
    subTabGroupInfo.imgPathList = imgPathList
    return subTabGroupInfo, subIDList
  else
    return nil
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 322-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:CheckPrimarySubTabIndex]
CommonBarHDTabGroupLogic2.CheckPrimarySubTabIndex = function(uiIns, primaryIndex)
  if not CommonBarHDTabGroupLogic.IsChangingPrimaryTab() then
    local topBar = Module.CommonBar.Field:GetTopBar()
    local tabInfo, subIDList = CommonBarHDTabGroupLogic.GetSubTabs(primaryIndex)
    if tabInfo and topBar and not hasdestroy(topBar) then
      local subIndex = 1
      local navID = uiIns.UINavID
      for index, subID in ipairs(subIDList) do
        if subID == navID then
          subIndex = index
          break
        end
      end
      if topBar:IsTabGroupVisibile(2) then
        topBar:CheckTopTabGroup(subIndex, false, 2)
      else
        topBar:SetTopTabGroup(tabInfo, 2, subIndex, false)
      end
    end
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 347-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:HidePrimaryTabGroup]
CommonBarHDTabGroupLogic2.HidePrimaryTabGroup = function()
  local topBar = Module.CommonBar.Field:GetTopBar()
  if topBar and not hasdestroy(topBar) then
    topBar:SetTopTabGroup({}, 1)
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 354-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:HookPrimaryTabChange]
CommonBarHDTabGroupLogic2.HookPrimaryTabChange = function(uiIns)
  if uiIns and CommonBarHDTabGroupLogic.IsPrimaryTabUI(uiIns) then
    local index = Module.CommonBar.Field:GetUIIndexInPrimaryTabGroupHD(uiIns)
    if index == 1 then
      _onceOpenFirstTab = true
    end
    if not CommonBarHDTabGroupLogic.IsShowingPrimaryTabGroup() then
      CommonBarHDTabGroupLogic.ShowPrimaryTabGroup(index, true)
    elseif not CommonBarHDTabGroupLogic.IsChangingPrimaryTab() then
      CommonBarHDTabGroupLogic.CheckPrimaryTabIndex(index)
    end
    CommonBarHDTabGroupLogic.CheckPrimarySubTabIndex(uiIns, index)
  elseif Facade.UIManager:GetStackUICount() == 0 and _isChangingPrimaryTab == 0 then
    _onceOpenFirstTab = false
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 381-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:IsShowingPrimaryTabGroup]
CommonBarHDTabGroupLogic2.IsShowingPrimaryTabGroup = function()
  local topBar = Module.CommonBar.Field:GetTopBar()
  if topBar and not hasdestroy(topBar) then
    if topBar:IsInHideState() or topBar:IsInHideBeginState() then
      return false
    end
    return topBar:IsTabGroupVisibile(1)
  else
    return false
  end
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:IsShowingPrimaryStackUI]
CommonBarHDTabGroupLogic2.IsShowingPrimaryStackUI = function()
  local curUIInst = Facade.UIManager:GetCurrentStackUI()
  curUIInst = getfromweak(curUIInst)
  return curUIInst and CommonBarHDTabGroupLogic.IsPrimaryTabUI(curUIInst)
end

-- Original source @CommonBarHDTabGroupLogic2.lua, lines 399-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarHDTabGroupLogic2][string:Reset]
CommonBarHDTabGroupLogic2.Reset = function()
  _isChangingPrimaryTab = 0
  _onceOpenFirstTab = false
end

return CommonBarHDTabGroupLogic2
