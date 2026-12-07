-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.UI.CollectionMainPanel
-- Debug sources: @CollectionMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionMainPanel = {}

-- Original source @CollectionMainPanel.lua, lines 19-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:Ctor]
CollectionMainPanel.Ctor = function(self)
  self._wtSubViewRoot = self:Wnd("CanvasPanel_SubView", UIWidgetBase)
  self._wtImgPanel = self:Wnd("wtImgPanel", UIImage)
  self._wtPropImg_1 = self:Wnd("wtPropImg_1", DFCDNImage)
  self._wtPropImg_2 = self:Wnd("wtPropImg_2", DFCDNImage)
  self._wtPropImgBox = self:Wnd("wtPropImgBox", UIWidgetBase)
  self._wtPropImg_3 = self:Wnd("wtPropImg_3", DFCDNImage)
  self._mainTabIndex = -1
  self._subTabIndex = -1
  self._targetTabIndex = -1
  self._selectedSubUI = nil
  self._bFirstEnter = true
  self._bCanHandleMouseButtonEvent = true
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.HideInfo)
  Module.CommonBar:RegStackUITopBarCurrencyTypeList(self, {})
  Module.CommonBar:RegStackUITopBarTitle(self, CollectionConfig.Loc.Title)
  self._tabConditionStatus = {}
  for tabID, tabConfig in pairs(CollectionConfig.CollectionTabId2Info) do
    if tabConfig.conditionFunc then
      self._tabConditionStatus[tabID] = tabConfig.conditionFunc()
    end
  end
  self:_CreateSubPages()
  self._cvar_backup_RTICreateWeaponMaxNumOneFrame = 8
  self._cvar_backup_RTITotalCreateWeaponMaxNum = 4
  self._cvar_backup_MinTimeBetweenGC = 5
end

-- Original source @CollectionMainPanel.lua, lines 52-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnInitExtraData]
CollectionMainPanel.OnInitExtraData = function(self, mainTabId)
  local tabInfo = Module.Collection.Field:GetTabInfo()
  self._mainTabIndex = -1
  self._subTabIndex = -1
  self._targetTabIndex = -1
  if mainTabId then
    for mainTabIndex, mainTabInfo in ipairs(tabInfo) do
      if mainTabInfo.mainTabId == mainTabId then
        self._targetTabIndex = mainTabIndex
        break
      end
    end
  end
end

-- Original source @CollectionMainPanel.lua, lines 70-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnOpen]
CollectionMainPanel.OnOpen = function(self)
  Module.CommonBar:BindBackHandler(self._CloseMainPanel, self)
  self:AddListeners()
  LogAnalysisTool.ResetCollectionLog()
  self._initializedPages = {}
end

-- Original source @CollectionMainPanel.lua, lines 82-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnClose]
CollectionMainPanel.OnClose = function(self)
  self._selectedSubUI = nil
  Facade.UIManager:ClearSubUIByParent(self, self._wtSubViewRoot)
  Facade.UIManager:UnRegSwitchSubUI(self)
end

