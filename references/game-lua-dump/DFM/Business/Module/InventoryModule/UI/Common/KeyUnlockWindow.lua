-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow
-- Debug sources: @KeyUnlockWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyUnlockWindow = {}

-- Original source @KeyUnlockWindow.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:_HighlightKeyChainSlotCells].<upvalue:log>
KeyUnlockWindow.HighlightKeyChainSlotCells = function(...)
  loginfo("[KeyUnlockWindow]", ...)
end

-- Original source @KeyUnlockWindow.lua, lines 22-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:Ctor]
KeyUnlockWindow.Ctor = function(self)
  self._unlockItemId = 0
  self._forceMapId2Show = 0
  self._wtRootWindow = self:Wnd("wtRootWindow", UIWidgetBase)
  self._wtRightPanelRoot = self:Wnd("wtRightPanelRoot", UIWidgetBase)
  self._wtCloseBtn = self._wtRootWindow:Wnd("wtCloseBtn", UIButton)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClicked, self)
  self._wtAvailableItemNum = self:Wnd("wtAvailableItemNum", UITextBlock)
  self._wtUnlockableCellNum = self:Wnd("wtUnlockableCellNum", UITextBlock)
  self._wtAddMinusSlider = self:Wnd("wtAddMinusSlider", UIWidgetBase)
  self._wtItemIconBp = self:Wnd("wtItemIconBp", UIWidgetBase)
  self._wtItemIcon = self._wtItemIconBp:Wnd("ItemIcon", UIImage)
  self._wtCurSelectNum = self:Wnd("wtCurSelectNum", UITextBlock)
  self._wtItemName = self:Wnd("wtItemName", UITextBlock)
  self._wtConfirmBtn = self:Wnd("wtConfirmBtn", CommonButton)
  self._wtConfirmBtn:Event("OnClicked", self._OnConfirmBtnClicked, self)
  self._wtTabScrollBox = self:Wnd("wtTabScrollBox", UIScrollBox)
  self._wtKeyChainContSlotView = self:Wnd("wtKeyChainContSlotView", InvKeySlotView)
  self:_InitNumSelectionComponent()
end

-- Original source @KeyUnlockWindow.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:OnOpen]
KeyUnlockWindow.OnOpen = function(self)
  self:_InitWindow()
end

-- Original source @KeyUnlockWindow.lua, lines 54-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:OnClose]
KeyUnlockWindow.OnClose = function(self)
  if self._keyPanelComponent then
    self._keyPanelComponent:Release()
    self._keyPanelComponent = nil
  end
end

-- Original source @KeyUnlockWindow.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:OnShow]
KeyUnlockWindow.OnShow = function(self)
  self._wtRootWindow:PlayAnimation(self._wtRootWindow.Ani_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @KeyUnlockWindow.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:OnHide]
KeyUnlockWindow.OnHide = function(self)
  self._wtRootWindow:PlayAnimation(self._wtRootWindow.Ani_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @KeyUnlockWindow.lua, lines 66-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:OnInitExtraData]
KeyUnlockWindow.OnInitExtraData = function(self, mapId)
  mapId = setdefault(mapId, 0)
  self._forceMapId2Show = mapId
end

-- Original source @KeyUnlockWindow.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:SetKeyChainMap]
KeyUnlockWindow.SetKeyChainMap = function(self, mapId)
  self._keyPanelComponent:SetMap(mapId)
end

-- Original source @KeyUnlockWindow.lua, lines 89-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:_InitWindow]
KeyUnlockWindow.InitWindow = function(self)
  local params = {
    tabRoot = self._wtTabScrollBox,
    keyContSlotView = self._wtKeyChainContSlotView,
    mapChangedCallback = self._OnMapChanged,
    callbackIns = self
  }
  self._keyPanelComponent = KeyPanelComponent:NewIns()
  self._keyPanelComponent:InitComponent(params)
  self._keyPanelComponent:SetSlotViewClickable(false)
  if self._forceMapId2Show > 0 then
    self._keyPanelComponent:SetMap(self._forceMapId2Show)
    self._forceMapId2Show = 0
  end
end

