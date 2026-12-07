-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.SystemSettingServer
-- Debug sources: @SystemSettingServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingServer = {}

-- Original source @SystemSettingServer.lua, lines 21-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:Ctor]
SystemSettingServer.Ctor = function(self)
  self._CreditScore = 1200
  self._TagUgc = 0
  self._clientSensitivitySetting = UClientSensitivitySetting.Get(GetWorld())
  self._clientBaseSetting = UClientBaseSetting.Get(GetWorld())
  self._clientControlSetting = UClientControlSetting.Get(GetWorld())
  self._clientSolSetting = UClientSolSetting.Get(GetWorld())
  self.Events = {
    evtRecvSearchShareLayout = LuaEvent:NewIns("SystemSettingServer.evtRecvSearchShareLayout"),
    evtRecvShareLayoutGUID = LuaEvent:NewIns("SystemSettingServer.evtRecvShareLayoutGUID"),
    evtRecvShareSettingGUID = LuaEvent:NewIns("SystemSettingServer.evtRecvShareSettingGUID"),
    evtRecvSearchShareSensitity = LuaEvent:NewIns("SystemSettingServer.evtRecvSearchShareSensitity"),
    evtPlayerCloudSetting = LuaEvent:NewIns("SystemSettingServer.evtPlayerCloudSetting"),
    evtRecvSearchShareBase = LuaEvent:NewIns("SystemSettingServer.evtRecvSearchShareBase"),
    evtInitPlayerBaseSetting = LuaEvent:NewIns("SystemSettingServer.evtInitPlayerBaseSetting"),
    evtInitPlayerSensititySetting = LuaEvent:NewIns("SystemSettingServer.evtInitPlayerSensititySetting"),
    evtInitPlayerPrivacySetting = LuaEvent:NewIns("SystemSettingServer.evtInitPlayerPrivacySetting"),
    evtInitPlayerPrivacyDataList = LuaEvent:NewIns("SystemSettingServer.evtInitPlayerPrivacyDataList"),
    evtLoadSchemeData = LuaEvent:NewIns("SystemSettingServer.evtLoadSchemeData"),
    evtInventoryAutoLine = LuaEvent:NewIns("SystemSettingServer.evtInventoryAutoLine"),
    evtInitSOLMarkingItems = LuaEvent:NewIns("SystemSettingServer.evtInitSOLMarkingItems")
  }
  self._hasShared = nil
  if DFHD_LUA ~= 1 then
    self.CustomLayoutType = "CustomLayout"
  else
    self.CustomLayoutType = "CustomLayoutHD"
  end
  self.CustomManage = "CustomManage"
  self._customLayoutFetchState = "NotRequested"
  self.BaseSettingName = {
    "bIsAimAssistOpen",
    "bSceneFOVCalcOpenCameraFOV",
    "bIsInventoryAutoOrganize",
    "ShotGunFireMode",
    "SRFireMode",
    "AbilityItemFireMode",
    "bSRInstantFire",
    "ScopeOpenMode",
    "QuickScopeOpen",
    "QuickScopeopen_MP",
    "QuickScopeOpen_Overseas",
    "QuickScopeOpenAbilityItem_Overseas",
    "QuickScopeOpenFixedWeapon_Overseas",
    "QuickScopeOpen_MP_Overseas",
    "QuickScopeOpenAbilityItem_MP_Overseas",
    "QuickScopeOpenFixedWeapon_MP_Overseas",
    "bCanFireOnQuickScopeOpen",
    "QuickScopeOpenMap",
    "QuickScopeOpenAbilityItem",
    "bEnableReloadOnAiming",
    "bEnableAutoFire",
    "FPPViewRange",
    "TPPViewRange",
    "bCanSwitchXPP",
    "FireBreakReload",
    "bRunBreakReload",
    "bAutoHoldBreathOnZoom",
    "QuickScopeOpenFixedWeapon"
  }
  self.ControlSettingName = {
    "LeftJoyStickMode",
    "RightFireMode",
    "FunctionBtnRotationMode",
    "bAutoUpRun",
    "bShowDamageHitHud",
    "bCanLeanPeek",
    "PeekOpenMode",
    "bPeekAutoScopeOpen",
    "SilentWalkInputMode",
    "SprintTriggerSensitivity",
    "SensitivityChangeMode",
    "bVaultTriggerMode",
    "GyroScopeOpenMode",
    "bGyroScopeReverseX",
    "bGyroScopeReverseY",
    "bFireBtnRotated",
    "bAimBtnRotated",
    "bPeekBtnRotated",
    "bCrouchBtnRotated",
    "SprintTriggerSensitivityMP",
    "bAutoUpRunMP"
  }
