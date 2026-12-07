-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel
-- Debug sources: @SystemSettingSystemSettingPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingSystemSettingPanel = {}

-- Original source @SystemSettingSystemSettingPanel.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:OnHide].<upvalue:log>
SystemSettingSystemSettingPanel.OnHide = function(...)
  loginfo("[SystemSettingSystemSettingPanel]", ...)
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 27-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:Ctor]
SystemSettingSystemSettingPanel.Ctor = function(self)
  self._clientSolSetting = UClientSolSetting.Get(GetWorld())
  self._bSettingChange = false
  self._lastBtnBP = nil
  self._tabIndexFunc = {
    [0] = self._OpenSolPanel,
    [1] = self._OpenMpPanel
  }
  self._wtGroupTab = self:Wnd("wtGroupBox", UIWidgetBase)
  self._wtGroupTab:Event("OnTabIndexChanged", self._GroupClick, self)
  self._wtSolPanel = self:Wnd("wtSolPanel", self)
  self._wtMpPanel = self:Wnd("wtMpPanel", self)
  self._wtBox = self:Wnd("SizeBox_5343", UIWidgetBase)
  self._wtSortOrderList = self:Wnd("wtSortOrderList", UIWidgetBase)
  self._wtRootScrollBox = self:Wnd("wtRootScrollBox", UIWidgetBase)
  self._wtUpAutoScrollArea = self:Wnd("wtUpAutoScrollArea", CommonDragDropMask)
  self._wtDownAutoScrollArea = self:Wnd("wtDownAutoScrollArea", CommonDragDropMask)
  self._wtAutoNewlineBtn = self:Wnd("wtAutoNewlineBtn", UIWidgetBase)
  self._wtAutoSortBtn = self:Wnd("wtAutoSortBtn", UIWidgetBase)
  self._wtAssemblyBtn = self:Wnd("wtAssemblyBtn", UIWidgetBase)
  self._wtShareSpoilsBtn = self:Wnd("wtShareSpoilsBtn", UIWidgetBase)
  self._wtBtnAuctionAutoOption = self:Wnd("AuctionAutoOrganize_Option", UIWidgetBase)
  self._wtBtnPreferMarkItemOption = self:Wnd("PreferMarkItemOption", UIWidgetBase)
  self._wtBtnPerExpItemOption = self:Wnd("PerferExpensiveItemOption", UIWidgetBase)
  self._wtEnableTreatOption = self:Wnd("SmartDrugOption", UIWidgetBase)
  self._wtMedicineDurationSlider = self:Wnd("DurabilityStockDrug", UIWidgetBase)
  self._wtBtnLootSharing_Team = self:Wnd("LootSharing_Team", UIWidgetBase)
  self._wtBtnLootSharing_NotTeam = self:Wnd("LootSharing_NotTeam", UIWidgetBase)
  self._wtInfantryVision = self:Wnd("wtInfantryVision", UIWidgetBase)
  self._wtVehicleVision = self:Wnd("wtVehicleVision", UIWidgetBase)
  self._wtAirPlaneVision = self:Wnd("wtAirPlaneVision", UIWidgetBase)
  self._wtMpMapScale = self:Wnd("wtMpMapScale", UIWidgetBase)
  self._wtMapAutoRotateMp = self:Wnd("MapAutoRotateMp", UIWidgetBase)
  self._wtSafeBoxPriceOption = self:Wnd("SafeBoxPriceSelect", UIWidgetBase)
  self._wtCloseBackpack = self:Wnd("CloseBackpack", UIWidgetBase)
  self._wtDrugPanelTimeSelect = self:Wnd("DrugPanelTimeSelect", UIWidgetBase)
  self._wtTitle = self:Wnd("wtJumpWidget", UIWidgetBase)
  self._wtTitleText = self:Wnd("wtTitleText", UITextBlock)
  self._wtShortDescText = self:Wnd("wtShortDescText", UITextBlock)
  self._wtPreviewImg = self:Wnd("wtPreviewImg", UIVisionImage)
  self._wtDescText = self:Wnd("wtDescText", UITextBlock)
  self._lastSelectedItem = nil
  self._isOffset = false
  self:_BindBtnEvent()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 87-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_GroupClick]