-- Original source @KeyUnlockWindow.lua, lines 110-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:_InitNumSelectionComponent]
KeyUnlockWindow.InitNumSelectionComponent = function(self)
  local plusBtn = self._wtAddMinusSlider:Wnd("PlusBtn", UIButton)
  local minusBtn = self._wtAddMinusSlider:Wnd("MinusBtn", UIButton)
  local bar = self._wtAddMinusSlider:Wnd("SliderBar", UIWidgetBase)
  local slider = self._wtAddMinusSlider:Wnd("SliderHandle", UIWidgetBase)
  local params = {
    AddBtn = plusBtn,
    MinusBtn = minusBtn,
    ProgressBar = bar,
    Slider = slider,
    Callback = self._OnNumSelectChanged,
    Ins = self
  }
  self._numSliderComponent = NumSliderComponent:NewIns()
  self._numSliderComponent:InitComponent(params)
end

-- Original source @KeyUnlockWindow.lua, lines 130-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:_OnNumSelectChanged]
KeyUnlockWindow.OnNumSelectChanged = function(self, curNum, minNum, maxNum)
  self._wtCurSelectNum:SetText(string.format("%d/%d", curNum, maxNum))
  self:_HighlightKeyChainSlotCells(curNum)
end

-- Original source @KeyUnlockWindow.lua, lines 135-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:_HighlightKeyChainSlotCells]
KeyUnlockWindow.HighlightKeyChainSlotCells__L135_151 = function(self, curNum)
  log("_HighlightKeyChainSlotCells", curNum)
  if self._wtKeyChainContSlotView:IsWaitingRefresh() then
    Timer.DelayCall(LuaGlobalConst.TIMER_DURACTION_FOR_ONE_FLAME * 3, self._HighlightKeyChainSlotCells, self, curNum)
    return
  end
  local allUnlockableCells = self._wtKeyChainContSlotView:GetCellsByState(ItemSlotSpace.ESpaceState.Unlockable)
  for i, cell in ipairs(allUnlockableCells) do
    if curNum >= i then
      cell:SetIsHighlight(true)
    else
      cell:SetIsHighlight(false)
    end
  end
end

-- Original source @KeyUnlockWindow.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:_OnCloseBtnClicked]
KeyUnlockWindow.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @KeyUnlockWindow.lua, lines 157-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:_OnMapChanged]
KeyUnlockWindow.OnMapChanged = function(self, mapId)
  local keyChainContSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  local keyChain = Server.InventoryServer:GetKeyChainItem()
  if keyChain and keyChainContSlot then
    local refSpace = keyChainContSlot:GetSpaceByIndex(mapId)
    local unlockLvl, unlockNum = refSpace:GetNextUnlockLvlWithNum()
    local unlockItemId = ItemConfigTool.GetKeyCellUnlockItemId(keyChain.id, mapId, unlockLvl)
    if 0 < unlockItemId and 0 < unlockLvl and 0 < unlockNum then
      self._wtRightPanelRoot:SelfHitTestInvisible()
      self._unlockItemId = unlockItemId
      local itemConfig = ItemConfigTool.GetItemConfigById(unlockItemId)
      if itemConfig then
        self._wtItemName:SetText(itemConfig.Name)
      end
      local itemIconPath
      local itemAssetConfig = ItemConfigTool.GetItemAssetById(unlockItemId)
      if itemAssetConfig then
        itemIconPath = itemAssetConfig.ItemIconPath
      end
      RuntimeIconTool.SetStaticIcon(itemIconPath, self._wtItemIcon)
      self._wtUnlockableCellNum:SetText(tostring(unlockNum))
      local allMatchItems = Server.InventoryServer:GetItemsById(unlockItemId)
      local allMatchItemNum = #allMatchItems
      self._wtAvailableItemNum:SetText(tostring(allMatchItemNum))
      self._wtConfirmBtn:SetBtnEnable(0 < allMatchItemNum)
      local maxNum = math.min(unlockNum, allMatchItemNum)
      if 0 < maxNum then
        self._numSliderComponent:SetData(1, maxNum, maxNum)
      else
        self._numSliderComponent:SetData(0, 0, 0)
      end
    else
      self._wtRightPanelRoot:Collapsed()
    end
  else
    self._wtRightPanelRoot:Collapsed()
  end
end

-- Original source @KeyUnlockWindow.lua, lines 204-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.KeyUnlockWindow][string:_OnConfirmBtnClicked]
KeyUnlockWindow.OnConfirmBtnClicked = function(self)
  if self._unlockItemId > 0 then
    local unlockNum = self._numSliderComponent:GetCurNum()
    Server.InventoryServer:DoUseItemsById(self._unlockItemId, unlockNum)
  end
  Facade.UIManager:CloseUI(self)
end

return KeyUnlockWindow