end

-- Original source @SystemSettingServer.lua, lines 110-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:OnInitServer]
SystemSettingServer.OnInitServer = function(self)
  local gameInst = GetGameInstance()
  self._custLayoutDCCDO = UMobileCustomLayoutDataCenter.Get(gameInst)
  UDFMGameHudDelegates.Get(gameInst).OnGameSendSearchGUID:Add(CreateCPlusCallBack(self.SendSearchGUID, self))
  UDFMGameHudDelegates.Get(gameInst).OnGameShareCustomLayoutInfo:Add(CreateCPlusCallBack(self.ShareCustomLayoutInfo, self))
end

-- Original source @SystemSettingServer.lua, lines 117-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:OnDestroyServer]
SystemSettingServer.OnDestroyServer = function(self)
end

-- Original source @SystemSettingServer.lua, lines 120-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:OnGameFlowChangeEnter]
SystemSettingServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self:_OnGetCreditScore()
  end
end

-- Original source @SystemSettingServer.lua, lines 126-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:_OnGetCreditScore]
SystemSettingServer.OnGetCreditScore = function(self)
  if _WITH_EDITOR == 1 then
    local function OnCSTSSQueryPlayerCreditScoreRes(res)
      if res.result == 0 then
        self._CreditScore = res.score
        
        self._TagUgc = tag_ugc
      end
    end
    
    local Req = pb.CSTSSQueryPlayerCreditScoreReq:New()
    Req:Request(OnCSTSSQueryPlayerCreditScoreRes)
  end
end

-- Original source @SystemSettingServer.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetCreditScore]
SystemSettingServer.GetCreditScore = function(self)
  return self._CreditScore
end

-- Original source @SystemSettingServer.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetTagUgc]
SystemSettingServer.GetTagUgc = function(self)
  return self._TagUgc
end

-- Original source @SystemSettingServer.lua, lines 151-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendCustomLayoutInfo]
SystemSettingServer.SendCustomLayoutInfo = function(self, LayoutName, source)
  local extraData = {}
  extraData.NickName = Server.SDKInfoServer:GetUserName()
  local newLayoutInfo = UDFMMobileCustomLayoutBPLibrary.SerializeCustomLayout(LayoutName, extraData)
  source = setdefault(source, "Unknown")
  local cloudLoadState = setdefault(self._customLayoutFetchState, "NotRequested")
  local valueLen = string.len(tostring(newLayoutInfo or ""))

  local function onPresetPutKeyValueRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SaveCustomLayoutComplete, 2)
      self:CustomLayoutSendLog(LayoutName, source, cloudLoadState, valueLen, res)
    end
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = tostring(LayoutName),
    type = self.CustomLayoutType,
    value = tostring(newLayoutInfo)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 173-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendCurrentUsingLayout]
SystemSettingServer.SendCurrentUsingLayout = function(self, Key, Value, bShowTip, source)
  bShowTip = setdefault(bShowTip, true)
  if not isvalid(self._custLayoutDCCDO) then
    local gameInst = GetGameInstance()
    self._custLayoutDCCDO = UMobileCustomLayoutDataCenter.Get(gameInst)
  end
  self._custLayoutDCCDO:DeserializeString(Key, Value)
  source = setdefault(source, "Unknown")
  local cloudLoadState = setdefault(self._customLayoutFetchState, "NotRequested")

  local function onPresetPutKeyValueRes(res)
    if res.result == 0 then
      local LayoutName = ServerTipCode.LayoutNameTable[Value]
      if bShowTip and LayoutName then
        local Tip = string.format(ServerTipCode.SwitchCustomLayoutComplete, tostring(LayoutName))
        LuaGlobalEvents.evtServerShowTip:Invoke(Tip, 2)
      end
      self:CurUsingCustomLayoutLog(LayoutName, source, cloudLoadState, Key, Value)
    end
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = tostring(Key),
    type = self.CustomLayoutType,
    value = tostring(Value)
  }
  Req:Request(onPresetPutKeyValueRes, {bEnableHighFrequency = true})
