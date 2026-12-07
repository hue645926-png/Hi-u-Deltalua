-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Preset.PresetChooseView
-- Debug source: @PresetChooseView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Preset/PresetChooseView.lua
-- Native chunk: module_bytecode/000245_PresetChooseView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local PresetChooseView = ui("PresetChooseView")
local PresetSvr = Server.PresetServer
local ArmedForceConfig = Module.ArmedForce.Config
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local LogAnalysisTool = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.LogAnalysisTool")
local EquipmentSlotItemView = require("DFM.Business.Module.ArmedForceModule.UI.Container.EquipmentSlotItemView")
local EquipmentBagPreview = require("DFM.Business.Module.ArmedForceModule.UI.Preset.EquipmentBagPreview")
require("DFM.Business.DataStruct.EquipmentStruct.PresetStruct")

function PresetChooseView:Ctor()
  self.bInCurrentEquipSet = false
  self.bInit = true
  self._thirdIndex = 0
  self._wtNormalEquipmentRoot = self:Wnd("NormalEquipmentRoot", UIWidgetBase)
  local presetSlotViews = self._wtNormalEquipmentRoot:MultiWnd("F_EC_Element_UnEquipBtn_", EquipmentSlotItemView)
  self._mapSlotType2View = {}
  for _, slotView in ipairs(presetSlotViews) do
    self._mapSlotType2View[slotView.Bp_SlotType] = slotView
    slotView:InitSlot(slotView.Bp_SlotType, ESlotGroup.Preset)
  end
  self._wtEquipBagPreview = self:Wnd("wtEquipBagPreview", EquipmentBagPreview)
  self._wtTbPresetName = self:Wnd("CommonInputBox", UIWidgetBase):Wnd("PresetName", UITextBlock)
  self._wtTbPresetName:HitTestInvisible()
  self._wtBtnCustomRename = self:Wnd("CommonInputBox", UIWidgetBase):Wnd("CustomRenameBtn", UIButton)
  self._wtBtnCustomRename:Event("OnClicked", self.OnCustomRenameBtnClicked, self)
  self._wtWsSaveOrUse = self:Wnd("WidgetSwitcher_preset", UIWidgetSwitcher)
  self._wtWsEditOrPage = self:Wnd("WidgetSwitcher_edit", UIWidgetSwitcher)
  self._wtLackItemTip = self:Wnd("LackItemTip", UIWidgetBase)
  self._wtQuickBuyTip = self:Wnd("WBP_SellFilterOption", UIWidgetBase)
  self._wtCheckBoxQuickBuy = self._wtQuickBuyTip:Wnd("OptionCheckbox", UICheckBox)
  self._wtCheckBoxQuickBuy:Event("OnCheckStateChanged", self.OnQuickBuyStateChanged, self)
  self._wtBtnApplyPreset = self:Wnd("ApplyPresetBtn", UIButton)
  self._wtBtnApplyPreset:Event("OnClicked", self.OnApplyPresetBtnClick, self)
  self._wtBtnSavePreset = self:Wnd("SavePresetBtn", UIButton)
  self._wtBtnSavePreset:Event("OnClicked", self.OnSavePresetBtnClick, self)
  self._wtBtnEdit = self:Wnd("CommonEditBtn", UIButton)
  self._wtBtnEdit:Event("OnClicked", self.OnEditBtnClick, self)
  self._wtHbTotalPrice = self:Wnd("Hb_TotalPrice", UIWidgetBase)
  self:AddLuaEvent(ArmedForceConfig.evtRenameWindowClosed, self.OnRenameWindowClosed, self)
  self:AddLuaEvent(ArmedForceConfig.evtBuyLackItemWindowClosed, self.OnBuyLackItemWindowClosed, self)
  self:AddLuaEvent(ArmedForceConfig.evtChosenPresetIdChanged, self.OnChosenPresetIdChanged, self)
end

function PresetChooseView:OnInitExtraData()
  PresetSvr:InitFakePresetItems()
end

function PresetChooseView:OnOpen()
  self:AddLuaEvent(Server.PresetServer.Events.evtPresetSyncUpdate, self.OnPresetUpdateCallback, self)
  if self._wtCheckBoxQuickBuy then
    self._wtCheckBoxQuickBuy:SetIsChecked(PresetSvr:GetIsQuickBuy(), false)
  end
  if self.bInit then
    self.bInit = false
    self:InitPresetTab()
  elseif not self.bInCurrentEquipSet then
    self:RefreshPresetView()
  else
    self:RefreshCurrentEquipView()
  end