SystemSettingSystemSettingPanel.GroupClick = function(self, index)
  self._tabIndexFunc[index](self)
  self:PlayAnimation(self.WBP_SetUp_Arrangement_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 92-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_OpenSolPanel]
SystemSettingSystemSettingPanel.OpenSolPanel = function(self)
  self._wtSolPanel:Visible()
  self._wtMpPanel:Collapsed()
  self._wtSolPanel:ScrollToStart()
  self._wtSolPanel:EndInertialscrolling()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 99-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_OpenMpPanel]
SystemSettingSystemSettingPanel.OpenMpPanel = function(self)
  self._wtSolPanel:Collapsed()
  self._wtMpPanel:Visible()
  self._wtMpPanel:ScrollToStart()
  self._wtMpPanel:EndInertialscrolling()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 106-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:OnShowBegin]
SystemSettingSystemSettingPanel.OnShowBegin = function(self)
  self:_InitSetting()
  self:_InitOrderList()
  self._wtSolPanel:ScrollToStart()
  self._wtSolPanel:EndInertialscrolling()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:OnShow]
SystemSettingSystemSettingPanel.OnShow = function(self)
  log("OnShow")
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 117-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:OnHide]
SystemSettingSystemSettingPanel.OnHide__L117_127 = function(self)
  log("OnHide")
  if self._bSettingChange then
    self._bSettingChange = false
    Server.InventoryServer:DoChangeSortConfig()
    Server.SystemSettingServer:SendInventoryAutoLine()
  end
  self._reorderableListComponent:Reset()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 131-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:OnOpen]
