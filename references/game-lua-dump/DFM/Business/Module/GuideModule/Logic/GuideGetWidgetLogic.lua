-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic
-- Debug sources: @GuideGetWidgetLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideGetWidgetLogic = {}

-- Original source @GuideGetWidgetLogic.lua, lines 14-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:GetHighValueBoxIconInBigMap].<upvalue:log>
GuideGetWidgetLogic.GetHighValueBoxIconInBigMap = function(...)
  loginfo("[GuideGetWidgetLogic]", ...)
end

-- Original source @GuideGetWidgetLogic.lua, lines 16-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:GetHighValueBoxIconInBigMap].<upvalue:err>
GuideGetWidgetLogic.GetHighValueBoxIconInBigMap__L16_16 = function(...)
  logerror("[GuideGetWidgetLogic]", ...)
end

-- Original source @GuideGetWidgetLogic.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:BigMapENormalEscapeIconBox].<upvalue:_widgetReturnValueWrapper>
GuideGetWidgetLogic.BigMapENormalEscapeIconBox = function(targetWidget, targetUI, targetWidgetList)
  return targetWidget, targetUI, targetWidgetList
end

-- Original source @GuideGetWidgetLogic.lua, lines 46-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:GetHighValueBoxIconInBigMap]
GuideGetWidgetLogic.GetHighValueBoxIconInBigMap__L46_138 = function()
  local ret = {}
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if hasdestroy(baseHud) then
    err("GetHighValueBoxIconInBigMap, no baseHud")
    return ret
  end
  local bUseHudFramework = baseHud:IsUseNewHudFramework()
  if not bUseHudFramework then
    return UE.DFMHudHelper.GetHighValueBoxIconInBigMap(GetWorld())
  end
  log("CheckMarkHighValueBoxIconValid, use new hud framework")
  if not UE.GPBattleFieldSystem.Get(GetWorld()) then
    logerror("CheckMarkHighValueBoxIconValid, no GPBattleFieldSystem")
    return ret
  end
  local playerState = Facade.GameFlowManager:GetPlayerState()
  if not isvalid(playerState) then
    logerror("CheckMarkHighValueBoxIconValid, no playerState")
    return ret
  end
  local mapInfoComp = playerState.MapInfoComp
  if not isvalid(mapInfoComp) then
    logerror("CheckMarkHighValueBoxIconValid, no mapInfoComp")
    return ret
  end
  local mapItemCtrlArr = mapInfoComp.MapItemViewControllerArr
  if not isvalid(mapItemCtrlArr) then
    logerror("CheckMarkHighValueBoxIconValid, no mapItemCtrlArr")
    return ret
  end
  local targetCls = UE.HighValueBoxViewController
  if not targetCls then
    logerror("CheckMarkHighValueBoxIconValid, no HighValueBoxViewController cls")
    return ret
  end
  local uiList = baseHud:GetPanel_NewHudFrameWork("MobileHUD_BigMap")
  if not uiList or #uiList == 0 then
    logerror("CheckMarkHighValueBoxIconValid, no MobileHUD_BigMap ui")
    return ret
  end
  local bigMapView = uiList[1]
  if not isvalid(bigMapView) then
    logerror("CheckMarkHighValueBoxIconValid, no valid bigMapView")
    return ret
  end
  local iconsCacheMap = bigMapView.CustomMapIconCache
  if not isvalid(iconsCacheMap) then
    logerror("CheckMarkHighValueBoxIconValid, no valid iconsCache")
    return ret
  end

  local function filter(ctrl)
    if not isvalid(ctrl) then
      logerror("CheckMarkHighValueBoxIconValid, no valid ctrl")
      return false
    end
    if not ULAI.IsSubClassOf(ctrl, targetCls) then
      logerror("CheckMarkHighValueBoxIconValid, not sub class of HighValueBoxViewController", ctrl)
      return false
    end
    if not ctrl.HighValueBoxInfo then
      logerror("CheckMarkHighValueBoxIconValid, no HightValueBoxInfo", ctrl)
      return false
    end
    local bHighValueBox = ctrl.HighValueBoxInfo.bHighValueBox
    local iconType = ctrl.HighValueBoxInfo.IconType
    local colorType = ctrl.HighValueBoxInfo.ColorType
    local desc = ctrl.HighValueBoxInfo.Desc
    log("CheckMarkHighValueBoxIconValid, bHighValueBox", bHighValueBox, iconType, colorType, desc)
    if not ctrl.HighValueBoxInfo.bHighValueBox then
      return false
    end
    if ctrl.HighValueBoxInfo.IconType ~= UE.ESOLUIIconType.HighValueBox then
      return false
    end
    local view = iconsCacheMap:Get(ctrl)
    if not isvalid(view) then
      logerror("CheckMarkEscapeIconValid, no valid view for ctrl", ctrl)
      return false
    end
    return true, view
  end

  for _, ctrl in pairs(mapItemCtrlArr) do
    local ok, view = filter(ctrl)
    if ok then
      table.insert(ret, view)
    end
  end
  return ret