end

function PresetChooseView:OnCloseBtnClick()
  if Server.InventoryServer:GetEditMode() == EEditMode.Preset then
    Server.InventoryServer:SetEditMode(EEditMode.Normal)
  end
end

function PresetChooseView:OnSavePresetBtnClick()
  local OnCloseCallback = SafeCallBack(function(self)
    self:InitPresetTab()
    self:SelfHitTestInvisible()
    self:RemoveLuaEvent(self._wtSaveCurrentView.OnSaveCurrentViewClose)
  end, self)
  local OnLoadFin = SafeCallBack(function(self, uiIns)
    self:Collapsed()
    self._wtSaveCurrentView = uiIns
    self:AddLuaEvent(self._wtSaveCurrentView.OnSaveCurrentViewClose, OnCloseCallback)
  end, self)
  Module.ArmedForce:ShowSaveToPresetPanel(OnLoadFin)
end

function PresetChooseView:OnCustomRenameBtnClicked()
  self:Collapsed()
  local curPresetId = Module.ArmedForce.Field:GetCurChosenPresetId()
  Module.ArmedForce:ShowPresetRenamePanel(curPresetId)
end

function PresetChooseView:OnQuickBuyStateChanged(bIsChecked)
  PresetSvr:SetIsQuickBuy(bIsChecked)
end

function PresetChooseView:OnApplyPresetBtnClick()
  local curPresetId = Module.ArmedForce.Field:GetCurChosenPresetId()
  local preset = PresetSvr:GetPresetById(curPresetId)
  local lackItems = preset:GetLackItems()
  if lackItems and 0 < #lackItems then
    if not PresetSvr:GetIsQuickBuy() then
      Module.ArmedForce:ShowBuyPresetItemPanel(preset)
    else
      PresetSvr:ApplyPreset(preset, lackItems)
    end
  else
    PresetSvr:ApplyPreset(preset, {})
  end
end

function PresetChooseView:OnEditBtnClick()
  Server.InventoryServer:SetEditMode(EEditMode.Preset)
end

function PresetChooseView:OnPresetUpdateCallback(presetId)
  self:OnRenameWindowClosed(presetId)
end

function PresetChooseView:OnRenameWindowClosed(presetId)
  self:SelfHitTestInvisible()
  for _, customSubTab in ipairs(self._wtSubTabs[2]) do
    if customSubTab.presetId == presetId then
      local Preset = PresetSvr:GetPresetById(presetId)
      customSubTab:InitTabBtn(Preset.presetName)
    end
  end
  self:RefreshPresetView()
end

function PresetChooseView:OnBuyLackItemWindowClosed(result)
  if result then
    Facade.UIManager:CloseUI(self)
  else
    self:SelfHitTestInvisible()
  end
end