-- Original source @CollectionMainPanel.lua, lines 88-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnShow]
CollectionMainPanel.OnShow = function(self)
  if IsConsole() then
    InGameController:Get():StartCustomGCPurge()
  end
  self:_ProcessMemoryFeatureOnShow()
  if self._targetTabIndex > 0 then
    Module.CommonBar:CheckTopTabGroup(self._targetTabIndex, true, 2)
    self._targetTabIndex = -1
  end
  if not self._inputTypeChangedHandle then
    self._inputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  if not self._buttonUpHandle then
    local gameInst = GetGameInstance()
    self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  end
  if self._selectedSubUI ~= nil then
    self._selectedSubUI:UpdateBackground()
    self._selectedSubUI:ToggleControlAndListeners(true)
    local bNeedEnterSubStage = false
    local targetSubStage
    local tabInfo = Module.Collection.Field:GetTabInfo()
    local maintabId = tabInfo[self._tabIndexToRealTabIndex[self._mainTabIndex]].mainTabId
    local tabConfig = CollectionConfig.CollectionTabId2Info[maintabId]
    if tabConfig then
      if tabConfig.bUseDynamicSubStage and self._selectedSubUI ~= nil and self._selectedSubUI.GetTargetSubStage then
        targetSubStage = self._selectedSubUI:GetTargetSubStage()
      elseif tabConfig.tertiarySubStages and tabConfig.tertiarySubStages[self._subTabIndex] then
        targetSubStage = tabConfig.tertiarySubStages[self._subTabIndex]
      else
        targetSubStage = tabConfig.subStage
      end
      bNeedEnterSubStage = Facade.GameFlowManager:GetCurrentSubStage() ~= targetSubStage
    end
    if bNeedEnterSubStage and targetSubStage then
      local fAllLevelFinishCallback = CreateCallBack(function()
        local currentStackUI = Facade.UIManager:GetCurrentStackUI()
        if currentStackUI.UINavID == UIName2ID.CollectionMainPanel then
          Facade.GameFlowManager:EnterSubStage(targetSubStage)
        end
      end, self)
      Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(targetSubStage, true, nil, fAllLevelFinishCallback, false, 30)
    else
      self._selectedSubUI:OnRefreshModel()
    end
  else
    self:SetBackgroundImg(nil, false)
  end
  local CacheCollectionPropReachMaxNum = Facade.ConfigManager:GetUserArray(string.format("%s_CacheCollectionPropReachMaxNum", Facade.ConfigManager:GetString("LastServerKey", "") or "UnkownServerKey"), {})
  if CacheCollectionPropReachMaxNum ~= nil and 0 < #CacheCollectionPropReachMaxNum then
    self:_OnCollectionPropReachMaxNum(CacheCollectionPropReachMaxNum[1])
  end
end

-- Original source @CollectionMainPanel.lua, lines 142-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnHide]
CollectionMainPanel.OnHide = function(self)
  if IsConsole() then
    InGameController:Get():StopCustomGCPurge()
  end
  if self._inputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
    self._inputTypeChangedHandle = nil
  end
  if self._buttonUpHandle then
    local gameInst = GetGameInstance()
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  if self._selectedSubUI ~= nil then
    self._selectedSubUI:ToggleControlAndListeners(false)
  end
  self:_ProcessMemoryFeatureOnHide()
end

-- Original source @CollectionMainPanel.lua, lines 165-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnAnimFinished]
CollectionMainPanel.OnAnimFinished = function(self, anim)
end

-- Original source @CollectionMainPanel.lua, lines 168-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnActivate]
CollectionMainPanel.OnActivate = function(self)
  self._bFirstEnter = true
  self._bCanHandleMouseButtonEvent = true
  self:AddListeners()
  LogAnalysisTool.ResetCollectionLog(Server.AccountServer:GetPlayerId())
  local bNeedRecreateSubTab = false
  local condition
  for tabID, tabConfig in pairs(CollectionConfig.CollectionTabId2Info) do
    if tabConfig.conditionFunc then
      condition = tabConfig.conditionFunc()
      if self._tabConditionStatus[tabID] ~= condition then
        bNeedRecreateSubTab = true
      end
      self._tabConditionStatus[tabID] = condition
    end
  end
  if bNeedRecreateSubTab then
    self:_CreateSubPages()
  end
end

-- Original source @CollectionMainPanel.lua, lines 190-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnDeactivate]
CollectionMainPanel.OnDeactivate = function(self)
  Module.CDNIcon:ClearTexWithTag(Module.CDNIcon.Config.ECdnTagEnum.Collection)
  if self._selectedSubUI ~= nil then
    self._selectedSubUI:ToggleControlAndListeners(false, true)
  end
  self:RemoveAllLuaEvent()
  Module.ItemDetail:CloseAllPopUI()
  CollectionLogic.ClearAllMysticalSkinFilterData()
  CollectionLogic.ClearAllMysticalPendantFilterData()
  CollectionLogic.ClearAllGunSkinFilterData()
  CollectionLogic.ClearAllHangingFilterData()
  self._mainTabIndex = -1
  self._subTabIndex = -1
  self._targetTabIndex = -1
  self._bFirstEnter = true
  self._bCanHandleMouseButtonEvent = false
  self._selectedSubUI = nil
  LogAnalysisTool.DoSendCollectionLog(Server.AccountServer:GetPlayerId())