end

-- Original source @SystemSettingServer.lua, lines 200-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendSearchGUID]
SystemSettingServer.SendSearchGUID = function(self, GUID)
  local function onPresetGetSharedValueRes(res)
    if res.result == 0 then
      self.Events.evtRecvSearchShareLayout:Invoke(res.kv.key, res.kv.value)
    end
  end

  local Req = pb.CSSettingGetSharedValueReq:New()
  Req.share_code = tostring(GUID)
  Req:Request(onPresetGetSharedValueRes)
end

-- Original source @SystemSettingServer.lua, lines 211-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:ShareCustomLayoutInfo]
SystemSettingServer.ShareCustomLayoutInfo = function(self, LayoutName)
  if not self._hasShared then
    local function onPresetPutKeyValueRes(res)
      self._hasShared = true
      
      self:DoPresetShareKeyValueReq(LayoutName)
    end
    
    local Req = pb.CSSettingPutKeyValueReq:New()
    Req.kv = {
      key = "HasShared",
      type = self.CustomLayoutType,
      value = "1"
    }
    Req:Request(onPresetPutKeyValueRes)
  else
    self:DoPresetShareKeyValueReq(LayoutName)
  end
end

-- Original source @SystemSettingServer.lua, lines 225-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:DoPresetShareKeyValueReq]
SystemSettingServer.DoPresetShareKeyValueReq = function(self, LayoutName, title)
  local function onPresetShareKeyValueRes(res)
    if res.result == 0 then
      self.Events.evtRecvShareLayoutGUID:Invoke(res.share_code, LayoutName, title)
    end
  end

  local Req = pb.CSSettingGenSharCodeReq:New()
  Req.key = tostring(LayoutName)
  Req:Request(onPresetShareKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:OnLoadingLogin2Frontend]
SystemSettingServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @SystemSettingServer.lua, lines 240-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:FetchServerData]
SystemSettingServer.FetchServerData = function(self)
  if DFHD_LUA == 0 then
    self:FetchCustomLayoutInfo()
  end
end

-- Original source @SystemSettingServer.lua, lines 246-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:FetchCustomLayoutInfo]
SystemSettingServer.FetchCustomLayoutInfo = function(self)
  loginfo("SystemSettingServer:FetchCustomLayoutInfo() Begin")
  self._customLayoutFetchState = "Loading"

  local function onCSPresetGetValuesByTypeRes(Res)
    if Res.result == 0 then
      local recvNames = {}
      self._custLayoutDCCDO:ResetAllLayoutToDefault()
      for _, info in ipairs(Res.kv_array) do
        if info.key == "HasShared" then
          self._hasShared = true
        else
          UDFMMobileCustomLayoutBPLibrary.ReceiveCustomLayoutInfo(info.key, info.value)
          table.insert(recvNames, info.key)
        end
      end
      loginfo("SystemSettingServer:FetchCustomLayoutInfo() end")
      self._customLayoutFetchState = "Loaded"
      local cloudLoadState = setdefault(self._customLayoutFetchState, "NotRequested")
      self:CustomLayoutFetchLog(cloudLoadState, Res, true)
    else
      self._customLayoutFetchState = "Failed"
      local cloudLoadState = setdefault(self._customLayoutFetchState, "NotRequested")
      self:CustomLayoutFetchLog(cloudLoadState, Res, false)
    end
  end

  local Req = pb.CSSettingGetValuesByTypeReq:New()
  Req.type = self.CustomLayoutType
  Req:Request(onCSPresetGetValuesByTypeRes)
end

-- Original source @SystemSettingServer.lua, lines 303-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetHasShared]
SystemSettingServer.GetHasShared = function(self)
  return self._hasShared
end

-- Original source @SystemSettingServer.lua, lines 308-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SaveCustomLayoutToManage]
SystemSettingServer.SaveCustomLayoutToManage = function(self, LayoutName, CustomTitle, index)
  local extraData = {}
  extraData.NickName = Server.SDKInfoServer:GetUserName()
  local newLayoutInfo = UDFMMobileCustomLayoutBPLibrary.SerializeCustomLayout(LayoutName, extraData)

  local function onPresetPutKeyValueRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SaveCustomSchemeSuccess, 2)
    end
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = LayoutName .. "_" .. index,
    type = LayoutName .. self.CustomManage,
    title = CustomTitle,
    value = tostring(newLayoutInfo)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 325-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:LoadCustomLayoutManage]