function PresetChooseView:InitPresetTab()
  self._wtMainTabs = {}
  self._wtSubTabs = {
    {},
    {},
    {}
  }
  self._wtMainTabCurrentPreset = self:Wnd("FilterTab1", CommonMainTab)
  self._wtMainTabCustomPreset = self:Wnd("FilterTab2", CommonMainTab)
  self._wtMainTabSystemPreset = self:Wnd("FilterTab3", CommonMainTab)
  self._wtMainTabs = {
    self._wtMainTabCurrentPreset,
    self._wtMainTabCustomPreset,
    self._wtMainTabSystemPreset
  }
  self._wtCustomPresetSlot = self:Wnd("CustomPresetSlot", UIWidgetBase)
  self._wtSystemPresetSlot = self:Wnd("SystemPresetSlot", UIWidgetBase)
  Facade.UIManager:ClearSubUIByParent(self, self._wtCustomPresetSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSystemPresetSlot)
  self._mapCustomIndex2PresetId = {}
  self._mapSystemIndex2PresetId = {}
  local subTabPadding = FMargin(20, 0, 0, 0)
  local tempMapping = {}
  local presetIdArray = {}
  for id, Preset in pairs(PresetSvr:GetPlayerPresets()) do
    table.insert(presetIdArray, id)
  end
  table.sort(presetIdArray, function(a, b)
    return a < b
  end)
  for _, id in ipairs(presetIdArray) do
    local preset = PresetSvr:GetPresetById(id)
    if not preset.bIsLocked then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CommonSubTab, self._wtCustomPresetSlot)
      local newTabBtn = getfromweak(weakUIIns)
      newTabBtn:InitTabBtn(preset.presetName)
      newTabBtn:SetTextPadding(subTabPadding)
      newTabBtn.presetId = id
      table.insert(self._wtSubTabs[2], newTabBtn)
      table.insert(self._mapCustomIndex2PresetId, id)
    elseif tempMapping[preset.presetStyle] then
      table.insert(tempMapping[preset.presetStyle], id)
    else
      tempMapping[preset.presetStyle] = {id}
    end
  end
  for presetStyle, PresetIds in pairs(tempMapping) do
    local presetName = PresetSvr:GetPresetById(PresetIds[1]).presetName
    local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CommonSubTab, self._wtSystemPresetSlot)
    local newTabBtn = getfromweak(weakUIIns)
    newTabBtn:InitTabBtn(presetName)
    newTabBtn:SetTextPadding(subTabPadding)
    table.insert(self._wtSubTabs[3], newTabBtn)
    table.insert(self._mapSystemIndex2PresetId, PresetIds)
  end
  local preEditPresetId = Module.ArmedForce.Field:GetCurChosenPresetId()
  local jumpStartIndex, jumpSubIdx
  if preEditPresetId ~= nil then
    jumpStartIndex = 2
    jumpSubIdx = table.indexof(self._mapCustomIndex2PresetId, preEditPresetId)
  end
  local tabComponentParams = {
    mainTabList = self._wtMainTabs,
    subTabList = self._wtSubTabs,
    tabStartIndex = jumpStartIndex or 3,
    tabSubStartIndex = jumpSubIdx or 1,
    fMainTabCallback = self.OnTabClicked,
    fSubTabCallback = self.OnTabClicked,
    caller = self,
    bAllowClickOnSameTab = false
  }
  self._wtTabComponent = Module.CommonWidget:CreateTabComponent(tabComponentParams)
end

function PresetChooseView:OnFilterTabClicked()
end

function PresetChooseView:OnTabClicked(mainIndex, subIndex, component)
  local curPresetId
  self._wtThirdSelectionNum = 0
  if mainIndex == 1 then
    self.bInCurrentEquipSet = true
    self._wtSystemPresetSlot:Collapsed()
    self._wtCustomPresetSlot:Collapsed()
    self._wtBtnEdit:Collapsed()
  elseif mainIndex == 2 then
    self._thirdIndex = 0
    curPresetId = self._mapCustomIndex2PresetId[subIndex]
    self._wtSystemPresetSlot:Collapsed()
    self._wtCustomPresetSlot:SelfHitTestInvisible()
    self._wtBtnEdit:Visible()
    self.bInCurrentEquipSet = false
  else
    self._thirdIndex = 1
    self._wtThirdSelectionNum = #self._mapSystemIndex2PresetId[subIndex]
    curPresetId = self._mapSystemIndex2PresetId[subIndex][self._thirdIndex]
    self._wtSystemPresetSlot:SelfHitTestInvisible()
    self._wtCustomPresetSlot:Collapsed()
    self._wtBtnEdit:Collapsed()
    self.bInCurrentEquipSet = false
  end
  Module.ArmedForce.Field:SetCurChosenPresetId(curPresetId)
end

function PresetChooseView:OnChosenPresetIdChanged(curChosenPresetId)
  if not self.bInCurrentEquipSet then
    if curChosenPresetId then
      self:RefreshPresetView()
    end
  else
    self:RefreshCurrentEquipView()
  end
end

function PresetChooseView:OnSelectionNumChanged(cur, min, max)
  self._thirdIndex = cur
  self:RefreshPresetView()
end

