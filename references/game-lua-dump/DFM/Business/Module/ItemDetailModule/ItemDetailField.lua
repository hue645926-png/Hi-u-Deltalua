-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.ItemDetailField
-- Debug sources: @ItemDetailField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailField = {}

-- Original source @ItemDetailField.lua, lines 15-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:Ctor]
ItemDetailField.Ctor = function(self)
  self._handleStack = {}
  self._mainPanelHandle = nil
  self._secondPanelHandle = nil
  self._thirdPanelHandle = nil
  self._bLastDrag = false
  self._bLastClosedTips = false
  self._curNewTipsDirect = nil
  self._popTipsHandle = nil
  self._simpleBtnPanel = nil
  self._transferItemBtnListPanel = nil
  self._dragInfo = nil
  self._cacheSubUIPool = {}
  self._cacheItemBase = {}
  self._itemDetailSubDetailHandlePool = {}
  self._timerThisFrameCloseUIFlag = nil
  self._buttonAndhandle = {}
  self._hActionEsc = nil
  self.bDisableCloseOnClickBg = false
  self.bDisableItemDetailPanelShow = false
  self.bDisableContextMenu = false
  self.bShowPrizePop = false
  self._weaponSkinPanelHandle = nil
  self._popCount = 0
  self._weapon2ProcessCloseFlag = false
  self._itemSplitPanelHandle = nil
  self._itemSellPanelHandle = nil
  self._cacheItemStruct = setmetatable({}, weakmeta_value)
  self._panelCloseInfo = {}
  self._cacheItemDetailParams = setmetatable({}, weakmeta_value)
  self.bOpenFoldItemDetailByBtn = false
  self.concernedScrollBoxList = setmetatable({}, weakmeta)
  self.userScrolledInGap = false
  self.reqUnEquipAmmoTime = 0
end

-- Original source @ItemDetailField.lua, lines 92-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetMainPanelHandle]
ItemDetailField.SetMainPanelHandle = function(self, mainPanelHandle)
  local ETipsLayerLevel = Module.ItemDetail.Config.ETipsLayerLevel
  self._handleStack[ETipsLayerLevel.Main] = mainPanelHandle
  self:_OnPopUINumChanged()
end

-- Original source @ItemDetailField.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetMainPanelHandle]
ItemDetailField.GetMainPanelHandle = function(self)
  local ETipsLayerLevel = Module.ItemDetail.Config.ETipsLayerLevel
  return self._handleStack[ETipsLayerLevel.Main]
end

-- Original source @ItemDetailField.lua, lines 104-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetAdapterRaceHandle]
ItemDetailField.SetAdapterRaceHandle = function(self, handle)
  self._adapterRaceStack = self._adapterRaceStack or {}
  if handle == nil then
    if #self._adapterRaceStack > 0 then
      table.remove(self._adapterRaceStack)
    end
  else
    for i = #self._adapterRaceStack, 1, -1 do
      if self._adapterRaceStack[i] == handle then
        table.remove(self._adapterRaceStack, i)
      end
    end
    table.insert(self._adapterRaceStack, handle)
    self._adapterRacePushCount = (self._adapterRacePushCount or 0) + 1
  end
end

-- Original source @ItemDetailField.lua, lines 121-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetAdapterRaceHandle]
ItemDetailField.GetAdapterRaceHandle = function(self)
  self._adapterRaceStack = self._adapterRaceStack or {}
  while #self._adapterRaceStack > 0 do
    local top = self._adapterRaceStack[#self._adapterRaceStack]
    if hasdestroy(top) then
      table.remove(self._adapterRaceStack)
    else
      break
    end
  end
  return self._adapterRaceStack[#self._adapterRaceStack]
end

-- Original source @ItemDetailField.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetAdapterRacePushCount]
ItemDetailField.GetAdapterRacePushCount = function(self)
  return self._adapterRacePushCount or 0
end

-- Original source @ItemDetailField.lua, lines 139-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetPanelHandleByLevel]
ItemDetailField.SetPanelHandleByLevel = function(self, layerLevel, panelHandle)
  local ETipsLayerLevel = Module.ItemDetail.Config.ETipsLayerLevel
  self._handleStack[layerLevel] = panelHandle
  self:_OnPopUINumChanged()
