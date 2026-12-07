-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage
-- Debug sources: @SafeBoxSkinDetailPage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeBoxSkinDetailPage = {}

-- Original source @SafeBoxSkinDetailPage.lua, lines 11-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:Ctor]
SafeBoxSkinDetailPage.Ctor = function(self)
  self._BtnPanelBox = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._BtnPanelBox:Collapsed()
  self._wtShowPresetHint = self:Wnd("wtShowPresetHint", UIWidgetBase)
  self._wtShowPresetHint:Collapsed()
  self._wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", UIWidgetBase)
  if self._wtKeyIconBox then
    self._wtKeyIconBox:Collapsed()
  end
  self._wtShowPresetPartsCheckBox = self:Wnd("wtShowPresetPartsCheckBox", UIWidgetBase)
  self._wtShowPresetPartsCheckBox:Collapsed()
  self._wtItemDetailView = self:Wnd("wtItemDetailView", ItemDetailViewEquip)
  self._wtItemDetailView:SetWeaponDetailIsHideBtn(true)
  self._wtItemDetailView:SetShowWeaponDetailCheckBox(false)
  Module.CommonBar:RegStackUITopBarCurrencyTypeList(self, {})
  Module.CommonBar:RegStackUITopBarTitle(self, Module.Collection.Config.Loc.WeaponSkinDetail)
  if IsHD() then
    self._RotationVec = FVector2D(0, 0)
    self._WeaponRotationZoom = 600
  end
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:OnInitExtraData]
SafeBoxSkinDetailPage.OnInitExtraData = function(self, item)
  self._item = item
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 45-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:OnShow]
SafeBoxSkinDetailPage.OnShow = function(self)
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 50-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:OnHide]
SafeBoxSkinDetailPage.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:_EnableInput(false)
  if isvalid(self._displayCtrlActor) then
    self._displayCtrlActor.OnTouchRepeatSignature:Remove(self._OnRotateModel, self)
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetEnableTrans", true)
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 59-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:OnShowBegin]
SafeBoxSkinDetailPage.OnShowBegin = function(self)
  self:_OnRefreshItemDetail()
  self:_AddListeners()
  local safeBoxSkinConfig = ItemHelperTool.FindSafeBoxSkinByID(self._item.id)
  if safeBoxSkinConfig and not string.isempty(safeBoxSkinConfig.VideosPath) then
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "ViewAction",
      func = self._EnterPreviewPanel,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList)
  end
  self._displayCtrlActor = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.HallMall)
  if isvalid(self._displayCtrlActor) then
    self._displayCtrlActor.OnTouchRepeatSignature:Add(self._OnRotateModel, self)
  end
  self:_EnableInput(true)
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:_AddListeners]
SafeBoxSkinDetailPage.AddListeners = function(self)
  self:AddLuaEvent(LuaGlobalEvents.evtSceneLoaded, self.OnSceneSubLevelLoaded, self)
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:_OnRefreshItemDetail]
SafeBoxSkinDetailPage.OnRefreshItemDetail = function(self)
  self._wtItemDetailView:UpdateItem(self._item)
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 102-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:OnSceneSubLevelLoaded]
SafeBoxSkinDetailPage.OnSceneSubLevelLoaded = function(self, curSubStageType)
  if curSubStageType ~= ESubStage.HallMall then
    return
  end
  self:_OnRefreshModel(curSubStageType, self._item)
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 109-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:_OnRefreshModel]
SafeBoxSkinDetailPage.OnRefreshModel = function(self, curSubStageType, item)
  if not curSubStageType or curSubStageType == ESubStage.HallMall then
    Facade.HallSceneManager:SetDisplayBackground(1, false)
    if isvalid(item) then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetItemCenterPointAdjustment", true)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetEnableTrans", false)
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayType", "SafeBox")
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayItem", self._item.id)
      Facade.HallSceneManager:SetBackgroundScale("WeaponShowBG")
      Facade.HallSceneManager:SetDisplayBackground(self._item.id, false)
    end
  end
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:_EnterPreviewPanel]
SafeBoxSkinDetailPage.EnterPreviewPanel = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxSkinVideoPanel, nil, nil, self._item)
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 132-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:_EnableInput]
SafeBoxSkinDetailPage.EnableInput = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if self._RotationX == nil then
      self._RotationX = self:AddAxisInputActionBinding("Common_Right_X", self._WeaponRotationX, self, EDisplayInputActionPriority.UI_Stack)
    end
    if self._RotationY == nil then
      self._RotationY = self:AddAxisInputActionBinding("Common_Right_Y", self._WeaponRotationY, self, EDisplayInputActionPriority.UI_Stack)
    end
  else
    if self._RotationX then
      self:RemoveInputActionBinding(self._RotationX)
      self._RotationX = nil
    end
    if self._RotationY then
      self:RemoveInputActionBinding(self._RotationY)
      self._RotationY = nil
    end
  end
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 158-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:_WeaponRotationX]
SafeBoxSkinDetailPage.WeaponRotationX = function(self, value)
  if not IsHD() then
    return
  end
  self._RotationVec.X = value * -1 * self._WeaponRotationZoom * LuaTickController:Get():GetDeltaTime()
  if isvalid(self._displayCtrlActor) then
    self._displayCtrlActor:HandleRotationByGamepad(self._RotationVec)
  end
end

-- Original source @SafeBoxSkinDetailPage.lua, lines 169-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxSkinDetailPage][string:_WeaponRotationY]
SafeBoxSkinDetailPage.WeaponRotationY = function(self, value)
  if not IsHD() then
    return
  end
  self._RotationVec.Y = value * -1 * self._WeaponRotationZoom * LuaTickController:Get():GetDeltaTime()
  if isvalid(self._displayCtrlActor) then
    self._displayCtrlActor:HandleRotationByGamepad(self._RotationVec)
  end
end

return SafeBoxSkinDetailPage