end

-- Original source @CollectionMainPanel.lua, lines 210-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_CreateSubPages]
CollectionMainPanel.CreateSubPages = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSubViewRoot)
  Facade.UIManager:UnRegSwitchSubUI(self)
  local tabInfo = Module.Collection.Field:GetTabInfo()
  local tabTxt = {}
  local imagePath = {}
  local uiNavIDList = {}
  local targetTabIndex = 1
  local reddotTrieList = {}
  local tertiaryTabGroup = {}
  self._tabIndexToSubUIIndex = {}
  self._tabIndexToRealTabIndex = {}
  for mainTabIndex, mainTabInfo in ipairs(tabInfo) do
    local tabConfig = CollectionConfig.CollectionTabId2Info[mainTabInfo.mainTabId]
    if tabConfig ~= nil and (not tabConfig.conditionFunc or tabConfig.conditionFunc() == true) then
      table.insert(tabTxt, mainTabInfo.mainTabName)
      table.insert(imagePath, tabConfig.iconPath)
      table.insert(self._tabIndexToSubUIIndex, {})
      table.insert(self._tabIndexToRealTabIndex, mainTabIndex)
      if tabConfig.tertiaryUiNavIDs and #tabConfig.tertiaryUiNavIDs > 0 then
        for index, uiNavID in ipairs(tabConfig.tertiaryUiNavIDs) do
          table.insert(uiNavIDList, uiNavID)
          self._tabIndexToSubUIIndex[#self._tabIndexToSubUIIndex][index] = #uiNavIDList
        end
      else
        table.insert(uiNavIDList, tabConfig.uiNavID)
        self._tabIndexToSubUIIndex[#self._tabIndexToSubUIIndex][1] = #uiNavIDList
      end
      local key = string.format("CollectionUnlock_Props_MainTab%s", mainTabInfo.mainTabId)
      table.insert(reddotTrieList, {
        uiNavId = UIName2ID.TopBar,
        reddotDataConfigWithStyleList = {
          {
            obType = EReddotTrieObserverType.Collection,
            key = key
          }
        }
      })
      if (IsHD() or tabConfig.bAlwaysUseTertiaryTab) and 0 < #mainTabInfo.subTabList then
        local tertiaryTabTxt = {}
        local tertiaryIconPath = {}
        local tertiaryIconSizeListHD = {}
        local tertiaryReddotTrieList = {}
        for subTabIndex, subTabInfo in ipairs(mainTabInfo.subTabList) do
          table.insert(tertiaryTabTxt, subTabInfo.subTabName)
          if IsHD() then
            if tabConfig.tertiaryIconPaths and tabConfig.tertiaryIconPaths[subTabIndex] then
              table.insert(tertiaryIconPath, tabConfig.tertiaryIconPaths[subTabIndex])
            end
            if tabConfig.tertiaryIconSizeListHD and tabConfig.tertiaryIconSizeListHD[subTabIndex] then
              table.insert(tertiaryIconSizeListHD, tabConfig.tertiaryIconSizeListHD[subTabIndex])
            end
          end
          local tertiaryKey = string.format("CollectionUnlock_Props_MainTab%s_SubTab%s", mainTabInfo.mainTabId, mainTabInfo.mainTabId * 100 + subTabInfo.subTabId)
          table.insert(tertiaryReddotTrieList, {
            uiNavId = UIName2ID.TopBar,
            reddotDataConfigWithStyleList = {
              {
                obType = EReddotTrieObserverType.Collection,
                key = tertiaryKey
              }
            }
          })
        end
        table.insert(tertiaryTabGroup, {
          tabTxtList = tertiaryTabTxt,
          imgPathList = tertiaryIconPath,
          imgSizeList = tertiaryIconSizeListHD,
          fCallbackIns = SafeCallBack(self._OnTertiaryTabIndexChanged, self),
          defalutIdx = 1,
          bTriggerCallback = true,
          bReInitChildWidgets = true,
          bNewReddotTrie = true,
          reddotTrieRegItemList = tertiaryReddotTrieList
        })
        if not IsHD() and mainTabInfo.mainTabId == 8 then
          tertiaryTabGroup[#tertiaryTabGroup].tabSingleItemSize = FVector2D(230, 88)
        end
      else
        table.insert(tertiaryTabGroup, {})
      end
    end
  end
  Facade.UIManager:RegSwitchSubUI(self, uiNavIDList)
  Module.CommonBar:RegStackUITopBarTabGroupRegInfo(self, {
    tabTxtList = tabTxt,
    imgPathList = IsHD() and {} or imagePath,
    fCallbackIns = SafeCallBack(self._OnTabIndexChanged, self),
    defalutIdx = targetTabIndex,
    bTriggerCallback = true,
    bReInitChildWidgets = true,
    bNewReddotTrie = true,
    reddotTrieRegItemList = reddotTrieList,
    tertiaryTabs = tertiaryTabGroup
  })
end

-- Original source @CollectionMainPanel.lua, lines 298-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:AddListeners]
CollectionMainPanel.AddListeners = function(self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtFetchCollectionData, self._OnFetchCollectionData, self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtUpdateCollectionData, self._OnUpdateCollectionData, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPopUIChanged, self._OnPopUIChanged, self)
end

-- Original source @CollectionMainPanel.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:OnCloseBtnClick]
CollectionMainPanel.OnCloseBtnClick = function(self)
  CollectionLogic.CloseMainPanelProcess()
end

-- Original source @CollectionMainPanel.lua, lines 308-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_OnTabIndexChanged]
CollectionMainPanel.OnTabIndexChanged = function(self, TabIndex, LastTabIndex)
  if self._targetTabIndex == TabIndex then
    self._targetTabIndex = -1
  end
  if self._mainTabIndex ~= TabIndex or self._bFirstEnter then
    self._mainTabIndex = TabIndex
    self._subTabIndex = -1
    local tabInfo = Module.Collection.Field:GetTabInfo()
    local maintabId = tabInfo[self._tabIndexToRealTabIndex[self._mainTabIndex]].mainTabId
    local tabInfoList = Module.Collection.Field:GetTabInfo()
    local mainTabInfo
    for infoIndex, tabInfo in ipairs(tabInfoList) do
      if tabInfo.mainTabId == maintabId then
        mainTabInfo = tabInfo
        break
      end
    end
    local tabConfig = CollectionConfig.CollectionTabId2Info[maintabId]
    if (IsHD() or tabConfig and tabConfig.bAlwaysUseTertiaryTab) and mainTabInfo and #mainTabInfo.subTabList > 0 then
    else
      self:_SwitchTab(TabIndex, 1, false)
    end
  end
  CollectionConfig.Events.evtOnCollectionMainPanelTabIndexChanged:Invoke(TabIndex, LastTabIndex)