end

-- Original source @ItemDetailField.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetPanelHandleByLevel]
ItemDetailField.GetPanelHandleByLevel = function(self, layerLevel)
  return self._handleStack[layerLevel]
end

-- Original source @ItemDetailField.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetTopPanelHandle]
ItemDetailField.GetTopPanelHandle = function(self)
  return self._handleStack[#self._handleStack]
end

-- Original source @ItemDetailField.lua, lines 153-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:PushPanelHandle]
ItemDetailField.PushPanelHandle = function(self, panelHandle)
  table.insert(self._handleStack, panelHandle)
  self:_OnPopUINumChanged()
  return #self._handleStack
end

-- Original source @ItemDetailField.lua, lines 159-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:PopTopPanelHandle]
ItemDetailField.PopTopPanelHandle = function(self)
  local retHandle
  retHandle = self:GetTopPanelHandle()
  if retHandle then
    table.remove(self._handleStack)
  end
  self:_OnPopUINumChanged()
  return retHandle
end

-- Original source @ItemDetailField.lua, lines 169-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetAllPanelHandle]
ItemDetailField.GetAllPanelHandle = function(self)
  local allPanelHandle = {}
  for i = 1, #self._handleStack do
    table.insert(allPanelHandle, self._handleStack[i])
  end
  return allPanelHandle
end

-- Original source @ItemDetailField.lua, lines 177-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetPanelHandlesGreatThanLevel]
ItemDetailField.GetPanelHandlesGreatThanLevel = function(self, layerLevel)
  layerLevel = setdefault(layerLevel, 1)
  local ETipsLayerLevel = Module.ItemDetail.Config.ETipsLayerLevel
  local allPanelHandle = {}
  if layerLevel > #self._handleStack then
    return allPanelHandle
  end
  for i = layerLevel, #self._handleStack do
    table.insert(allPanelHandle, self._handleStack[i])
  end
  return allPanelHandle
end

-- Original source @ItemDetailField.lua, lines 190-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:ClearPanelHandlesGreatThanLevel]
ItemDetailField.ClearPanelHandlesGreatThanLevel = function(self, layerLevel)
  layerLevel = setdefault(layerLevel, 1)
  local ETipsLayerLevel = Module.ItemDetail.Config.ETipsLayerLevel
  local handleNum = #self._handleStack
  local bRmove = false
  for i = layerLevel, handleNum do
    table.remove(self._handleStack)
    bRmove = true
  end
  if bRmove then
    self:_OnPopUINumChanged()
  end
end

-- Original source @ItemDetailField.lua, lines 204-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:ClearAllPanelHandle]
ItemDetailField.ClearAllPanelHandle = function(self)
  self._handleStack = {}
  self:_OnPopUINumChanged()
end

-- Original source @ItemDetailField.lua, lines 209-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetPanelHandleNum]
ItemDetailField.GetPanelHandleNum = function(self)
  return #self._handleStack
end

-- Original source @ItemDetailField.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetIsLastDrag]
ItemDetailField.SetIsLastDrag = function(self, state)
  self._bLastDrag = state
end

-- Original source @ItemDetailField.lua, lines 217-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetIsLastDrag]
ItemDetailField.GetIsLastDrag = function(self)
  return self._bLastDrag
end

-- Original source @ItemDetailField.lua, lines 221-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetIsLastClosed]
ItemDetailField.SetIsLastClosed = function(self, state)
  self._bLastClosedTips = state
  if state then
    self:_CreateTimerCloseUIFlag()
  end
end