SystemSettingSystemSettingPanel.OnOpen = function(self)
  if self._isOffset then
    self._wtRootScrollBox:ScrollWidgetIntoView(self._wtTitle, true, EDescendantScrollDestination.TopOrLeft)
  end
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:OnClose]
SystemSettingSystemSettingPanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:OnInitExtraData]
SystemSettingSystemSettingPanel.OnInitExtraData = function(self, isOffset)
  self._isOffset = isOffset
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 145-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_BindBtnEvent]
SystemSettingSystemSettingPanel.BindBtnEvent = function(self)
  self._wtBtnPreferMarkItemOption:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessPreferMarkItem(true)
  end)
  self._wtBtnPreferMarkItemOption:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessPreferMarkItem(false)
  end)
  self._wtBtnPerExpItemOption:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessPreferHighValue(true)
  end)
  self._wtBtnPerExpItemOption:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessPreferHighValue(false)
  end)
  self._wtBtnLootSharing_Team:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessLootingShare_Team(true)
  end)
  self._wtBtnLootSharing_Team:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessLootingShare_Team(false)
  end)
  self._wtBtnLootSharing_NotTeam:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessLootingShare_All(true)
  end)
  self._wtBtnLootSharing_NotTeam:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessLootingShare_All(false)
  end)
  self._wtAutoNewlineBtn:SetBtnClickByIndex(1, self._OnAutoNewlineBtnClicked, self, true)
  self._wtAutoNewlineBtn:SetBtnClickByIndex(2, self._OnAutoNewlineBtnClicked, self, false)
  self._wtAutoSortBtn:SetBtnClickByIndex(1, self._OnAutoSortBtnClicked, self, true)
  self._wtAutoSortBtn:SetBtnClickByIndex(2, self._OnAutoSortBtnClicked, self, false)
  self._wtAssemblyBtn:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessDisassembleGun(true)
  end)
  self._wtAssemblyBtn:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessDisassembleGun(false)
  end)
  self._wtShareSpoilsBtn:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessShareSpoils(true)
  end)
  self._wtShareSpoilsBtn:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessShareSpoils(false)
  end)
  self._wtBtnAuctionAutoOption:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessAuction(true)
  end)
  self._wtBtnAuctionAutoOption:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessAuction(false)
  end)
  self._wtEnableTreatOption:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessEnableTreat(true)
  end)
  self._wtEnableTreatOption:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessEnableTreat(false)
  end)
  self._wtCloseBackpack:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessCloseLootPanel(true)
  end)
  self._wtCloseBackpack:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessCloseLootPanel(false)
  end)
  self._wtMapAutoRotateMp:SetBtnClickByIndex(1, function()
    SolSettingLogic.ProcessMapAutoRotateMp(true)
  end)
  self._wtMapAutoRotateMp:SetBtnClickByIndex(2, function()
    SolSettingLogic.ProcessMapAutoRotateMp(false)
  end)
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 188-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_InitSetting]
SystemSettingSystemSettingPanel.InitSetting = function(self)
  self._wtSafeBoxPriceOption:InitSettingSlider(1000, 40000, self._clientSolSetting.SafeBoxPriceThreshold, function(num)
    SolSettingLogic.ProcessSafeBoxPriceThreshold(num)
  end, nil, false, 2000)
  self._wtDrugPanelTimeSelect:InitSettingSlider(self._clientSolSetting.MinOpenRouletteTime, self._clientSolSetting.MaxOpenRouletteTime, self._clientSolSetting.OpenRouletteTime, function(num)
    SolSettingLogic.ProcessOpenRouletteTime(num)
  end, nil, true, 50)
  self._wtMedicineDurationSlider:InitSettingSlider(0, 100, self._clientSolSetting.DrugDuration, function(num)
    SolSettingLogic.ProcessDrugDuration(num)
  end, nil, true, 1)
  self._wtInfantryVision:InitSettingSlider(self._clientSolSetting.VisionMin, self._clientSolSetting.VisionMax, self._clientSolSetting.InfantryVision, function(num)
    SolSettingLogic.ProcessInfantryVision(num)
  end, nil, true, 10)
  self._wtVehicleVision:InitSettingSlider(self._clientSolSetting.VisionMin, self._clientSolSetting.VisionMax, self._clientSolSetting.VehicleVision, function(num)
    SolSettingLogic.ProcessVehicleVision(num)
  end, nil, true, 10)
  self._wtAirPlaneVision:InitSettingSlider(self._clientSolSetting.VisionMin, self._clientSolSetting.VisionMax, self._clientSolSetting.AirPlaneVision, function(num)
    SolSettingLogic.ProcessAirPlaneVision(num)
  end, nil, true, 10)
  self._wtMpMapScale:InitSettingSlider(self._clientSolSetting.MpMapScaleMin, self._clientSolSetting.MpMapScaleMax, self._clientSolSetting.MpMapScale, function(num)
    SolSettingLogic.ProcessMpMapScale(num)
  end, nil, true, 1)
  self._clientSolSetting.bInventorySortEveryEnter = Server.InventoryServer:GetSortEveryEnter()
  self._wtAutoNewlineBtn:InitSettingBtnByBool(self._clientSolSetting.bInventoryAutoNewline)
  self._wtAutoSortBtn:InitSettingBtnByBool(self._clientSolSetting.bInventorySortEveryEnter)
  self._wtAssemblyBtn:InitSettingBtnByBool(self._clientSolSetting.bCanDisassembleGun)
  self._wtShareSpoilsBtn:InitSettingBtnByBool(self._clientSolSetting.bShareSpoils)
  self._wtBtnAuctionAutoOption:InitSettingBtnByBool(self._clientSolSetting.bIsAuctionAutoOrganize)
  self._wtBtnPreferMarkItemOption:InitSettingBtnByBool(self._clientSolSetting.bSafeBoxPreferMarkItem)
  self._wtEnableTreatOption:InitSettingBtnByBool(self._clientSolSetting.bEnableTreat)
  self._wtBtnPerExpItemOption:InitSettingBtnByBool(self._clientSolSetting.bSafeBoxPreferHighValueItem)
  self._wtBtnLootSharing_Team:InitSettingBtnByBool(self._clientSolSetting.bShareSpoilTeam)
  self._wtBtnLootSharing_NotTeam:InitSettingBtnByBool(self._clientSolSetting.bShareSpoilAll)
  self._wtCloseBackpack:InitSettingBtnByBool(self._clientSolSetting.bHurtCloseLootPanel)
  self._wtMapAutoRotateMp:InitSettingBtnByBool(self._clientSolSetting.bMapAutoRotateMp)
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_OnSafeBoxPreferHighClicked]
SystemSettingSystemSettingPanel.OnSafeBoxPreferHighClicked = function(self, bOpen)
  Module.Looting:SetSafeBoxPreferHighValueItem(bOpen)
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_OnSetSafeBoxPreferMarkItemClicked]
SystemSettingSystemSettingPanel.OnSetSafeBoxPreferMarkItemClicked = function(self, bOpen)
  Module.Looting:SetSafeBoxPreferMarkItem(bOpen)
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 256-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_OnAutoNewlineBtnClicked]
SystemSettingSystemSettingPanel.OnAutoNewlineBtnClicked = function(self, bOpen)
  Server.InventoryServer:LocalChangeSortStyle(bOpen and eDepositSortStyle.class_first or eDepositSortStyle.space_first)
  SolSettingLogic.ProcessInventoryAutoNewLine(bOpen)
  self:_MarkSettingChange()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 263-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_OnAutoSortBtnClicked]