end

-- Original source @CollectionMainPanel.lua, lines 335-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_OnTertiaryTabIndexChanged]
CollectionMainPanel.OnTertiaryTabIndexChanged = function(self, TabIndex, LastTabIndex)
  if self._subTabIndex ~= TabIndex then
    local tabInfo = Module.Collection.Field:GetTabInfo()
    local maintabId = tabInfo[self._tabIndexToRealTabIndex[self._mainTabIndex]].mainTabId
    local tabConfig = CollectionConfig.CollectionTabId2Info[maintabId]
    self:_SwitchTab(self._mainTabIndex, TabIndex, true)
    if not tabConfig.tertiaryUiNavIDs and self._selectedSubUI and self._selectedSubUI.OnTertiaryTabIndexChanged then
      self._selectedSubUI:OnTertiaryTabIndexChanged(TabIndex, LastTabIndex)
    end
    CollectionConfig.Events.evtOnCollectionMainPanelTertiaryTabIndexChanged:Invoke(self._mainTabIndex, TabIndex, LastTabIndex)
  end
end

-- Original source @CollectionMainPanel.lua, lines 349-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_CloseMainPanel]
CollectionMainPanel.CloseMainPanel = function(self)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local bNewHall = Module.BattlefieldEntry:GetEnableNewHallModule()
  if bNewHall and curGameFlow == EGameFlowStageType.Lobby then
    if DFHD_LUA == 1 then
      Module.CommonBar:ForceInvokeBack()
    else
      Facade.UIManager:CloseUI(self)
    end
  elseif DFHD_LUA == 1 then
    Module.CommonBar:ForceInvokeBack()
  else
    Facade.UIManager:CloseUI(self)
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallCollections, "StopCurrentSequence")
end

