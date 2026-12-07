-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain
-- Debug sources: @VehicleLayoutMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleLayoutMain = {}

-- Original source @VehicleLayoutMain.lua, lines 17-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:Ctor]
VehicleLayoutMain.Ctor = function(self)
  self._clientVehicleSetting = ClientVehicleSetting.Get(GetWorld())
  self._wtBtnRevoke = self:Wnd("Revoke", UIWidgetBase):Wnd("DFButton_24", UIButton)
  self._wtBtnRevoke:Event("OnClicked", self._OnRevokeBtnClick, self)
  self._wtBtnRestore = self:Wnd("Restore", UIWidgetBase):Wnd("DFButton_24", UIButton)
  self._wtBtnRestore:Event("OnClicked", self._OnRestoreBtnClick, self)
  self._wtBtnResetLayout = self:Wnd("ResetLayout", DFCommonButtonOnly)
  self._wtBtnResetLayout:Event("OnClicked", self._OnResetLayoutBtnClick, self)
  self._wtBtnStore = self:Wnd("Store", DFCommonButtonOnly)
  self._wtBtnStore:Event("OnClicked", self._OnStoreBtnClick, self)
  self._wtBtnManager = self:Wnd("Manager", DFCommonButtonOnly)
  self._wtBtnManager:Event("OnClicked", self._OnManagerBtnClick, self)
  self._wtTxtManager = self:Wnd("Manager", UIWidgetBase):Wnd("RichTextBlock_Common", UITextBlock)
  self._wtBtnQuit = self:Wnd("Quit", UIButton)
  self._wtBtnQuit:Event("OnClicked", self._OnQuitBtnClick, self)
  self._wtBtnBG = self:Wnd("ButtonBG", UIButton)
  self._wtBtnBG:Event("OnClicked", self._OnBGBtnClick, self)
  self._wtShareImage = self:Wnd("wtShareImage", UIButton)
  self._wtShare = self:Wnd("Share", UIButton)
  self._wtShare:Event("OnClicked", self.ShareCustomLayout, self)
  self._vehicleTxtTbl = {}
  self._wtSelectVehicleBtn = UIUtil.WndDropDownBox(self, "wtSelectVehicleBtn", self._ChangeVehicleDrop, self._vehicleTxtTbl, {}, 0)
  self._VehicleTable = Facade.TableManager:GetTable("Vehicle/VehicleDatatable")
  self._wtAttachPanel = self:Wnd("WBP_Custom_Edit", UIWidgetBase)
  self._wtNamedSlotLayout = self:Wnd("NamedSlot_76", UIWidgetBase)
  self._wtNamedSlotBG = self:Wnd("NamedSlot", UIWidgetBase)
  self._wtTopPanel = self:Wnd("CanvasPanel_3", UIWidgetBase)
  self._wtCheckBoxTop = self:Wnd("CheckBox_219", UICheckBox)
  self._wtCheckBoxTop:SetCallback(self._TopPanelChange, self)
  self._wtTxtLayoutName = self:Wnd("RichTextBlock", UITextBlock)
  self._wtTxtPlayerName = self:Wnd("RichTextBlock_101", UITextBlock)
  self._curLayoutName = "ButtonStyle"
  self._customVehicleType = ECustomVehicleType.None
  self._isSharedLayout = false
  self._custLayoutDCCDO = UMobileCustomLayoutDataCenter.Get(GetGameInstance())
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
end

-- Original source @VehicleLayoutMain.lua, lines 79-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:OnInitExtraData]
VehicleLayoutMain.OnInitExtraData = function(self, inBattleVehicle, controlMode)
  loginfo("VehicleLayoutMain:OnInitExtraData")
  self._battleVehicle = inBattleVehicle
  self._vehicleControlMode = controlMode
end