SystemSettingServer.LoadCustomLayoutManage = function(self, LayoutName, callback)
  local function OnCSSettingGetValuesByTypeRes(res)
    if res.result == 0 and callback then
      callback(res.kv_array)
    end
  end

  local Req = pb.CSSettingGetValuesByTypeReq:New()
  Req.type = LayoutName .. self.CustomManage
  Req:Request(OnCSSettingGetValuesByTypeRes)
end

-- Original source @SystemSettingServer.lua, lines 339-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:LoadSelfCustomLayout]
SystemSettingServer.LoadSelfCustomLayout = function(self, LayoutName)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 then
      self.Events.evtLoadSchemeData:Invoke(LayoutName, res.kv)
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = LayoutName
  Req:Request(OnCSSettingGetValueByKeyRes)
end

-- Original source @SystemSettingServer.lua, lines 351-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:LoadCustomScheme]
SystemSettingServer.LoadCustomScheme = function(self, layoutName, customValue)
  self.Events.evtLoadSchemeData:Invoke(layoutName, customValue)
end

-- Original source @SystemSettingServer.lua, lines 360-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetSensitityStr]
SystemSettingServer.GetSensitityStr = function(self)
  local tab_SliderValue = {}
  tab_SliderValue.fireValueList = self._clientSensitivitySetting:GetCurrentCustomSensitivityArray(true)
  tab_SliderValue.normalValueList = self._clientSensitivitySetting:GetCurrentCustomSensitivityArray(false)
  tab_SliderValue.normalDefaultValue = self._clientSensitivitySetting:GetCurrentCustomDefaultSensitivity(false)
  tab_SliderValue.fireDefaultValue = self._clientSensitivitySetting:GetCurrentCustomDefaultSensitivity(true)
  tab_SliderValue.normalGroyList = self._clientSensitivitySetting:GetCurrentGyroCustomSensitivityArray(false)
  tab_SliderValue.fireGroyList = self._clientSensitivitySetting:GetCurrentGyroCustomSensitivityArray(true)
  tab_SliderValue.normalGroyValue = self._clientSensitivitySetting:GetCurrentGyroCustomDefaultSensitivity(false)
  tab_SliderValue.fireGroyValue = self._clientSensitivitySetting:GetCurrentGyroCustomDefaultSensitivity(true)
  local FireSensitityRotationList = {}
  table.insert(FireSensitityRotationList, tab_SliderValue.fireDefaultValue)
  for i = 0, table.nums(tab_SliderValue.fireValueList) - 1 do
    table.insert(FireSensitityRotationList, tab_SliderValue.fireValueList:Get(i))
  end
  local NormalSensitityRotationList = {}
  table.insert(NormalSensitityRotationList, tab_SliderValue.normalDefaultValue)
  for i = 0, table.nums(tab_SliderValue.normalValueList) - 1 do
    table.insert(NormalSensitityRotationList, tab_SliderValue.normalValueList:Get(i))
  end
  local FireGroyRotationList = {}
  table.insert(FireGroyRotationList, tab_SliderValue.fireGroyValue)
  for i = 0, table.nums(tab_SliderValue.fireGroyList) - 1 do
    table.insert(FireGroyRotationList, tab_SliderValue.fireGroyList:Get(i))
  end
  local NormalGroyRotationList = {}
  table.insert(NormalGroyRotationList, tab_SliderValue.normalGroyValue)
  for i = 0, table.nums(tab_SliderValue.normalGroyList) - 1 do
    table.insert(NormalGroyRotationList, tab_SliderValue.normalGroyList:Get(i))
  end
  local accValueNormal = 0
  local accValueFire = 0
  if self._clientSensitivitySetting.RotationSensitivityMode == ESensitivityMode.SpeedAcc then
    accValueNormal = self._clientSensitivitySetting:GetCustomSpeedAccExtraAngle(false)
    accValueFire = self._clientSensitivitySetting:GetCustomSpeedAccExtraAngle(true)
  end
  local SensitityInfo = {
    self._clientSensitivitySetting.RotationSensitivityMode,
    self._clientSensitivitySetting.CategoryLevel_Sensitivity,
    self._clientSensitivitySetting.CategoryLevel_GyroSensitivity,
    Json.encode(FireSensitityRotationList),
    Json.encode(NormalSensitityRotationList),
    Json.encode(FireGroyRotationList),
    Json.encode(NormalGroyRotationList),
    accValueNormal,
    accValueFire,
    self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomSensitivityFactor,
    self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomZoomratedMDVFactor:Get(0),
    self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomVerticalSensitivityFactor,
    self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomHorizontalSensitivityFactor,
    self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomSensitivityFactor,
    self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomZoomratedMDVFactor:Get(0),
    self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomVerticalSensitivityFactor,
    self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomHorizontalSensitivityFactor,
    self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomSensitivityFactor,
    self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomZoomratedMDVFactor:Get(0),
    self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomVerticalSensitivityFactor,
    self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomHorizontalSensitivityFactor,
    self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomSensitivityFactor,
    self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomZoomratedMDVFactor:Get(0),
    self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomVerticalSensitivityFactor,
    self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomHorizontalSensitivityFactor
  }
  local str = Json.encode(SensitityInfo)
  return str