-- Original source @CollectionMainPanel.lua, lines 371-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_OnFetchCollectionData]
CollectionMainPanel.OnFetchCollectionData = function(self)
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  if currentStackUI.UINavID == UIName2ID.CollectionMainPanel then
    Module.Collection.Field:SetSkinList()
    Module.Collection.Field:ClearMysticalSkinInstanceList()
    Module.Collection.Field:SetSelectedPos(-1)
    Module.Collection.Field:SetSelectedPropId()
    if self._selectedSubUI ~= nil then
      self._selectedSubUI:RefreshView(self._mainTabIndex, true)
    end
  end
end

-- Original source @CollectionMainPanel.lua, lines 385-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_OnUpdateCollectionData]
CollectionMainPanel.OnUpdateCollectionData = function(self, itemsChanged, addedOrRemovedItems)
  local alreadyProcessSkinInstance = {}
  for index, item in ipairs(itemsChanged) do
    if not alreadyProcessSkinInstance[item.id] and item.itemMainType == EItemType.WeaponSkin and item.itemSubType ~= ItemConfig.EWeaponItemType.Melee then
      Module.Collection.Field:SetSkinList()
      if ItemHelperTool.IsMysticalSkin(item.id) then
        Module.Collection.Field:SetMysticalSkinInstanceList(item.id, nil)
        alreadyProcessSkinInstance[item.id] = true
      end
    end
  end
  if self._selectedSubUI ~= nil then
    local tabInfo = Module.Collection.Field:GetTabInfo()
    local mainTabInfo = tabInfo[self._tabIndexToRealTabIndex[self._mainTabIndex]]
    if isvalid(mainTabInfo) then
      for index, item in ipairs(itemsChanged) do
        if table.contains(mainTabInfo.MainTabToMainTypes, item.itemMainType) and table.contains(mainTabInfo.MainTabToSubTypes, item.itemSubType) or #mainTabInfo.MainTabToMainTypes == 0 then
          local bAddOrRemove = false
          for index, addedOrRemovedItem in ipairs(addedOrRemovedItems) do
            if table.contains(mainTabInfo.MainTabToMainTypes, addedOrRemovedItem.itemMainType) and table.contains(mainTabInfo.MainTabToSubTypes, addedOrRemovedItem.itemSubType) or #mainTabInfo.MainTabToMainTypes == 0 then
              Module.Collection.Field:SetSelectedPos(-1)
              Module.Collection.Field:SetSelectedPropId()
              bAddOrRemove = true
              break
            end
          end
          self._selectedSubUI:RefreshView(self._mainTabIndex, bAddOrRemove, false)
          break
        end
      end
    end
  end
end