-- Original source @VehicleLayoutMain.lua, lines 85-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:InitChangeVehicleDrop]
VehicleLayoutMain.InitChangeVehicleDrop = function(self)
  self._vehicleTxtTbl = {}
  self._vehicleEnumTbl = {}
  table.insert(self._vehicleEnumTbl, 255)
  if self._customVehicleType == ECustomVehicleType.CustomGroundVehicle then
    table.insert(self._vehicleTxtTbl, Module.SystemSetting.Config.Loc.AllCustomGroundVehicleTxt)
  elseif self._customVehicleType == ECustomVehicleType.CustomAirVehicle then
    table.insert(self._vehicleTxtTbl, Module.SystemSetting.Config.Loc.AllCustomAirVehicleTxt)
  end
  if self._battleVehicle == EBattleVehicle.Jet then
  else
    local vehicleTmpTbl = {}
    for _, vehicleInfo in pairs(self._VehicleTable) do
      local customType = vehicleInfo.CustomVehicleType
      local customName = vehicleInfo.VehicleName
      local customVehicleId = vehicleInfo.VehicleId
      if self._customVehicleType == vehicleInfo.CustomVehicleType then
        table.insert(vehicleTmpTbl, vehicleInfo)
      end
    end
    
    local function SortList(vehicleInfo1, vehicleInfo2)
      return vehicleInfo1.VehicleId < vehicleInfo2.VehicleId
    end
    
    table.sort(vehicleTmpTbl, SortList)
    for index, info in ipairs(vehicleTmpTbl) do
      table.insert(self._vehicleTxtTbl, info.VehicleName)
      table.insert(self._vehicleEnumTbl, info.VehicleId)
    end
  end
  UIUtil.InitDropDownBox(self._wtSelectVehicleBtn, self._vehicleTxtTbl, {}, 0)
end

-- Original source @VehicleLayoutMain.lua, lines 123-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:_ChangeVehicleDrop]
VehicleLayoutMain.ChangeVehicleDrop = function(self, index)
  if self._vehicleEnumTbl[index + 1] ~= 255 then
    self._wtCustomLayout:ForceSetAllVehicleButtonToVehicleType()
  end
  self._wtCustomLayout:OnVisibilityChangeByVehicleType(self._vehicleEnumTbl[index + 1])
  Module.SystemSetting.Config.Event.evtChangeVehicleTypeInCustom:Invoke()
end

-- Original source @VehicleLayoutMain.lua, lines 134-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:OnOpen]
VehicleLayoutMain.OnOpen = function(self)
  loginfo("VehicleLayoutMain:OnOpen")
  self._custLayoutDCCDO:SetPrecisePosMatch(true)
end

-- Original source @VehicleLayoutMain.lua, lines 139-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:OnShow]
VehicleLayoutMain.OnShow = function(self)
  loginfo("VehicleLayoutMain:OnShow")

  local function LoadLayout(uiNavID)
    Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlotLayout)
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, uiNavID, self._wtNamedSlotLayout, nil, self._curLayoutName)
    local newCell = getfromweak(weakUIIns)
    if newCell then
      self._wtCustomLayout = newCell
      self._wtCustomLayout:SetAttachPanel(self._wtAttachPanel)
      self._wtCustomBaseLayout = self._wtCustomLayout:Wnd("WBP_CustomBaseTemplate", UIWidgetBase)
      if not self._battleVehicle then
        self:ChangeVehicleMode()
      end
      self:RefreshVisibleLayoutName()
    end
    self:_ClearCheckOutOfViewportTimer()
    self._checkOutOfViewportTimerHandle = Timer.DelayCall(0.1, self.CheckOutOfViewport, self)
  end

  self:UpdateLayoutName(self._vehicleControlMode)
  self._custLayoutDCCDO:UpdateLayoutNameIncustom(self._curLayoutName)
  loginfo("VehicleLayoutMain curLayoutName : " .. self._curLayoutName)
  if not self._battleVehicle then
    self._customVehicleType = ECustomVehicleType.CustomGroundVehicle
    LoadLayout(UIName2ID.VehicleLayoutBasePanel)
  elseif self._battleVehicle == EBattleVehicle.Tank then
    self._customVehicleType = ECustomVehicleType.CustomGroundVehicle
    LoadLayout(UIName2ID.VehicleLayoutTank)
  elseif self._battleVehicle == EBattleVehicle.WeaponVehicleButton then
    self._customVehicleType = ECustomVehicleType.CustomGroundVehicle
    LoadLayout(UIName2ID.VehicleLayoutWeaponVehicleButton)
  elseif self._battleVehicle == EBattleVehicle.Jet then
    self._customVehicleType = ECustomVehicleType.CustomAirVehicle
    LoadLayout(UIName2ID.VehicleLayoutJet)
  else
    self._customVehicleType = ECustomVehicleType.CustomAirVehicle
    LoadLayout(UIName2ID.VehicleLayoutHelicopter)
  end
  self:InitChangeVehicleDrop()
  self._wtBtnStore:Collapsed()
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtRecvSearchShareLayout, self._OnRecvSearchShareLayout, self)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtLoadSchemeData, self._OnRecvSchemeShareLayout, self)
  UClientSettingDelagate.Get(self).OnCusmtomButtonChange:Add(CreateCPlusCallBack(self._OnCusmtomButtonChange, self))
  Module.CommonBar:SetTopBarVisible(false)