end

-- Original source @SystemSettingServer.lua, lines 438-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendSensityInfo]
SystemSettingServer.SendSensityInfo = function(self)
  local sensitityStr = self:GetSensitityStr()

  local function onPresetPutKeyValueRes(res)
    if res.result == 0 then
      self:DoSettingShareKeyValueReq("Sensitity")
    end
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = "Sensitity",
    type = "CustomSensitity",
    value = tostring(sensitityStr)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 451-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:DoSettingShareKeyValueReq]
SystemSettingServer.DoSettingShareKeyValueReq = function(self, keyStr)
  local function onPresetShareKeyValueRes(res)
    if res.result == 0 then
      self.Events.evtRecvShareSettingGUID:Invoke(res.share_code)
    end
  end

  local Req = pb.CSSettingGenSharCodeReq:New()
  Req.key = keyStr
  Req:Request(onPresetShareKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 463-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendPlayerSensityInfo]
SystemSettingServer.SendPlayerSensityInfo = function(self, cloudName)
  local sensitityStr = self:GetSensitityStr()

  local function onPresetPutKeyValueRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SystemSettingSaveCloudSucc)
    end
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = "PlayerSensitity",
    type = "CloudSystemSetting",
    value = tostring(sensitityStr),
    title = cloudName
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 477-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendPlayerCustomInfo]
SystemSettingServer.SendPlayerCustomInfo = function(self, name, customValue)
  local function onPutCustomValueRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SystemSettingSaveCloudSucc)
    end
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = name,
    type = "CustomValue",
    value = tostring(customValue),
    title = name
  }
  Req:Request(onPutCustomValueRes)
end

-- Original source @SystemSettingServer.lua, lines 490-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetPlayerCustomInfo]
SystemSettingServer.GetPlayerCustomInfo = function(self, name)
  local function onGetCustomValueRes(res)
    if res.result == 0 and res.kv.value ~= "" then
      return res.kv.value
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = name
  Req:Request(onGetCustomValueRes)
end

-- Original source @SystemSettingServer.lua, lines 505-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendSearchSensitityGUID]
SystemSettingServer.SendSearchSensitityGUID = function(self, GUID)
  local function onPresetGetSharedValueRes(res)
    if res.result == 0 then
      local tbl = Json.decode(res.kv.value)
      
      tbl[4] = Json.decode(tbl[4])
      tbl[5] = Json.decode(tbl[5])
      tbl[6] = Json.decode(tbl[6])
      tbl[7] = Json.decode(tbl[7])
      self.Events.evtRecvSearchShareSensitity:Invoke(tbl)
    end
  end

  local Req = pb.CSSettingGetSharedValueReq:New()
  Req.share_code = tostring(GUID)
  Req:Request(onPresetGetSharedValueRes)
end

-- Original source @SystemSettingServer.lua, lines 522-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetPlayerSensitityCloud]
SystemSettingServer.GetPlayerSensitityCloud = function(self)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 and res.kv.value ~= "" then
      local tbl = Json.decode(res.kv.value)
      
      tbl[4] = Json.decode(tbl[4])
      tbl[5] = Json.decode(tbl[5])
      tbl[6] = Json.decode(tbl[6])
      tbl[7] = Json.decode(tbl[7])
      self.Events.evtPlayerCloudSetting:Invoke(tbl, res.kv.title)
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = "PlayerSensitity"
  Req:Request(OnCSSettingGetValueByKeyRes)