-- Original source @CollectionMainPanel.lua, lines 420-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_SwitchTab]
CollectionMainPanel.SwitchTab = function(self, mainTabIndex, subTabIndex, bUseTertiaryTab)
  Module.ItemDetail:CloseAllPopUI()
  local bUseSameWBP = bUseTertiaryTab and self._subTabIndex > -1
  self._mainTabIndex = mainTabIndex
  self._subTabIndex = subTabIndex
  local tabInfo = Module.Collection.Field:GetTabInfo()
  local maintabId = tabInfo[self._tabIndexToRealTabIndex[self._mainTabIndex]].mainTabId
  local tabConfig = CollectionConfig.CollectionTabId2Info[maintabId]
  if tabConfig then
    bUseSameWBP = bUseSameWBP and (not tabConfig.tertiaryUiNavIDs or #tabConfig.tertiaryUiNavIDs == 0)
    local targetSubStage
    if tabConfig.tertiarySubStages and tabConfig.tertiarySubStages[self._subTabIndex] then
      targetSubStage = tabConfig.tertiarySubStages[self._subTabIndex]
    else
      targetSubStage = tabConfig.subStage
    end
    local fAllLevelFinishCallback = CreateCallBack(function()
      local currentStackUI = Facade.UIManager:GetCurrentStackUI()
      if currentStackUI.UINavID == UIName2ID.CollectionMainPanel then
        Module.Collection.Field:SetSelectedPos(-1)
        if not bUseSameWBP then
          Facade.GameFlowManager:EnterSubStage(targetSubStage)
          if self._selectedSubUI ~= nil and self._selectedSubUI.ToggleControlAndListeners then
            self._selectedSubUI:ToggleControlAndListeners(false, true)
          end
          local pageIndex = 0
          if self._tabIndexToSubUIIndex[self._mainTabIndex] then
            if tabConfig.tertiaryUiNavIDs and 0 < #tabConfig.tertiaryUiNavIDs then
              if self._tabIndexToSubUIIndex[self._mainTabIndex][self._subTabIndex] then
                pageIndex = self._tabIndexToSubUIIndex[self._mainTabIndex][self._subTabIndex]
              end
            elseif self._tabIndexToSubUIIndex[self._mainTabIndex][1] then
              pageIndex = self._tabIndexToSubUIIndex[self._mainTabIndex][1]
            end
          end
          if maintabId == 4 then
            Module.CDNIcon:AddClearPoolNoExistTag(Module.CDNIcon.Config.ECdnTagEnum.Collection)
          else
            Module.CDNIcon:ClearTexWithTag(Module.CDNIcon.Config.ECdnTagEnum.Collection)
          end
          local weakUiIns = Facade.UIManager:SwitchSubUIByIndex(self, pageIndex, self._wtSubViewRoot)
          self._selectedSubUI = getfromweak(weakUiIns)
          if not hasdestroy(self._selectedSubUI) then
            if not self._initializedPages[pageIndex] then
              self._initializedPages[pageIndex] = true
              if self._selectedSubUI.BindSetBackgourndCallback then
                self._selectedSubUI:BindSetBackgourndCallback(self.SetBackgroundImg, self)
              end
            end
            if self._selectedSubUI.ToggleControlAndListeners then
              self._selectedSubUI:ToggleControlAndListeners(true, true)
            end
            if self._selectedSubUI.RefreshView then
              self._selectedSubUI:RefreshView(self._tabIndexToRealTabIndex[self._mainTabIndex], true, true, bUseTertiaryTab)
            end
          end
        end
        if not self._bFirstEnter then
          LogAnalysisTool.AddCollectionTabEntryTime(tabConfig.tabType)
        end
        self._bFirstEnter = false
      end
    end, self)
    Module.ItemDetail:CloseAllPopUI()
    local currentSubStage = Facade.GameFlowManager:GetCurrentSubStage()
    local bNeedEnterSubStage = currentSubStage ~= targetSubStage
    if currentSubStage == ESubStage.HallWeaponShow then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallWeaponShow, "SetWheelInteract", true)
    end
    if bNeedEnterSubStage then
      Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(targetSubStage, true, nil, fAllLevelFinishCallback, false, 30)
    else
      fAllLevelFinishCallback()
    end
  end
end