end

-- Original source @VehicleLayoutMain.lua, lines 193-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:FetchBGLayoutPanel]
VehicleLayoutMain.FetchBGLayoutPanel = function(self)
end

-- Original source @VehicleLayoutMain.lua, lines 203-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:UpdateLayoutName]
VehicleLayoutMain.UpdateLayoutName = function(self, vehicleControlMode)
  if not self._battleVehicle then
    local vehicleMode = setdefault(vehicleMode, self._clientVehicleSetting.VehicleMode)
    if vehicleMode == EVehicleMode.Button then
      self._curLayoutName = "ButtonStyle"
    elseif vehicleMode == EVehicleMode.Glider then
      self._curLayoutName = "GliderStyle"
    elseif vehicleMode == EVehicleMode.JoyStick then
      self._curLayoutName = "JoyStickStyle"
    end
  elseif vehicleControlMode then
    self._curLayoutName = vehicleControlMode
  else
    self._curLayoutName = self._battleVehicle
  end
end

-- Original source @VehicleLayoutMain.lua, lines 220-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:ChangeVehicleMode]
VehicleLayoutMain.ChangeVehicleMode = function(self, vehicleMode)
  vehicleMode = setdefault(vehicleMode, self._clientVehicleSetting.VehicleMode)
  self._wtCustomLayout:SwitchLayout(vehicleMode)
  self._wtAttachPanel:AttachDragBtnPress(nil)
end

-- Original source @VehicleLayoutMain.lua, lines 226-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:_OnResetLayoutBtnClick]
VehicleLayoutMain.OnResetLayoutBtnClick = function(self)
  self._wtCustomLayout:ResetConfig(self._curLayoutName)
  self._wtAttachPanel:AttachDragBtnPress(nil)
  self._wtBtnStore:Visible()
  self._wtBtnManager:Collapsed()
  self._bIsChange = true
end

-- Original source @VehicleLayoutMain.lua, lines 234-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:_OnStoreBtnClick]
VehicleLayoutMain.OnStoreBtnClick = function(self)
  self._wtAttachPanel:AttachDragBtnPress(nil)
  self._wtCustomLayout:SaveConfig(self._curLayoutName)
  Server.SystemSettingServer:SendCustomLayoutInfo(self._curLayoutName, "VehicleLayoutMain:StoreBtn")
  self._wtBtnStore:Collapsed()
  self._wtBtnManager:Visible()
  self._wtShare:Visible()
  self._wtShareImage:Visible()
  self._bIsChange = false
end

-- Original source @VehicleLayoutMain.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:OnClose]
VehicleLayoutMain.OnClose = function(self)
  self._custLayoutDCCDO:SetPrecisePosMatch(false)
end

-- Original source @VehicleLayoutMain.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:OnShowBegin]
VehicleLayoutMain.OnShowBegin = function(self)
  self:BindBackAction(self._OnBackBtnClick, self)
end

-- Original source @VehicleLayoutMain.lua, lines 253-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:OnHideBegin]
VehicleLayoutMain.OnHideBegin = function(self)
  self:UnBindBackAction()
  self:_ClearCheckOutOfViewportTimer()
end

-- Original source @VehicleLayoutMain.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:_OnBackBtnClick]
VehicleLayoutMain.OnBackBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @VehicleLayoutMain.lua, lines 262-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutMain][string:OutOfViewportResetConfig]
VehicleLayoutMain.OutOfViewportResetConfig = function(self)
  self._wtCustomLayout:ResetOutOfViewportHudConfig(self._curLayoutName)
  self._wtAttachPanel:AttachDragBtnPress(nil)
  self._wtBtnStore:Visible()
  self._wtBtnManager:Collapsed()
  self._bIsChange = true
end

return VehicleLayoutMain