-- Original source @ItemDetailField.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetIsLastClosed]
ItemDetailField.GetIsLastClosed = function(self)
  return self._bLastClosedTips
end

-- Original source @ItemDetailField.lua, lines 232-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:_CreateTimerCloseUIFlag]
ItemDetailField.CreateTimerCloseUIFlag = function(self)
  if self._timerThisFrameCloseUIFlag then
    return
  end
  self:_RemoveTimerCloseUIFlag()
  self._timerThisFrameCloseUIFlag = Timer.DelayCall(0.01, self._ResetCloseUIFlag, self)
end

-- Original source @ItemDetailField.lua, lines 240-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:_RemoveTimerCloseUIFlag]
ItemDetailField.RemoveTimerCloseUIFlag = function(self)
  if self._timerThisFrameCloseUIFlag then
    Timer.CancelDelay(self._timerThisFrameCloseUIFlag)
    self._timerThisFrameCloseUIFlag = nil
  end
end

-- Original source @ItemDetailField.lua, lines 247-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:_ResetCloseUIFlag]
ItemDetailField.ResetCloseUIFlag = function(self)
  self._bLastClosedTips = false
  self:_RemoveTimerCloseUIFlag()
end

-- Original source @ItemDetailField.lua, lines 252-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetLayerByHandle]
ItemDetailField.GetLayerByHandle = function(self, targetHandle)
  local layerlevel = 0
  for level, handle in ipairs(self._handleStack) do
    if targetHandle == handle then
      layerlevel = level
      break
    end
  end
  return layerlevel
end

-- Original source @ItemDetailField.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetPopTipsHandle]
ItemDetailField.GetPopTipsHandle = function(self)
  return self._popTipsHandle
end

-- Original source @ItemDetailField.lua, lines 267-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetPopTipsHandle]
ItemDetailField.SetPopTipsHandle = function(self, handle)
  self._popTipsHandle = handle
  self:_OnPopUINumChanged()
end

-- Original source @ItemDetailField.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetSimpleBtnPanelHandle]
ItemDetailField.GetSimpleBtnPanelHandle = function(self)
  return self._simpleBtnPanel
end

-- Original source @ItemDetailField.lua, lines 276-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetSimpleBtnPanelHandle]
ItemDetailField.SetSimpleBtnPanelHandle = function(self, handle)
  self._simpleBtnPanel = handle
  self:_OnPopUINumChanged()
end

-- Original source @ItemDetailField.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetTransferItemBtnPanelHandle]
ItemDetailField.GetTransferItemBtnPanelHandle = function(self)
  return self._transferItemBtnListPanel
end

-- Original source @ItemDetailField.lua, lines 286-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetTransferItemBtnPanelHandle]
ItemDetailField.SetTransferItemBtnPanelHandle = function(self, handle)
  self._transferItemBtnListPanel = handle
end

-- Original source @ItemDetailField.lua, lines 291-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetNewTipsDirect]
ItemDetailField.GetNewTipsDirect = function(self)
  if self:GetPanelHandleNum() > 2 then
    return self._curNewTipsDirect or Module.ItemDetail.Config.ENewTipsAlignDirect.None
  elseif self:GetPanelHandleNum() == 2 then
    if self._handleStack[2]:GetUIIns() then
      return self._curNewTipsDirect or Module.ItemDetail.Config.ENewTipsAlignDirect.None
    else
      return Module.ItemDetail.Config.ENewTipsAlignDirect.None
    end
  else
    return Module.ItemDetail.Config.ENewTipsAlignDirect.None
  end
end

-- Original source @ItemDetailField.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetNewTipsDirect]
ItemDetailField.SetNewTipsDirect = function(self, direct)
  self._curNewTipsDirect = direct
end

-- Original source @ItemDetailField.lua, lines 309-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetDragInfo]
ItemDetailField.SetDragInfo = function(self, dragInfo)
  self._dragInfo = dragInfo
