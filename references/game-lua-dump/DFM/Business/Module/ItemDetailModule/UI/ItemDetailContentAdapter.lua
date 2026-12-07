-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter
-- Debug sources: @ItemDetailContentAdapter.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentAdapter = {}

-- Original source @ItemDetailContentAdapter.lua, lines 17-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:Ctor]
ItemDetailContentAdapter.Ctor = function(self)
  self._itemInfo = nil
  self._wtAccessoryTypeText = self:Wnd("wAccessoryTypeText", UITextBlock)
  self._wtFastEquipItem = self:Wnd("wFastEquipItem", UIWidgetBase)
  self._wtFastEquipText = self:Wnd("wFastEquipText", UITextBlock)
  self._wtListContent = self:Wnd("WBP_ItemDetailContent_ListContent_170", UIWidgetBase)
  self._wtAdapterBufferWrapBox = self:Wnd("wAdapterBufferWrapBox", UIScrollBox)
  self._wtFinetuneWBP = self:Wnd("WBP_ItemDetailContent_ListContent", UIWidgetBase)
  self._wtFinetuneBufferBox = self:Wnd("wAdapterBufferWrapBox_1", UIScrollBox)
  self._bCanDragAdapter = false
  self._bAdapterCanFastUnequip = false
  self._bAdapterTipsShowBtton = false
  self._bOnPoorWeapon = false
  self._allAdapter = {}
  self._questID = 0
end

-- Original source @ItemDetailContentAdapter.lua, lines 45-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:Reset]
ItemDetailContentAdapter.Reset = function(self)
  local itemDetailField = Module.ItemDetail.Field
  self._bCanDragAdapter = false
  self._bAdapterCanFastUnequip = false
  self._bAdapterTipsShowBtton = false
  self._bOnPoorWeapon = false
  self._allAdapter = {}
end

-- Original source @ItemDetailContentAdapter.lua, lines 59-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_Reset]
ItemDetailContentAdapter.Reset__L59_65 = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtAdapterBufferWrapBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtFinetuneBufferBox)
  if self._questID > 100 then
    self._questID = 0
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 68-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:SetItem]
ItemDetailContentAdapter.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  if exArgs then
    if exArgs.bCanDragAdapter then
      self._bCanDragAdapter = exArgs.bCanDragAdapter
    end
    if exArgs.bAdapterCanFastUnequip then
      self._bAdapterCanFastUnequip = exArgs.bAdapterCanFastUnequip
    end
    if exArgs.bAdapterTipsShowBtton then
      self._bAdapterTipsShowBtton = exArgs.bAdapterTipsShowBtton
    end
  end
  self:_Reset()
  self:_SetAdapterDetail()
  self:_InternaUpdateFinetuneBuffs()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  self._wtFastEquipItem:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @ItemDetailContentAdapter.lua, lines 92-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_SetAdapterDetail]