-- Original source @CollectionMainPanel.lua, lines 499-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:SetBackgroundImg]
CollectionMainPanel.SetBackgroundImg = function(self, propId, bShow)
  if bShow then
    self._wtImgPanel:SelfHitTestInvisible()
  else
    self._wtImgPanel:Collapsed()
  end
  Module.Collection:SetBackgroundImgByPropId({
    self._wtPropImg_1,
    self._wtPropImg_2,
    self._wtPropImg_3
  }, bShow, Module.CDNIcon.Config.ECdnTagEnum.Collection, nil, propId, self._wtPropImgBox)
end

-- Original source @CollectionMainPanel.lua, lines 508-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_OnPopUIChanged]
CollectionMainPanel.OnPopUIChanged = function(self, curLastPopIdx)
  self._bCanHandleMouseButtonEvent = curLastPopIdx <= 1
end

-- Original source @CollectionMainPanel.lua, lines 512-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_OnHandleMouseButtonUpEvent]
CollectionMainPanel.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if self._selectedSubUI ~= nil then
    if self._selectedSubUI.ClosePopup then
      self._selectedSubUI:ClosePopup()
    end
    if self._bCanHandleMouseButtonEvent == true and self._selectedSubUI.OnHandleMouseButtonUpEvent then
      self._selectedSubUI:OnHandleMouseButtonUpEvent(mouseEvent)
    end
  end
end

-- Original source @CollectionMainPanel.lua, lines 523-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_OnInputTypeChanged]
CollectionMainPanel.OnInputTypeChanged = function(self, inputType)
  if self._selectedSubUI ~= nil then
    if IsHD() and inputType == EGPInputType.Gamepad then
      self._selectedSubUI:EnableGamepadFeature()
    end
    self._selectedSubUI:OnInputTypeChanged(inputType)
  end
end

-- Original source @CollectionMainPanel.lua, lines 532-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_ProcessMemoryFeatureOnShow]
CollectionMainPanel.ProcessMemoryFeatureOnShow = function(self)
  local isProcessMemoryFeature = MemoryUtil.IsLogicVeryLowMemoryDevice()
  if not isProcessMemoryFeature then
    return
  end
  self._cvar_backup_RTICreateWeaponMaxNumOneFrame = UGPUserInterfaceUtil.FindConsoleVariable_Int32("r.RTICreateWeaponMaxNumOneFrame")
  self._cvar_backup_RTITotalCreateWeaponMaxNum = UGPUserInterfaceUtil.FindConsoleVariable_Int32("r.RTITotalCreateWeaponMaxNum")
  logerror("CollectionMainPanel:_ProcessMemoryFeatureOnShow", self._cvar_backup_RTITotalCreateWeaponMaxNum, self._cvar_backup_RTICreateWeaponMaxNumOneFrame)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.RTICreateWeaponMaxNumOneFrame 1")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.RTITotalCreateWeaponMaxNum 1")
end

-- Original source @CollectionMainPanel.lua, lines 549-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMainPanel][string:_ProcessMemoryFeatureOnHide]
CollectionMainPanel.ProcessMemoryFeatureOnHide = function(self)
  local isProcessMemoryFeature = MemoryUtil.IsLogicVeryLowMemoryDevice()
  if not isProcessMemoryFeature then
    return
  end
  local cmd_RTICreateWeaponMaxNumOneFrame = string.format("r.RTICreateWeaponMaxNumOneFrame %d", self._cvar_backup_RTICreateWeaponMaxNumOneFrame)
  local cmd_RTITotalCreateWeaponMaxNum = string.format("r.RTITotalCreateWeaponMaxNum %d", self._cvar_backup_RTITotalCreateWeaponMaxNum)
  logerror("CollectionMainPanel:_ProcessMemoryFeatureOnHide", cmd_RTICreateWeaponMaxNumOneFrame, cmd_RTITotalCreateWeaponMaxNum)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), cmd_RTICreateWeaponMaxNumOneFrame)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), cmd_RTITotalCreateWeaponMaxNum)
end

return CollectionMainPanel