end

-- Original source @ItemDetailField.lua, lines 313-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetDragInfo]
ItemDetailField.GetDragInfo = function(self)
  return self._dragInfo
end

-- Original source @ItemDetailField.lua, lines 348-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetItemSplitPanelHandle]
ItemDetailField.SetItemSplitPanelHandle = function(self, handle)
  if self._itemSplitPanelHandle then
    Facade.UIManager:CloseUIByHandle(self._itemSplitPanelHandle)
  end
  self._itemSplitPanelHandle = handle
end

-- Original source @ItemDetailField.lua, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetItemSplitPanelHandle]
ItemDetailField.GetItemSplitPanelHandle = function(self)
  return self._itemSplitPanelHandle
end

-- Original source @ItemDetailField.lua, lines 359-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetItemSellPanelHandle]
ItemDetailField.SetItemSellPanelHandle = function(self, handle)
  if self._itemSellPanelHandle then
    Facade.UIManager:CloseUIByHandle(self._itemSellPanelHandle)
  end
  self._itemSellPanelHandle = handle
end

-- Original source @ItemDetailField.lua, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetItemSellPanelHandle]
ItemDetailField.GetItemSellPanelHandle = function(self)
  return self._itemSellPanelHandle
end

-- Original source @ItemDetailField.lua, lines 381-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetCacheSubUI]
ItemDetailField.GetCacheSubUI = function(self, uiId)
  local uiIns
  local uiList = self._cacheSubUIPool[uiId]
  if uiList and 0 < #uiList then
    uiIns = uiList[#uiList]
    table.remove(uiList)
    if not uiIns or isinvalid(uiIns) or uiIns.__cppinst == nil then
      logwarning("复用的itemDetail subUI失效", uiIns)
      return self:GetCacheSubUI(uiId)
    end
    if uiIns.Reset then
      uiIns:Reset()
    end
  end
  return uiIns
end

-- Original source @ItemDetailField.lua, lines 401-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:ReturnCacheSubUI]
ItemDetailField.ReturnCacheSubUI = function(self, uiId, uiIns)
  local uiList = self._cacheSubUIPool[uiId]
  if not uiList then
    uiList = {}
    self._cacheSubUIPool[uiId] = uiList
  end
  table.insert(uiList, uiIns)
end

-- Original source @ItemDetailField.lua, lines 411-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetCacheAdapterItem]
ItemDetailField.GetCacheAdapterItem = function(self, attachItemId, attachGid)
  local key = string.format("%d_%d", attachItemId, attachGid)
  local adapterItem = self._cacheItemBase[key]
  local isNew = false
  if not adapterItem then
    adapterItem = ItemBase:New(attachItemId, 1, attachGid)
    isNew = true
    self._cacheItemBase[key] = adapterItem
  end
  return adapterItem
end

-- Original source @ItemDetailField.lua, lines 424-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:ReturnItemDetailSubDetailHandle]
ItemDetailField.ReturnItemDetailSubDetailHandle = function(self, uiHandle)
  table.insert(self._itemDetailSubDetailHandlePool, uiHandle)
end

-- Original source @ItemDetailField.lua, lines 428-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:CloseAllItemDetailSubDetailHandle]
ItemDetailField.CloseAllItemDetailSubDetailHandle = function(self)
  for _, handle in pairs(self._itemDetailSubDetailHandlePool) do
    Facade.UIManager:CloseUIByHandle(handle)
  end
  self._itemDetailSubDetailHandlePool = {}
end

-- Original source @ItemDetailField.lua, lines 435-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:OnClearField]
ItemDetailField.OnClearField = function(self)
  self:CloseAllItemDetailHandle()
  self:_RemoveTimerCloseUIFlag()
end

-- Original source @ItemDetailField.lua, lines 441-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:OnDestroyField]
ItemDetailField.OnDestroyField = function(self)
end

