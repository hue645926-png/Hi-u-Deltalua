-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel
-- Debug sources: @LootSafeBoxSlotPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootSafeBoxSlotPanel = {}

-- Original source @LootSafeBoxSlotPanel.lua, lines 30-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:Ctor]
LootSafeBoxSlotPanel.Ctor = function(self)
  self._tabIndex = 0
  self._tabChangedCallback = nil
  self._tabChangedCaller = nil
  self._wtMainCanvas = self:Wnd("wtMainCanvas", UIWidgetBase)
  self._wtKeyChainRoot = self:Wnd("wtKeyChainRoot", UIScrollBox)
  self._wtKetChainSizeBox = self:Wnd("DFSizeBox_232", UISizeBox)
  self._wtMidBtnRoot = self:Wnd("wtMidBtnRoot", UIWidgetBase)
  self._wtSafeBoxBtnBp = self:Wnd("wtSafeBoxBtn", UIWidgetBase)
  self._wtSafeBoxBtn = self._wtSafeBoxBtnBp:Wnd("DFMButton_78", UIButton)
  self._wtSafeBoxBtn:Event("OnClicked", self._OnSafeBoxBtnClick, self)
  self._wtKeyChainBtnBp = self:Wnd("wtKeyChainBtn", UIWidgetBase)
  self._wtKeyChainBtn = self._wtKeyChainBtnBp:Wnd("DFMButton_78", UIButton)
  self._wtKeyChainBtn:Event("OnClicked", self._OnKeyChainBtnClick, self)
  self._wtSpecialPropsBtnBp = self:Wnd("wtSpecialPropsBtn", UIWidgetBase)
  self._wtSpecialPropsBtn = self._wtSpecialPropsBtnBp:Wnd("DFMButton_78", UIButton)
  self._wtSpecialPropsBtn:Event("OnClicked", self._OnSpecialPropsBtnClick, self)
  self:_InitAllSlot()
  self._keyContainerViewInsID = nil
  self._specialPropsViewInsID = nil
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:OnOpen]
LootSafeBoxSlotPanel.OnOpen = function(self)
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:OnShowBegin]
LootSafeBoxSlotPanel.OnShowBegin = function(self)
  self:_SetSlotHeight()
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnLootingItemMove, self)
  self:RefreshView()
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:OnHide]
LootSafeBoxSlotPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 80-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:RefreshView]
LootSafeBoxSlotPanel.RefreshView = function(self)
  local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox)
  local bHasSafeBox = safeBoxSlot and safeBoxSlot:GetEquipItem()
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local bHasKeyChain = LootingLogic.CheckCurrentMapHasKeyChain() and keyChainSlot and keyChainSlot:GetEquipItem()
  local bHasSpecialPropSlots = ItemOperaTool.IsSpecialPropSlotsUnlocked()
  if not bHasSafeBox and not bHasKeyChain and not bHasSpecialPropSlots then
    self._wtMainCanvas:Hidden()
    return
  end
  self._wtMainCanvas:SelfHitTestInvisible()
  if bHasSafeBox then
    self._wtSafeBoxBtnBp:SelfHitTestInvisible()
  else
    self._wtSafeBoxBtnBp:Collapsed()
  end
  if bHasKeyChain then
    self._wtKeyChainBtnBp:SelfHitTestInvisible()
  else
    self._wtKeyChainBtnBp:Collapsed()
  end
  if bHasSpecialPropSlots then
    self._wtSpecialPropsBtnBp:SelfHitTestInvisible()
  else
    self._wtSpecialPropsBtnBp:Collapsed()
  end
  if bHasSafeBox then
    if self._tabIndex ~= LootSafeBoxSlotPanel.ETabIndex.SafeBox then
      self._tabIndex = LootSafeBoxSlotPanel.ETabIndex.SafeBox
    end
  elseif bHasKeyChain then
    if self._tabIndex ~= LootSafeBoxSlotPanel.ETabIndex.KeyChain then
      self._tabIndex = LootSafeBoxSlotPanel.ETabIndex.KeyChain
    end
  elseif self._tabIndex ~= LootSafeBoxSlotPanel.ETabIndex.SpecialProps then
    self._tabIndex = LootSafeBoxSlotPanel.ETabIndex.SpecialProps
  end
  self:_RefreshTab()
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 124-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:BindTabChangedCallback]
LootSafeBoxSlotPanel.BindTabChangedCallback = function(self, callback, caller)
  self._tabChangedCallback = callback
  self._tabChangedCaller = caller
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 135-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_InitAllSlot]
LootSafeBoxSlotPanel.InitAllSlot = function(self)
  self._wtSafeBoxSlotView = self:Wnd("wtSafeBoxSlotView", InvSlotView)
  self._wtSafeBoxSlotView:InitServerSlot(ESlotType.SafeBoxContainer, ESlotGroup.Player)
  self._wtSafeBoxSlotView:PrecreateItemViews(LootingConfig.ITEMVIEW_PRELOAD_NUM[ESlotType.SafeBoxContainer])
  self._wtSafeBoxSlotView:SetSlotMaxPreviewSize(3, 0)
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 142-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_SetSlotHeight]
LootSafeBoxSlotPanel.SetSlotHeight = function(self)
  local finalLength, finalHeight = self._wtSafeBoxSlotView:GetViewSize()
  self._wtKetChainSizeBox:SetHeightOverride(finalHeight + 1)
  self._wtKetChainSizeBox:SetWidthOverride(finalLength + 15)
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_OnSafeBoxBtnClick]
LootSafeBoxSlotPanel.OnSafeBoxBtnClick = function(self)
  if self._tabIndex ~= LootSafeBoxSlotPanel.ETabIndex.SafeBox then
    self._tabIndex = LootSafeBoxSlotPanel.ETabIndex.SafeBox
    self:_RefreshTab()
  end
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_OnKeyChainBtnClick]
LootSafeBoxSlotPanel.OnKeyChainBtnClick = function(self)
  if self._tabIndex ~= LootSafeBoxSlotPanel.ETabIndex.KeyChain then
    self._tabIndex = LootSafeBoxSlotPanel.ETabIndex.KeyChain
    self:_RefreshTab()
  end
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 164-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_OnSpecialPropsBtnClick]
LootSafeBoxSlotPanel.OnSpecialPropsBtnClick = function(self)
  if self._tabIndex ~= LootSafeBoxSlotPanel.ETabIndex.SpecialProps then
    self._tabIndex = LootSafeBoxSlotPanel.ETabIndex.SpecialProps
    self:_RefreshTab()
  end
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 172-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_RefreshTab]
LootSafeBoxSlotPanel.RefreshTab = function(self)
  self._wtSafeBoxBtnBp:SetCppValue("Type", self._tabIndex == LootSafeBoxSlotPanel.ETabIndex.SafeBox and 1 or 0)
  self._wtKeyChainBtnBp:SetCppValue("Type", self._tabIndex == LootSafeBoxSlotPanel.ETabIndex.KeyChain and 1 or 0)
  self._wtSpecialPropsBtnBp:SetCppValue("Type", self._tabIndex == LootSafeBoxSlotPanel.ETabIndex.SpecialProps and 1 or 0)
  self._wtSafeBoxBtnBp:BP_SetStyle()
  self._wtKeyChainBtnBp:BP_SetStyle()
  self._wtSpecialPropsBtnBp:BP_SetStyle()
  if self._tabIndex == LootSafeBoxSlotPanel.ETabIndex.SafeBox then
    self._wtSafeBoxSlotView:Visible()
    local keyContainerView = self:_GetKeyContainerView(false)
    if keyContainerView then
      keyContainerView:Collapsed()
    end
    local specialPropsView = self:_GetSpecialPropsView(false)
    if specialPropsView then
      specialPropsView:Collapsed()
    end
    self._wtSafeBoxSlotView:RefreshView()
  elseif self._tabIndex == LootSafeBoxSlotPanel.ETabIndex.KeyChain then
    self._wtSafeBoxSlotView:Collapsed()
    local specialPropsView = self:_GetSpecialPropsView(false)
    if specialPropsView then
      specialPropsView:Collapsed()
    end
    local keyContainerView = self:_GetKeyContainerView()
    if keyContainerView then
      keyContainerView:SelfHitTestInvisible()
      keyContainerView:RefreshView()
    end
  elseif self._tabIndex == LootSafeBoxSlotPanel.ETabIndex.SpecialProps then
    self._wtSafeBoxSlotView:Collapsed()
    local keyContainerView = self:_GetKeyContainerView(false)
    if keyContainerView then
      keyContainerView:Collapsed()
    end
    local specialPropsView = self:_GetSpecialPropsView()
    if specialPropsView then
      specialPropsView:SelfHitTestInvisible()
      specialPropsView:RefreshView()
    end
  end
  LootingConfig.Events.evtEquipTabChanged:Invoke(self._tabIndex)
  if self._tabChangedCallback then
    if self._tabChangedCaller then
      self._tabChangedCallback(self._tabChangedCaller, self._tabIndex)
    else
      self._tabChangedCallback(self._tabIndex)
    end
  end
  self:_RefreshSafeBoxCapacity()
  self:_RefreshKeyChainCapacity()
  self:_RefreshSpecialPropsCapacity()
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 231-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_GetKeyContainerView]
LootSafeBoxSlotPanel.GetKeyContainerView = function(self, bCreateIfNotExist)
  bCreateIfNotExist = setdefault(bCreateIfNotExist, true)
  local UINavID = UIName2ID.KeyContainerViewItem
  if not self._keyContainerViewInsID and bCreateIfNotExist then
    local keyChainContainer = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
    if keyChainContainer:GetSpacesNum() == 0 then
      loginfo("LootSafeBoxSlotPanel:_GetKeyContainerView fail to create KeyContainerSubView because KeyChainContainer has no space")
      return
    end
    local allSpaces = keyChainContainer:GetAllSpaces()
    local mapId = ItemOperaTool.GetCurrentMapId()
    local validIndex = -1
    for index, space in pairs(allSpaces) do
      if ItemOperaTool.CheckKeyIndexMatchCurrentMapId(index, mapId) then
        validIndex = index
        break
      end
    end
    if validIndex == -1 then
      loginfo("LootSafeBoxSlotPanel:_GetKeyContainerView fail to create KeyContainerSubView because KeyChainContainer has no valid index")
      return
    end
    local keyContainerView, keyContainerViewInsID = Facade.UIManager:AddSubUI(self, UINavID, self._wtKeyChainRoot)
    keyContainerView = getfromweak(keyContainerView)
    self._keyContainerViewInsID = keyContainerViewInsID
    keyContainerView:InitByIndex(validIndex)
  end
  local keyContainerView = Facade.UIManager:GetSubUI(self, UINavID, self._keyContainerViewInsID)
  keyContainerView = getfromweak(keyContainerView)
  return keyContainerView
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 266-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_GetSpecialPropsView]
LootSafeBoxSlotPanel.GetSpecialPropsView = function(self, bCreateIfNotExist)
  bCreateIfNotExist = setdefault(bCreateIfNotExist, true)
  local UINavID = UIName2ID.SpecialPropsView_MobileLooting
  if not self._specialPropsViewInsID and bCreateIfNotExist then
    local specialPropsView, specialPropsViewInsID = Facade.UIManager:AddSubUI(self, UINavID, self._wtKeyChainRoot)
    specialPropsView = getfromweak(specialPropsView)
    self._specialPropsViewInsID = specialPropsViewInsID
  end
  local specialPropsView = Facade.UIManager:GetSubUI(self, UINavID, self._specialPropsViewInsID)
  specialPropsView = getfromweak(specialPropsView)
  return specialPropsView
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 281-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_OnLootingItemMove]
LootSafeBoxSlotPanel.OnLootingItemMove = function(self, moveItemInfo)
  if not moveItemInfo or not moveItemInfo.item then
    return
  end
  local newLoc = moveItemInfo.NewLoc
  if newLoc and newLoc.ItemSlot:GetSlotGroup() == ESlotGroup.Player then
    local newSlot = newLoc.ItemSlot
    if newSlot.SlotType == ESlotType.KeyChainContainer then
      self:_OnKeyChainBtnClick()
    elseif newSlot.SlotType == ESlotType.SafeBoxContainer then
      self:_OnSafeBoxBtnClick()
    elseif table.contains(SpecialPropsSlots, newSlot.SlotType) then
      self:_OnSpecialPropsBtnClick()
    end
  end
  self:_RefreshSafeBoxCapacity()
  self:_RefreshKeyChainCapacity()
  self:_RefreshSpecialPropsCapacity()
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 306-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_RefreshSafeBoxCapacity]
LootSafeBoxSlotPanel.RefreshSafeBoxCapacity = function(self)
  local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer)
  local txt = string.format("%d/%d", safeBoxSlot:GetUsedCapacity(), safeBoxSlot:GetTotalCapacity())
  logerror("LootSafeBoxSlotPanel:_RefreshSafeBoxCapacity", txt)
  self._wtSafeBoxBtnBp:BP_SetName(txt)
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 313-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_RefreshKeyChainCapacity]
LootSafeBoxSlotPanel.RefreshKeyChainCapacity = function(self)
  local keyChainContainer = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  local allSpaces = keyChainContainer:GetAllSpaces()
  local usedCapacity = 0
  local mapId = ItemOperaTool.GetCurrentMapId()
  for index, _ in pairs(allSpaces) do
    if ItemOperaTool.CheckKeyIndexMatchCurrentMapId(index, mapId) then
      for _, itemLoc in pairs(keyChainContainer:GetItemsPosition()) do
        if itemLoc.SubIndex == index then
          usedCapacity = usedCapacity + 1
        end
      end
      break
    end
  end
  self._wtKeyChainBtnBp:BP_SetName(tostring(usedCapacity))
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 331-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:_RefreshSpecialPropsCapacity]
LootSafeBoxSlotPanel.RefreshSpecialPropsCapacity = function(self)
  local usedCapacity = 0
  for _, slotType in ipairs(SpecialPropsSlots) do
    local itemSlot = Server.InventoryServer:GetSlot(slotType, Server.LootingServer:GetSelfSlotGroup())
    if itemSlot and itemSlot:GetEquipItem() then
      usedCapacity = usedCapacity + 1
    end
  end
  self._wtSpecialPropsBtnBp:BP_SetName(tostring(usedCapacity))
end

-- Original source @LootSafeBoxSlotPanel.lua, lines 342-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootSafeBoxSlotPanel][string:GetTabIndex]
LootSafeBoxSlotPanel.GetTabIndex = function(self)
  return self._tabIndex
end

return LootSafeBoxSlotPanel