end

-- Original source @SystemSettingServer.lua, lines 540-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetClassStr]
SystemSettingServer.GetClassStr = function(self, className, SettingNameTbl)
  local str
  local settingTbl = {}
  for _, name in pairs(SettingNameTbl) do
    if type(className[name]) == "userdata" then
      if className[name].__name == "LuaMap" then
        local map = {}
        for index, value in pairs(className[name]) do
          map[index] = value
        end
        table.insert(settingTbl, Json.encode(map))
      end
    else
      table.insert(settingTbl, className[name])
    end
  end
  str = Json.encode(settingTbl)
  return str
end

-- Original source @SystemSettingServer.lua, lines 561-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetKeyStr]
SystemSettingServer.GetKeyStr = function(self, SettingKeyTbl)
  local str
  local KeyTbl = {}
  for _, settingKey in pairs(SettingKeyTbl) do
    table.insert(KeyTbl, settingKey)
  end
  str = Json.encode(KeyTbl)
  return str
end

-- Original source @SystemSettingServer.lua, lines 571-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetBaseSettingStr]
SystemSettingServer.GetBaseSettingStr = function(self)
  local baseStr
  local tbl = {}
  tbl[1] = self:GetClassStr(self._clientBaseSetting, self.BaseSettingName)
  tbl[2] = self:GetClassStr(self._clientControlSetting, self.ControlSettingName)
  baseStr = Json.encode(tbl)
  return baseStr
end

-- Original source @SystemSettingServer.lua, lines 580-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetBaseSettingKeyStr]
SystemSettingServer.GetBaseSettingKeyStr = function(self)
  local baseStr
  local tbl = {}
  tbl[1] = self:GetKeyStr(self.BaseSettingName)
  tbl[2] = self:GetKeyStr(self.ControlSettingName)
  baseStr = Json.encode(tbl)
  return baseStr
end

-- Original source @SystemSettingServer.lua, lines 590-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendPlayerBaseInfo]
SystemSettingServer.SendPlayerBaseInfo = function(self, cloudName)
  local baseStr = self:GetBaseSettingStr()
  local baseKeyStr = self:GetBaseSettingKeyStr()

  local function onPresetPutKeyValueRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SystemSettingSaveCloudSucc)
    end
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = "PlayerBase",
    type = "CloudSystemSetting",
    value = tostring(baseStr),
    title = cloudName,
    cloud_keys = tostring(baseKeyStr)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 605-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:AutoSaveBaseInfo]
SystemSettingServer.AutoSaveBaseInfo = function(self)
  local baseStr = self:GetBaseSettingStr()
  local baseKeyStr = self:GetBaseSettingKeyStr()

  local function onPresetPutKeyValueRes(res)
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = "SaveBaseSetting",
    type = "SaveSystemSetting",
    value = tostring(baseStr),
    cloud_keys = tostring(baseKeyStr)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 616-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:InitPlayerBaseSetting]
SystemSettingServer.InitPlayerBaseSetting = function(self)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 and res.kv.value ~= "" then
      local tbl = Json.decode(res.kv.value)
      
      local keytbl = ""
      if res.kv.cloud_keys ~= "" then
        keytbl = Json.decode(res.kv.cloud_keys)
      end
      self.Events.evtInitPlayerBaseSetting:Invoke(tbl, keytbl, res.kv.title)
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = "SaveBaseSetting"
  Req:Request(OnCSSettingGetValueByKeyRes)
end

-- Original source @SystemSettingServer.lua, lines 635-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:AutoSaveSensityInfo]
SystemSettingServer.AutoSaveSensityInfo = function(self)
  local sensitityStr = self:GetSensitityStr()

  local function onPresetPutKeyValueRes(res)
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = "SaveSensititySetting",
    type = "SaveSystemSetting",
    value = tostring(sensitityStr)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 646-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:InitPlayerSensititySetting]