-- Original source @ItemDetailField.lua, lines 444-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:CloseAllItemDetailHandle]
ItemDetailField.CloseAllItemDetailHandle = function(self)
  self._cacheSubUIPool = {}
  self._cacheItemBase = {}
end

-- Original source @ItemDetailField.lua, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:AddHandletoButton]
ItemDetailField.AddHandletoButton = function(self, widget, handle)
  self._buttonAndhandle[widget] = handle
end

-- Original source @ItemDetailField.lua, lines 456-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetHandlebyButton]
ItemDetailField.GetHandlebyButton = function(self, widget)
  local handle = self._buttonAndhandle[widget]
  return handle
end

-- Original source @ItemDetailField.lua, lines 460-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:DeleteHandle]
ItemDetailField.DeleteHandle = function(self, widget)
  self._buttonAndhandle[widget] = nil
end

-- Original source @ItemDetailField.lua, lines 464-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:_OnPopUINumChanged]
ItemDetailField.OnPopUINumChanged = function(self)
  if DFHD_LUA == 1 then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    local curOpenUINum = (self._popTipsHandle and 1 or 0) + (self._handleStack and #self._handleStack or 0) + (self._simpleBtnPanel and 1 or 0)
    if 0 < curOpenUINum then
      if not self._hActionEsc then
        self._hActionEsc = inputMonitor:AddDisplayActionBinding("Back", EInputEvent.IE_Pressed, ItemDetailLogic.CloseLastPopUI, nil, EDisplayInputActionPriority.UI_Pop)
      end
    elseif self._hActionEsc then
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._hActionEsc)
      self._hActionEsc = nil
    end
  end
end

-- Original source @ItemDetailField.lua, lines 488-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:AddLootingUiIns]
ItemDetailField.AddLootingUiIns = function(self, uiIns, bLooting)
  self._lootingUiIns = uiIns
  self._bLooting = bLooting
end

-- Original source @ItemDetailField.lua, lines 492-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:RemoveLootingUiIns]
ItemDetailField.RemoveLootingUiIns = function(self)
  self._lootingUiIns = nil
  self._bLooting = nil
end

-- Original source @ItemDetailField.lua, lines 497-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetSafeHouseScene]
ItemDetailField.SetSafeHouseScene = function(self, scene)
  self._wtSafeHouseScene = scene
end

-- Original source @ItemDetailField.lua, lines 501-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetSafeHouseScene]
ItemDetailField.GetSafeHouseScene = function(self)
  return self._wtSafeHouseScene
end

-- Original source @ItemDetailField.lua, lines 505-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetPrizePop]
ItemDetailField.SetPrizePop = function(self, bShow)
  self.bShowPrizePop = bShow
end

-- Original source @ItemDetailField.lua, lines 509-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetPrizePopStatus]
ItemDetailField.GetPrizePopStatus = function(self)
  return self.bShowPrizePop
end

-- Original source @ItemDetailField.lua, lines 513-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetBlindBoxCallBack]
ItemDetailField.SetBlindBoxCallBack = function(self, callbackfunc)
  self._blindBoxCallback = callbackfunc
end

-- Original source @ItemDetailField.lua, lines 517-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetBlindBoxCallBack]
ItemDetailField.GetBlindBoxCallBack = function(self)
  return self._blindBoxCallback
end

-- Original source @ItemDetailField.lua, lines 522-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetWeaponSkinPanelHandle]
ItemDetailField.SetWeaponSkinPanelHandle = function(self, handle)
  self._weaponSkinPanelHandle = handle
end

-- Original source @ItemDetailField.lua, lines 526-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetWeaponSkinPanelHandle]
ItemDetailField.GetWeaponSkinPanelHandle = function(self, handle)
  return self._weaponSkinPanelHandle
end

-- Original source @ItemDetailField.lua, lines 530-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:AddPopCount]
ItemDetailField.AddPopCount = function(self)
  self._popCount = self._popCount + 1
