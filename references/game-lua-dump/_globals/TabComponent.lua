-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @TabComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TabComponent = {}

-- Original source @TabComponent.lua, lines 10-12.
-- First live path: PRIMARY._G[string:TabComponent][string:OnTabClicked].<upvalue:log>
TabComponent.TabComponent_OnTabClicked = function(...)
  loginfo("TabComponent", ...)
end

-- Original source @TabComponent.lua, lines 20-48.
-- First live path: PRIMARY._G[string:TabComponent][string:Ctor]
TabComponent.TabComponent_Ctor = function(self)
  self._bEnabled = true
  self.MAIN_CONT_NAME = "TabCont"
  self.SUB_CONT_NAME_PREFIX = "SubTabCont_"
  self._wtMainTabs = {}
  self._wtSubTabs = {}
  self._wtMainIndex = 0
  self._wtSubIndex = 0
  self._wtOldMainIndex = self._wtMainIndex
  self._wtOldSubIndex = self._wtSubIndex
  self._fOnMainTabCallbackIns = nil
  self._fOnSubTabCallbackIns = nil
  self._wtMainTabsNum = 0
  self._wtSubTabsNum = {}
  self._wtDisabledTabs = {}
  self._wtDisabledTabClickCallback = nil
  self.bAllowClickOnSameTab = false
  self.bAutoSelectSubTab = true
end

-- Original source @TabComponent.lua, lines 50-63.
-- First live path: PRIMARY._G[string:TabComponent][string:Destroy]
TabComponent.TabComponent_Destroy = function(self)
  self._bEnabled = false
  self._wtMainTabs = {}
  self._wtSubTabs = {}
  self._fOnMainTabCallbackIns = nil
  self._fOnSubTabCallbackIns = nil
  self._wtDisabledTabs = {}
  self._wtDisabledTabClickCallback = nil
end

-- Original source @TabComponent.lua, lines 78-95.
-- First live path: PRIMARY._G[string:TabComponent][string:SetOptions]
TabComponent.TabComponent_SetOptions = function(self, Options)
  if not self._bEnabled then
    return
  end
  if Options then
    if Options.bAllowClickOnSameTab ~= nil then
      self.bAllowClickOnSameTab = Options.bAllowClickOnSameTab
    end
    if Options.bAutoSelectSubTab ~= nil then
      self.bAutoSelectSubTab = Options.bAutoSelectSubTab
    end
    if Options.bCallOnCreate ~= nil then
      self.bCallOnCreate = Options.bCallOnCreate
    end
  end
end