SystemSettingServer.InitPlayerSensititySetting = function(self)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 and res.kv.value ~= "" then
      local tbl = Json.decode(res.kv.value)
      
      tbl[4] = Json.decode(tbl[4])
      tbl[5] = Json.decode(tbl[5])
      tbl[6] = Json.decode(tbl[6])
      tbl[7] = Json.decode(tbl[7])
      self.Events.evtInitPlayerSensititySetting:Invoke(tbl, res.kv.title)
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = "SaveSensititySetting"
  Req:Request(OnCSSettingGetValueByKeyRes, {bEnableHighFrequency = true})
end

-- Original source @SystemSettingServer.lua, lines 664-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:AutoSaveSetting]
SystemSettingServer.AutoSaveSetting = function(self)
  self:AutoSaveBaseInfo()
  self:AutoSaveSensityInfo()
  self:AutoSaveSOLMarkingItems()
end

-- Original source @SystemSettingServer.lua, lines 671-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetPlayerBaseCloud]
SystemSettingServer.GetPlayerBaseCloud = function(self)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 and res.kv.value ~= "" then
      local tbl = Json.decode(res.kv.value)
      
      self.Events.evtPlayerCloudSetting:Invoke(tbl, res.kv.title)
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = "PlayerBase"
  Req:Request(OnCSSettingGetValueByKeyRes, {bEnableHighFrequency = true})
end

-- Original source @SystemSettingServer.lua, lines 685-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendBaseInfo]
SystemSettingServer.SendBaseInfo = function(self)
  local baseStr = self:GetBaseSettingStr()

  local function onPresetPutKeyValueRes(res)
    if res.result == 0 then
      self:DoSettingShareKeyValueReq("Base")
    end
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = "Base",
    type = "ShareBase",
    value = tostring(baseStr)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 699-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendSearchBaseGUID]
SystemSettingServer.SendSearchBaseGUID = function(self, GUID)
  local function onPresetGetSharedValueRes(res)
    if res.result == 0 and res.kv.key == "Base" then
      local tbl = Json.decode(res.kv.value)
      
      self.Events.evtRecvSearchShareBase:Invoke(tbl)
    end
  end

  local Req = pb.CSSettingGetSharedValueReq:New()
  Req.share_code = tostring(GUID)
  Req:Request(onPresetGetSharedValueRes)
end

-- Original source @SystemSettingServer.lua, lines 714-722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:InitPlayerPrivacyData]
SystemSettingServer.InitPlayerPrivacyData = function(self, func)
  local function onGetPrivacyRes(res)
    if res.result == 0 then
      self.Events.evtInitPlayerPrivacyDataList:Invoke(res.privacy_data)
    end
  end

  local Req = pb.CSGetPlayerPrivacyDataReq:New()
  Req:Request(onGetPrivacyRes)
end

-- Original source @SystemSettingServer.lua, lines 725-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GePlayerPrivacyData]
SystemSettingServer.GePlayerPrivacyData = function(self)
  local function onGetPrivacyRes(res)
    if res.result == 0 then
      self.Events.evtInitPlayerPrivacySetting:Invoke(res.privacy_data)
    end
  end

  local Req = pb.CSGetPlayerPrivacyDataReq:New()
  Req:Request(onGetPrivacyRes)
end

-- Original source @SystemSettingServer.lua, lines 736-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SetPlayerPrivacyData]
SystemSettingServer.SetPlayerPrivacyData = function(self, privacy_data)
  local Req = pb.CSSetPlayerPrivacyDataReq:New()
  Req.privacy_data = privacy_data
  Req:Request()
end

-- Original source @SystemSettingServer.lua, lines 744-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:SendInventoryAutoLine]
SystemSettingServer.SendInventoryAutoLine = function(self)
  local baseStr = Json.encode(self:GetClassStr(self._clientSolSetting, {
    "bInventoryAutoNewline"
  }))
  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = "InventoryAutoLine",
    type = "SaveSystemSetting",
    value = tostring(baseStr)
  }
  Req:Request()
end

-- Original source @SystemSettingServer.lua, lines 753-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:InitInventoryAutoLine]
SystemSettingServer.InitInventoryAutoLine = function(self)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 and res.kv.value ~= "" then
      local tbl = Json.decode(res.kv.value)
      
      self.Events.evtInventoryAutoLine:Invoke(tbl)
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = "InventoryAutoLine"
  Req:Request(OnCSSettingGetValueByKeyRes, {bEnableHighFrequency = true})
end