ItemDetailContentAdapter.SetAdapterDetail = function(self)
  local itemDetailField = Module.ItemDetail.Field
  local adapterFeature = self._itemInfo:GetFeature(EFeatureType.Adapter)
  self._wtAccessoryTypeText:SetText(ItemConfig.MapAdapterType2Name[self._itemInfo.itemSubType] or "nil")
  if not adapterFeature then
    logwarning("[ItemDetailContentAdapter] _SetAdapterDetail: adapterFeature is nil, skip refresh. itemId=", self._itemInfo and self._itemInfo.id, " gid=", self._itemInfo and self._itemInfo.gid, " itemSubType=", self._itemInfo and self._itemInfo.itemSubType)
    self._wtFastEquipItem:SetVisibility(ESlateVisibility.Collapsed)
    self._wtAdapterBufferWrapBox:SetVisibility(ESlateVisibility.Collapsed)
    self._wtListContent:Collapsed()
    return
  end
  if adapterFeature.bCanFastEquip then
    self._wtFastEquipItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtFastEquipText:SetText(ItemDetailConfig.Loc.fastEquipTitle)
  else
    self._wtFastEquipItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtFastEquipText:SetText(ItemDetailConfig.Loc.notFastEquipTitle)
  end
  local outInfo = WeaponHelperTool.GetProsAndConsByPartsIdType4(self._itemInfo.id)
  local buffInfo = outInfo.buffInfo
  local debuffInfo = outInfo.debuffInfo
  self._wtAdapterBufferWrapBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtListContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if buffInfo and debuffInfo and #buffInfo == 0 and #debuffInfo == 0 then
    self._wtListContent:Collapsed()
    return
  end
  for _, info in ipairs(buffInfo or {}) do
    Facade.UIManager:AddSubUI(self, UIName2ID.CommonBuffDesc, self._wtAdapterBufferWrapBox, nil, info.txt, true, info.num)
  end
  for _, info in ipairs(debuffInfo or {}) do
    Facade.UIManager:AddSubUI(self, UIName2ID.CommonBuffDesc, self._wtAdapterBufferWrapBox, nil, info.txt, false, info.num)
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 225-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_InternaUpdateFinetuneBuffs]
ItemDetailContentAdapter.InternaUpdateFinetuneBuffs = function(self)
  local buffInfo = {}
  local debuffInfo = {}
  self._wtFinetuneWBP:Collapsed()

  local function callback(CacheFinetuneData, questID)
    if self._questID ~= questID then
      logerror("ItemDetailContentAdapter:_InternaUpdateFinetuneBuffs() self._questID ~= questID! self._questID: ", self._questID, ", questID: ", questID)
      return
    end
    local text = ""
    for _, data in pairs(CacheFinetuneData) do
      if data.Vaule >= 0 then
        text = Module.ItemDetail.Config.Loc.TuneBuffText
      else
        text = Module.ItemDetail.Config.Loc.TuneBuffText2
      end
      local StrVaule = string.format("%.2f", data.Vaule)
      StrVaule = string.gsub(StrVaule, "%.0+$", "")
      if data.IsDebuff then
        table.insert(debuffInfo, {
          txt = StringUtil.SequentialFormat(text, StrVaule, data.AttributeName),
          num = data.num
        })
      else
        table.insert(buffInfo, {
          txt = StringUtil.SequentialFormat(text, StrVaule, data.AttributeName),
          num = data.num
        })
      end
    end
    if 0 < #buffInfo or 0 < #debuffInfo then
      self._wtFinetuneWBP:HitTestInvisible()
    else
      return
    end
    for _, info in ipairs(buffInfo) do
      Facade.UIManager:AddSubUI(self, UIName2ID.CommonBuffDesc2, self._wtFinetuneBufferBox, nil, info.txt, true, info.num)
    end
    for _, info in ipairs(debuffInfo) do
      Facade.UIManager:AddSubUI(self, UIName2ID.CommonBuffDesc2, self._wtFinetuneBufferBox, nil, info.txt, false, info.num)
    end
    buffInfo = {}
    debuffInfo = {}
  end

  if self._itemInfo.rootItem and self._itemInfo.socketGUID then
    self._questID = self._questID + 1
    GunsmithFinetuneLogic.GetFinetuneData(self._itemInfo.rootItem:GetRawDescObj(), self._itemInfo.socketGUID, callback, nil, self._questID)
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 273-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_AfterLoadSubUI]
ItemDetailContentAdapter.AfterLoadSubUI = function(self)
  for _, delayFuncInfo in ipairs(self._funcAfterContentFinish) do
    delayFuncInfo.func(self, unpack(delayFuncInfo.args))
  end
  self._funcAfterContentFinish = {}
end

-- Original source @ItemDetailContentAdapter.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:SetAdapterDragState]
ItemDetailContentAdapter.SetAdapterDragState = function(self, bCanDrag)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterDragState, {bCanDrag})
end