SystemSettingSystemSettingPanel.OnAutoSortBtnClicked = function(self, bOpen)
  Server.InventoryServer:LocalSetSortEveryEnter(bOpen)
  SolSettingLogic.ProcessAutoSort(bOpen)
  self:_MarkSettingChange()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 269-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_InitOrderList]
SystemSettingSystemSettingPanel.InitOrderList = function(self)
  self._mapClsID2OrderCell = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSortOrderList)
  local sortOrderList = Server.InventoryServer:GetSortClsOrder()
  for _, clsType in ipairs(sortOrderList) do
    local weakIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingPanelSortOrderCell, self._wtSortOrderList)
    local uiIns = getfromweak(weakIns)
    if uiIns then
      uiIns:Init(clsType)
    end
    self._mapClsID2OrderCell[clsType] = instanceID
  end

  local function fOnDragStart(cell)
    cell:SetSelected(true)
  end

  local function fOnDragStop(cell)
    cell:SetSelected(false)
  end

  local function fOnSwapPosEachStep(lastIndex, newIndex)
  end

  local function fOnShiftPosFinally(lastIndex, newIndex)
    Server.InventoryServer:ShiftSwapSortOrder(lastIndex, newIndex)
    self:_MarkSettingChange()
  end

  local params = {
    verticalBox = self._wtSortOrderList,
    rootScrollBox = self._wtRootScrollBox,
    upAutoScrollArea = self._wtUpAutoScrollArea,
    downAutoScrollArea = self._wtDownAutoScrollArea,
    fOnDragStart = fOnDragStart,
    fOnDragStop = fOnDragStop,
    fOnShiftPosFinally = fOnShiftPosFinally
  }
  self._reorderableListComponent = Module.CommonWidget:InitReorderableList(params)
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 319-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_OnAutoPutInCellSelected]
SystemSettingSystemSettingPanel.OnAutoPutInCellSelected = function(self, cell, bChecked)
  local sortClsID = cell:GetSortClassID()
  if bChecked then
    Server.InventoryServer:LocalAddExtensionFirstType(sortClsID)
  else
    Server.InventoryServer:LocalRemoveExtensionFirstType(sortClsID)
  end
  self:_MarkSettingChange()
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 330-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_MarkSettingChange]
SystemSettingSystemSettingPanel.MarkSettingChange = function(self)
  self._bSettingChange = true
end

-- Original source @SystemSettingSystemSettingPanel.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingSystemSettingPanel][string:_SetSettingDesc]
SystemSettingSystemSettingPanel.SetSettingDesc = function(self, settingName)
  SystemSettingLogic.SetDetailDesc(self._wtTitleText, self._wtDescText, self._wtPreviewImg, settingName)
end

return SystemSettingSystemSettingPanel