-- Original source @SystemSettingServer.lua, lines 768-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:GetSOLMarkingItemsStr]
SystemSettingServer.GetSOLMarkingItemsStr = function(self)
  local markingItems = {}
  if self._clientBaseSetting and self._clientBaseSetting.SOLMarkingItemsFour then
    local tbl = {}
    for i = 0, self._clientBaseSetting.SOLMarkingItemsFour:Num() - 1 do
      table.insert(tbl, self._clientBaseSetting.SOLMarkingItemsFour:Get(i))
    end
    table.insert(markingItems, Json.encode(tbl))
  end
  if self._clientBaseSetting and self._clientBaseSetting.SOLMarkingItems then
    local tbl = {}
    for i = 0, self._clientBaseSetting.SOLMarkingItems:Num() - 1 do
      table.insert(tbl, self._clientBaseSetting.SOLMarkingItems:Get(i))
    end
    table.insert(markingItems, Json.encode(tbl))
  end
  return Json.encode(markingItems)
end

-- Original source @SystemSettingServer.lua, lines 791-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:AutoSaveSOLMarkingItems]
SystemSettingServer.AutoSaveSOLMarkingItems = function(self)
  local markingItemsStr = self:GetSOLMarkingItemsStr()

  local function onPresetPutKeyValueRes(res)
  end

  local Req = pb.CSSettingPutKeyValueReq:New()
  Req.kv = {
    key = "SaveSOLMarkingItems",
    type = "SaveSystemSetting",
    value = tostring(markingItemsStr)
  }
  Req:Request(onPresetPutKeyValueRes)
end

-- Original source @SystemSettingServer.lua, lines 802-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:InitSOLMarkingItems]
SystemSettingServer.InitSOLMarkingItems = function(self)
  local function OnCSSettingGetValueByKeyRes(res)
    if res.result == 0 and res.kv.value ~= "" then
      local markingItems = Json.decode(res.kv.value)
      
      self.Events.evtInitSOLMarkingItems:Invoke(markingItems)
    end
  end

  local Req = pb.CSSettingGetValueByKeyReq:New()
  Req.key = "SaveSOLMarkingItems"
  Req:Request(OnCSSettingGetValueByKeyRes, {bEnableHighFrequency = true})
end

-- Original source @SystemSettingServer.lua, lines 817-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:CustomLayoutSendLog]
SystemSettingServer.CustomLayoutSendLog = function(self, LayoutName, source, cloudLoadState, valueLen, res)
  logwarning(string.format("[MobileCustomLayoutTrace][CustomLayoutSendLog] LayoutName=%s source=%s cloudLoadState=%s valueLen=%s result=%s", tostring(LayoutName), tostring(source), tostring(cloudLoadState), tostring(valueLen), tostring(res and res.result)))
end

-- Original source @SystemSettingServer.lua, lines 827-834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:CurUsingCustomLayoutLog]
SystemSettingServer.CurUsingCustomLayoutLog = function(self, LayoutName, source, cloudLoadState, Key, Value)
  logwarning(string.format("[MobileCustomLayoutTrace][CurUsingCustomLayoutLog] LayoutName=%s source=%s cloudLoadState=%s Key=%s Value=%s", tostring(LayoutName), tostring(source), tostring(cloudLoadState), tostring(Key), tostring(Value)))
end

-- Original source @SystemSettingServer.lua, lines 837-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SystemSettingServer][string:CustomLayoutFetchLog]
SystemSettingServer.CustomLayoutFetchLog = function(self, cloudLoadState, res, succeed)
  succeed = setdefault(succeed, true)
  if succeed then
    logwarning(string.format("[MobileCustomLayoutTrace][CustomLayoutFetchLog][Succeed] cloudLoadState=%s", tostring(cloudLoadState)))
    local kvArray = res and res.kv_array or {}
    for _, info in ipairs(kvArray) do
      local hasShared = info.key == "HasShared"
      local key = info.key
      local value = info.value
      local valueLen = value and #value or 0
      logwarning(string.format("[MobileCustomLayoutTrace][CustomLayoutFetchLog][ForEach] hasShared=%s key=%s valueLen=%s", tostring(hasShared), tostring(key), tostring(valueLen)))
    end
  else
    logwarning(string.format("[MobileCustomLayoutTrace][CustomLayoutFetchLog][Failed] cloudLoadState=%s", tostring(cloudLoadState)))
  end
end

return SystemSettingServer