-- Original source @ItemDetailContentAdapter.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:SetAdapterTipsShowButtonState]
ItemDetailContentAdapter.SetAdapterTipsShowButtonState = function(self, bTipsShowBtton)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterTipsShowButtonState, {bTipsShowBtton})
end

-- Original source @ItemDetailContentAdapter.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:SetAdapterFastUnequipState]
ItemDetailContentAdapter.SetAdapterFastUnequipState = function(self, bCanFastUnequip)
  self:_TryCallSelfWaitLoadFunc(self._SetAdapterFastUnequipState, {bCanFastUnequip})
end

-- Original source @ItemDetailContentAdapter.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:SetOnPoorWeaponState]
ItemDetailContentAdapter.SetOnPoorWeaponState = function(self, bOnPoorWeapon)
  self:_TryCallSelfWaitLoadFunc(self._SetOnPoorWeaponState, {bOnPoorWeapon})
end

-- Original source @ItemDetailContentAdapter.lua, lines 296-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_SetAdapterDragState]
ItemDetailContentAdapter.SetAdapterDragState__L296_301 = function(self, bCanDrag)
  self._bCanDragAdapter = bCanDrag
  for _, itemIns in ipairs(self._allAdapter) do
    itemIns:SetDragState(self._bCanDragAdapter)
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 303-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_SetAdapterTipsShowButtonState]
ItemDetailContentAdapter.SetAdapterTipsShowButtonState__L303_308 = function(self, bTipsShowBtton)
  self._bAdapterTipsShowBtton = bTipsShowBtton
  for _, itemIns in ipairs(self._allAdapter) do
    itemIns:SetTipsShowButtonState(self._bAdapterTipsShowBtton)
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 310-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_SetAdapterFastUnequipState]
ItemDetailContentAdapter.SetAdapterFastUnequipState__L310_315 = function(self, bCanFastUnequip)
  self._bAdapterCanFastUnequip = bCanFastUnequip
  for _, itemIns in ipairs(self._allAdapter) do
    itemIns:SetFastUnequipState(self._bAdapterCanFastUnequip)
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 317-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_SetOnPoorWeaponState]
ItemDetailContentAdapter.SetOnPoorWeaponState__L317_322 = function(self, bOnPoorWeapon)
  self._bOnPoorWeapon = bOnPoorWeapon
  for _, itemIns in ipairs(self._allAdapter) do
    itemIns:SetOnPoorWeapon(self._bOnPoorWeapon)
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 324-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:OnBtnFastEquipTipsClicked]
ItemDetailContentAdapter.OnBtnFastEquipTipsClicked = function(self)
  local adapterFeature = self._itemInfo and self._itemInfo:GetFeature(EFeatureType.Adapter)
  if not adapterFeature then
    logwarning("[ItemDetailContentAdapter] OnBtnFastEquipTipsClicked: adapterFeature is nil, skip. itemId=", self._itemInfo and self._itemInfo.id)
    return
  end
  Module.ItemDetail:OpenFastEquipTips(adapterFeature.bCanFastEquip, self._wtFastEquipCheckBox, self._wtFastEquipItem, 40)
end

-- Original source @ItemDetailContentAdapter.lua, lines 335-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:HideAllTipsBtn]
ItemDetailContentAdapter.HideAllTipsBtn = function(self)
  self:_TryCallSelfWaitLoadFunc(self._HideAllTipsBtn, {})
end

-- Original source @ItemDetailContentAdapter.lua, lines 339-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:_HideAllTipsBtn]
ItemDetailContentAdapter.HideAllTipsBtn__L339_344 = function(self)
  for _, itemIns in ipairs(self._allAdapter) do
    itemIns:SetCanClick(false)
  end
end

-- Original source @ItemDetailContentAdapter.lua, lines 346-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAdapter][string:OnClose]
ItemDetailContentAdapter.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtAdapterBufferWrapBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtFinetuneBufferBox)
end

return ItemDetailContentAdapter