end

-- Original source @GuideGetWidgetLogic.lua, lines 140-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic][string:BigMapENormalEscapeIconBox]
GuideGetWidgetLogic.BigMapENormalEscapeIconBox__L140_234 = function()
  local ret = {}
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if hasdestroy(baseHud) then
    logerror("CheckMarkEscapeIconValid, no baseHud")
    return ret
  end
  local bUseHudFramework = baseHud:IsUseNewHudFramework()
  assert(bUseHudFramework, "ma2 不支持旧hud框架, 有需要再改")
  log("CheckMarkEscapeIconValid, use new hud framework")
  if not UE.GPBattleFieldSystem.Get(GetWorld()) then
    logerror("CheckMarkEscapeIconValid, no GPBattleFieldSystem")
    return ret
  end
  local playerState = Facade.GameFlowManager:GetPlayerState()
  if not isvalid(playerState) then
    logerror("CheckMarkEscapeIconValid, no playerState")
    return ret
  end
  local mapInfoComp = playerState.MapInfoComp
  if not isvalid(mapInfoComp) then
    logerror("CheckMarkEscapeIconValid, no mapInfoComp")
    return ret
  end
  local mapItemCtrlArr = mapInfoComp.MapItemViewControllerArr
  if not isvalid(mapItemCtrlArr) then
    logerror("CheckMarkEscapeIconValid, no mapItemCtrlArr")
    return ret
  end
  local targetCls = UE.DFMExitIconHUDController
  if not targetCls then
    logerror("CheckMarkEscapeIconValid, no DFMExitIconHUDController cls")
    return ret
  end
  local uiList = baseHud:GetPanel_NewHudFrameWork("MobileHUD_BigMap")
  if not uiList or #uiList == 0 then
    logerror("CheckMarkEscapeIconValid, no MobileHUD_BigMap ui")
    return ret
  end
  local bigMapView = uiList[1]
  if not isvalid(bigMapView) then
    logerror("CheckMarkEscapeIconValid, no valid bigMapView")
    return ret
  end
  local iconsCacheMap = bigMapView.CustomMapIconCache
  if not isvalid(iconsCacheMap) then
    logerror("CheckMarkEscapeIconValid, no valid iconsCache")
    return ret
  end

  local function filter(ctrl)
    if not isvalid(ctrl) then
      return false
    end
    if not ULAI.IsSubClassOf(ctrl, targetCls) then
      return false
    end
    local playerExit = ctrl.LocalPlayerExit
    if not isvalid(playerExit) then
      logwarning("gCheckMarkEscapeIconValid, no valid playerExit for ctrl", ctrl)
      return false
    end
    local openType = playerExit.ExitOpenConfig.ExitOpenType
    local conditionType = playerExit.ExitConditionConfig.ExitConditionType
    log("CheckMarkEscapeIconValid, openType", openType)
    if openType ~= UE.EExitOpenType.Normal then
      return false
    end
    if conditionType ~= UE.EExitConditionType.Unconditional then
      return false
    end
    local view = iconsCacheMap:Get(ctrl)
    if not isvalid(view) then
      logerror("CheckMarkEscapeIconValid, no valid view for ctrl", ctrl)
      return false
    end
    return true, view
  end

  for _, ctrl in pairs(mapItemCtrlArr) do
    local valid, view = filter(ctrl)
    if valid then
      table.insert(ret, view)
    end
  end
  return _widgetReturnValueWrapper(nil, nil, ret)
end

return GuideGetWidgetLogic