function PresetChooseView:RefreshPresetView()
  loginfo("PresetChooseView RefreshPresetView")
  local curPresetId = Module.ArmedForce.Field:GetCurChosenPresetId()
  local preset = PresetSvr:LoadPresetById(curPresetId)
  if preset then
    self._wtWsEditOrPage:SelfHitTestInvisible()
    self._wtWsSaveOrUse:SetActiveWidgetIndex(1)
    if not preset.bIsLocked then
      self._wtBtnCustomRename:Visible()
      self._wtTbPresetName:SetText(preset.presetName)
      self._wtWsEditOrPage:SetActiveWidgetIndex(0)
    else
      self._wtBtnCustomRename:Collapsed()
      self._wtWsEditOrPage:SetActiveWidgetIndex(1)
    end
    local lackItems = preset:GetLackItems()
    if lackItems and 0 < #lackItems then
      self._wtLackItemTip:SelfHitTestInvisible()
      self._wtQuickBuyTip:SelfHitTestInvisible()
    else
      self._wtLackItemTip:Collapsed()
      self._wtQuickBuyTip:Collapsed()
    end
    local slot
    for _, slotType in pairs(EActualSlotType) do
      if ItemHelperTool.IsPresetSlotType(slotType) then
        slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
        local slotView = self._mapSlotType2View[slotType]
        if slotView then
          slotView:SetSlotGroup(ESlotGroup.Preset)
          slotView:SetCppValue("bHandleDrag", false)
          slotView:SetCppValue("bHandleDrop", false)
          slotView:SetCppValue("bHandleDoubleClick", false)
          do
            local item = slot:GetEquipItem()
            if item then
              function slotView.OnClicked()
                self:OnPresetItemClick(item, slotView)
              end
            else
              function slotView.OnClicked()
                self:OnPresetSlotClick(slotView)
              end
            end
          end
        end
      end
    end
  else
    self._wtWsEditOrPage:Collapsed()
  end
  self._wtEquipBagPreview:InitMiniContainersPreview(ESlotGroup.Preset)
  self:_CalcTotalPrice(ESlotGroup.Preset)
end

function PresetChooseView:_CalcTotalPrice(slotGroupId)
  self._curPriceValues = {}
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      local slot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
      local slotView = self._mapSlotType2View[slotType]
      if slotView then
        local item = slot:GetEquipItem()
        if item then
          local price, currencyClientType, currencyId = Server.ShopServer:GetShopBuyPriceByItem(item)
          local shopItem = Server.ShopServer:GetPurchaseShopItemById(item.id)
          if shopItem then
            price = shopItem:GetShopPropBuyPrice()
          else
            local durabilityPer = 1
            price = Server.ShopServer:GetShopStackDynamicGuidePriceByItem(item, durabilityPer)
          end
          if not self._curPriceValues[currencyId] then
            self._curPriceValues[currencyId] = price
          else
            self._curPriceValues[currencyId] = self._curPriceValues[currencyId] + price
          end
        end
      end
    end
  end
  Facade.UIManager:ClearSubUIByParent(self, self._wtHbTotalPrice)
  for currencyId, price in pairs(self._curPriceValues) do
    if 0 < price then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CurrencyIconNum, self._wtHbTotalPrice)
      local currenctCell = getfromweak(weakUIIns)
      currenctCell:SetCurrencyInfoById(currencyId, price)
    end
  end
end

function PresetChooseView:RefreshCurrentEquipView()
  self._wtWsSaveOrUse:SetActiveWidgetIndex(0)
  self._wtWsEditOrPage:Collapsed()
  self._wtLackItemTip:Collapsed()
  self._wtQuickBuyTip:Collapsed()
  local slot
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
      local slotView = self._mapSlotType2View[slotType]
      if slotView then
        slotView:SetSlotGroup(ESlotGroup.Player)
        slotView:SetCppValue("bHandleDrag", false)
        slotView:SetCppValue("bHandleDrop", false)
        slotView:SetCppValue("bHandleDoubleClick", false)
        do
          local item = slot:GetEquipItem()
          if item then
            function slotView.OnClicked()
              self:OnPresetItemClick(item, slotView)
            end
          else
            function slotView.OnClicked()
              self:OnPresetSlotClick(slotView)
            end
          end
        end
      end
    end
  end
  self._wtEquipBagPreview:InitMiniContainersPreview(ESlotGroup.Player)
  self:_CalcTotalPrice(ESlotGroup.Player)
end

function PresetChooseView:OnPresetItemClick(item, slotView)
  Module.ArmedForce.Field:SetCurSelectedSlot(slotView.itemSlot)
  Module.ArmedForce:ShowPresetItemDetail(item, slotView)
end

function PresetChooseView:OnClicked()
  Module.ItemDetail:CloseItemDetailPanel()
end

function PresetChooseView:OnPresetSlotClick(slotView)
  Module.ArmedForce.Field:SetCurSelectedSlot(slotView.itemSlot)
  if self.bInCurrentEquipSet then
    Server.InventoryServer:SetEditMode(EEditMode.Normal)
  else
    local curPresetId = Module.ArmedForce.Field:GetCurChosenPresetId()
    local preset = PresetSvr:GetPresetById(curPresetId)
    if preset.bIsLocked then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SystemConfigReadOnly)
    else
      Server.InventoryServer:SetEditMode(EEditMode.Preset)
    end
  end
end

function PresetChooseView:OnClose()
  self:RemoveAllLuaEvent()
end

return PresetChooseView