-- Original source @TabComponent.lua, lines 97-191.
-- First live path: PRIMARY._G[string:TabComponent][string:InitWidget]
TabComponent.TabComponent_InitWidget = function(self, AllMainTabs, AllSubTabs, tabStartIndex, tabSubStartIndex, moduleUnlockData)
  if not self._bEnabled then
    return
  end
  tabSubStartIndex = setdefault(tabSubStartIndex, 0)
  self._wtMainIndex = 0
  self._wtSubIndex = 0
  self._wtOldMainIndex = self._wtMainIndex
  self._wtOldSubIndex = self._wtSubIndex
  self._wtMainTabs = AllMainTabs
  self._wtSubTabs = AllSubTabs
  self._wtMainTabsNum = #self._wtMainTabs or 0
  self._wtSubTabsNum = {}
  for MainIndex, MainTab in ipairs(self._wtMainTabs) do
    MainTab:Itf_SetClicked(false)
    local bHasSubTab = false
    local subTabList = self._wtSubTabs[MainIndex]
    if subTabList and 0 < #subTabList then
      bHasSubTab = true
      self._wtSubTabsNum[MainIndex] = #subTabList
      for SubIndex, SubTab in ipairs(subTabList) do
        SubTab:Itf_SetClicked(false)
        if SubTab.Itf_SetIsLastTab then
          SubTab:Itf_SetIsLastTab(SubIndex == #subTabList)
        end
        local Button = SubTab:ClassWnd(UButton, UIButton)
        Button = Button or SubTab:ClassWnd(UDFButton, UIButton)
        if Button then
          Button:CloseDefaultSound()
          Button:Event("OnClicked", self.OnTabClicked, self, MainIndex, SubIndex)
        else
          error("Each sub tab should has a button.")
        end
      end
    else
      self._wtSubTabsNum[MainIndex] = 0
      bHasSubTab = false
    end
    local Button
    if MainTab.Class and MainTab:Class() == UIButton then
      Button = MainTab
    else
      Button = MainTab:ClassWnd(UButton, UIButton)
      Button = Button or MainTab:ClassWnd(UDFButton, UIButton)
      Button = Button or MainTab:ClassWnd(UDFMButton, UIButton)
      if type(Button) == "userdata" then
        Button = UIButton:NewOn(Button)
      end
    end
    if Button then
      Button:CloseDefaultSound()
      if moduleUnlockData then
        if moduleUnlockData[MainIndex] then
          moduleUnlockData[MainIndex].fOnClickCallback = SafeCallBack(self.OnTabClicked, self, MainIndex, 0, true)
          Module.ModuleUnlock:SetButtonModuleUnlock(MainTab, moduleUnlockData[MainIndex])
        else
          Button:Event("OnClicked", self.OnTabClicked, self, MainIndex, 0, true)
        end
      else
        Button:Event("OnClicked", self.OnTabClicked, self, MainIndex, 0, true)
      end
    else
      error("Each main tab should has a button.")
    end
  end
  if tabStartIndex and self._wtMainTabsNum then
    if tabStartIndex <= 0 or tabStartIndex > self._wtMainTabsNum then
      log(string.format("tabStartIndex [%d] out of size [%d].", tabStartIndex, self._wtMainTabsNum))
    else
      self:OnTabClicked(tabStartIndex, tabSubStartIndex)
    end
  else
    log("there is a invalid param , tabStartIndex:", tabStartIndex, "self._wtMainTabsNum", self._wtMainTabsNum)
  end
end

-- Original source @TabComponent.lua, lines 193-203.
-- First live path: PRIMARY._G[string:TabComponent][string:SetCallback]
TabComponent.TabComponent_SetCallback = function(self, fMainCallback, fSubCallback, caller)
  if not self._bEnabled then
    return
  end
  if fMainCallback then
    self._fOnMainTabCallbackIns = SafeCallBack(fMainCallback, caller)
  end
  if fSubCallback then
    self._fOnSubTabCallbackIns = SafeCallBack(fSubCallback, caller)
  end
end

-- Original source @TabComponent.lua, lines 205-210.
-- First live path: PRIMARY._G[string:TabComponent][string:SetMainIndex]
TabComponent.TabComponent_SetMainIndex = function(self, MainIndex, bCallUserDelegate)
  if not self._bEnabled then
    return
  end
  self:OnTabClicked(MainIndex, 0, bCallUserDelegate)
end

-- Original source @TabComponent.lua, lines 212-217.
-- First live path: PRIMARY._G[string:TabComponent][string:SetSubIndex]
TabComponent.TabComponent_SetSubIndex = function(self, MainIndex, SubIndex, bCallUserDelegate)
  if not self._bEnabled then
    return
  end
  self:OnTabClicked(MainIndex, SubIndex, bCallUserDelegate)
end

-- Original source @TabComponent.lua, lines 219-221.
-- First live path: PRIMARY._G[string:TabComponent][string:GetCurrentIndex]
TabComponent.TabComponent_GetCurrentIndex = function(self)
  return self._wtMainIndex, self._wtSubIndex
end

-- Original source @TabComponent.lua, lines 223-225.
-- First live path: PRIMARY._G[string:TabComponent][string:GetOldIndex]
TabComponent.TabComponent_GetOldIndex = function(self)
  return self._wtOldMainIndex, self._wtOldSubIndex
end

-- Original source @TabComponent.lua, lines 227-232.
-- First live path: PRIMARY._G[string:TabComponent][string:GetAllTabs]
TabComponent.TabComponent_GetAllTabs = function(self)
  if not self._bEnabled then
    return
  end
  return self._wtMainTabs
end

-- Original source @TabComponent.lua, lines 234-239.
-- First live path: PRIMARY._G[string:TabComponent][string:GetMainTabsNum]
TabComponent.TabComponent_GetMainTabsNum = function(self)
  if not self._bEnabled then
    return
  end
  return #self._wtMainTabs
end

-- Original source @TabComponent.lua, lines 241-246.
-- First live path: PRIMARY._G[string:TabComponent][string:GetMainTab]
TabComponent.TabComponent_GetMainTab = function(self, MainIndex)
  if not self._bEnabled then
    return
  end
  return self._wtMainTabs[MainIndex]
end

-- Original source @TabComponent.lua, lines 248-253.
-- First live path: PRIMARY._G[string:TabComponent][string:GetSubTab]
TabComponent.TabComponent_GetSubTab = function(self, MainIndex, SubIndex)
  if not self._bEnabled then
    return
  end
  return self._wtSubTabs[MainIndex][SubIndex]
end

-- Original source @TabComponent.lua, lines 255-356.
-- First live path: PRIMARY._G[string:TabComponent][string:OnTabClicked]
TabComponent.TabComponent_OnTabClicked__L255_356 = function(self, MainIndex, SubIndex, bCallUserDelegate)
  if not self._bEnabled then
    return
  end
  bCallUserDelegate = setdefault(bCallUserDelegate, true)
  log("OnTabClicked", MainIndex, SubIndex)
  if self._wtDisabledTabs[MainIndex] then
    log("MainIndex has been disabled.")
    if self._wtDisabledTabClickCallback then
      self._wtDisabledTabClickCallback(MainIndex)
    end
    return
  end
  local bClickedOnMainTab = SubIndex == 0
  self._wtOldMainIndex = self._wtMainIndex
  self._wtOldSubIndex = self._wtSubIndex
  if bClickedOnMainTab then
    if MainIndex == self._wtMainIndex then
      local mainTab = self._wtMainTabs[MainIndex]
      if mainTab.ShowNamedSlot and mainTab.IsNamedSlotShowed then
        if mainTab:IsNamedSlotShowed() then
          mainTab:ShowNamedSlot(false)
        else
          mainTab:ShowNamedSlot(true)
          if self.bAutoSelectSubTab and self._wtSubTabsNum[MainIndex] and 0 < self._wtSubTabsNum[MainIndex] then
            self._wtSubIndex = 1
          else
            self._wtSubIndex = 0
          end
        end
      end
    else
      self._wtMainIndex = MainIndex
      if self.bAutoSelectSubTab and self._wtSubTabsNum[MainIndex] and 0 < self._wtSubTabsNum[MainIndex] then
        self._wtSubIndex = 1
      else
        self._wtSubIndex = 0
      end
    end
  else
    self._wtOldMainIndex = self._wtMainIndex
    self._wtOldSubIndex = self._wtSubIndex
    self._wtMainIndex = MainIndex
    self._wtSubIndex = SubIndex
  end
  if self._wtOldMainIndex ~= self._wtMainIndex then
    local OldMainTab = self._wtMainTabs[self._wtOldMainIndex]
    if OldMainTab then
      OldMainTab:Itf_SetClicked(false)
    end
    if self._wtDisabledTabs[self._wtOldMainIndex] then
      OldMainTab:SetTabEnabled(false)
    end
    local NewMainTab = self._wtMainTabs[self._wtMainIndex]
    if NewMainTab then
      NewMainTab:Itf_SetClicked(true)
    end
  end
  if self._wtOldMainIndex ~= self._wtMainIndex or self._wtOldSubIndex ~= self._wtSubIndex then
    if self._wtOldMainIndex ~= 0 and self._wtSubTabs[self._wtOldMainIndex] then
      local OldSubTab = self._wtSubTabs[self._wtOldMainIndex][self._wtOldSubIndex]
      if OldSubTab then
        OldSubTab:Itf_SetClicked(false)
      end
    end
    if self._wtSubTabs[self._wtMainIndex] then
      local NewSubTab = self._wtSubTabs[self._wtMainIndex][self._wtSubIndex]
      if NewSubTab then
        NewSubTab:Itf_SetClicked(true)
      end
    end
  end
  if bCallUserDelegate then
    if SubIndex == 0 then
      if self._fOnMainTabCallbackIns then
        local SIndex = self.bAutoSelectSubTab == false and 0 or self._wtSubIndex
        self._fOnMainTabCallbackIns(self._wtMainIndex, SIndex, self)
      end
    elseif self._fOnSubTabCallbackIns then
      self._fOnSubTabCallbackIns(self._wtMainIndex, self._wtSubIndex, self)
    end
  end
end

-- Original source @TabComponent.lua, lines 358-374.
-- First live path: PRIMARY._G[string:TabComponent][string:SetTabEnabled]
TabComponent.TabComponent_SetTabEnabled = function(self, MainIndex, bEnabled, Callback)
  if not self._bEnabled then
    return
  end
  local TabWidget = self:GetMainTab(MainIndex)
  TabWidget:SetTabEnabled(bEnabled)
  if bEnabled then
    self._wtDisabledTabs[MainIndex] = nil
  else
    self._wtDisabledTabs[MainIndex] = true
  end
  if Callback then
    self._wtDisabledTabClickCallback = Callback
  end
end

-- Original source @TabComponent.lua, lines 376-385.
-- First live path: PRIMARY._G[string:TabComponent][string:CheckTabDisabled]
TabComponent.TabComponent_CheckTabDisabled = function(self, MainIndex)
  if not self._bEnabled then
    return
  end
  if self._wtDisabledTabs[MainIndex] then
    return false
  else
    return true
  end
end

return TabComponent