end

-- Original source @ItemDetailField.lua, lines 534-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SubPopCount]
ItemDetailField.SubPopCount = function(self)
  self._popCount = self._popCount - 1
  return self._popCount
end

-- Original source @ItemDetailField.lua, lines 539-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetPopCount]
ItemDetailField.GetPopCount = function(self)
  return self._popCount
end

-- Original source @ItemDetailField.lua, lines 543-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetWeapon2ProcessClose]
ItemDetailField.SetWeapon2ProcessClose = function(self, bClose)
  self._weapon2ProcessCloseFlag = bClose
end

-- Original source @ItemDetailField.lua, lines 547-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetWeapon2ProcessClose]
ItemDetailField.GetWeapon2ProcessClose = function(self, bClose)
  return self._weapon2ProcessCloseFlag
end

-- Original source @ItemDetailField.lua, lines 551-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetCacheItemStruct]
ItemDetailField.SetCacheItemStruct = function(self, ItemStruct)
  self._cacheItemStruct[1] = ItemStruct
end

-- Original source @ItemDetailField.lua, lines 555-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:ClearCacheItemStruct]
ItemDetailField.ClearCacheItemStruct = function(self)
  self._cacheItemStruct[1] = nil
end

-- Original source @ItemDetailField.lua, lines 559-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetCacheItemStruct]
ItemDetailField.GetCacheItemStruct = function(self)
  return self._cacheItemStruct[1]
end

-- Original source @ItemDetailField.lua, lines 563-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetOpenFoldItemDetailByBtnFlag]
ItemDetailField.SetOpenFoldItemDetailByBtnFlag = function(self, bOpenFoldItemDetailByBtn)
  self.bOpenFoldItemDetailByBtn = bOpenFoldItemDetailByBtn
end

-- Original source @ItemDetailField.lua, lines 567-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetOpenFoldItemDetailByBtnFlag]
ItemDetailField.GetOpenFoldItemDetailByBtnFlag = function(self)
  return self.bOpenFoldItemDetailByBtn
end

-- Original source @ItemDetailField.lua, lines 571-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetCloseInfo]
ItemDetailField.SetCloseInfo = function(self, item)
  self._panelCloseInfo.serverTimestamp = TimeUtil.GetCurrentTimeMillis()
  self._panelCloseInfo.item = item
end

-- Original source @ItemDetailField.lua, lines 577-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:SetCacheItemDetailParams]
ItemDetailField.SetCacheItemDetailParams = function(self, itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, fPanelLoadCallback, layerLevel, bCanDrag, closeCallback, transBtnList, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  self._cacheItemDetailParams.itemStruct = itemStruct
  self._cacheItemDetailParams.parentWidget = parentWidget
  self._cacheItemDetailParams.bFastEquippable = bFastEquippable
  self._cacheItemDetailParams.bShowBtn = bShowBtn
  self._cacheItemDetailParams.btnTypeList = btnTypeList
  self._cacheItemDetailParams.btnNavId = btnNavId
  self._cacheItemDetailParams.fPanelLoadCallback = fPanelLoadCallback
  self._cacheItemDetailParams.layerLevel = layerLevel
  self._cacheItemDetailParams.bCanDrag = bCanDrag
  self._cacheItemDetailParams.closeCallback = closeCallback
  self._cacheItemDetailParams.transBtnList = transBtnList
  self._cacheItemDetailParams.bNeedHideUnequipBulletBtn = bNeedHideUnequipBulletBtn
  self._cacheItemDetailParams.bOpenFoldDetail = bOpenFoldDetail
  self._cacheItemDetailParams.bOnCommonPop = bOnCommonPop
end

-- Original source @ItemDetailField.lua, lines 594-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.ItemDetailField][string:GetCacheItemDetailParams]
ItemDetailField.GetCacheItemDetailParams = function(self)
  return self._cacheItemDetailParams
end

return ItemDetailField
