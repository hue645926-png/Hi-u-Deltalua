-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS
-- Debug sources: @ModeHallBottomBarButton_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeHallBottomBarButton_OS = {}

-- Original source @ModeHallBottomBarButton_OS.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS][string:_ApplyModeHallBtnTitle].<upvalue:_GetModeHallBtnLocText>
ModeHallBottomBarButton_OS.ApplyModeHallBtnTitle = function()
  local loc = IrisSafeHouseConfig and IrisSafeHouseConfig.Loc
  if loc and loc.MobileModeHallBtn then
    return loc.MobileModeHallBtn
  end
  return NSLOCTEXT("IrisSafeHouseModule", "Lua_IrisSafeHouse_MobileModeHallBtn", "切换模式")
end

-- Original source @ModeHallBottomBarButton_OS.lua, lines 26-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS][string:_ApplyModeHallBtnTitle].<upvalue:_ApplyTitleRolling>
ModeHallBottomBarButton_OS.ApplyModeHallBtnTitle__L26_30 = function(textWidget)
  if textWidget and textWidget.SetInCheckedStyle then
    textWidget:SetInCheckedStyle(ETextChecked.Checked)
  end
end

-- Original source @ModeHallBottomBarButton_OS.lua, lines 32-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS][string:Ctor]
ModeHallBottomBarButton_OS.Ctor = function(self)
  if IsBuildRegionCN() then
    self:Collapsed()
    self._bDisabledByRegion = true
    return
  end
  BottomBarButton.Ctor(self)
  self:_ApplyModeHallBtnTitle()
end

-- Original source @ModeHallBottomBarButton_OS.lua, lines 42-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS][string:_ApplyModeHallBtnTitle]
ModeHallBottomBarButton_OS.ApplyModeHallBtnTitle__L42_52 = function(self)
  local txt = _GetModeHallBtnLocText()
  self:SetBtnTitle(txt)
  _ApplyTitleRolling(self._wtTitleBtn)
  if self._wtTitleEnBtn then
    self:SetBtnEnTitle("SWITCH MODE")
    self._wtTitleEnBtn:Visible()
  end
end

-- Original source @ModeHallBottomBarButton_OS.lua, lines 54-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS][string:OnShow]
ModeHallBottomBarButton_OS.OnShow = function(self)
  if self._bDisabledByRegion then
    return
  end
  self:_ApplyModeHallBtnTitle()
end

-- Original source @ModeHallBottomBarButton_OS.lua, lines 61-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS][string:OnHandleClicked]
ModeHallBottomBarButton_OS.OnHandleClicked = function(self)
  if self._bOpeningModeHall then
    loginfo("[ModeHallBottomBarButton_OS] skip double click")
    return
  end
  self._bOpeningModeHall = true
  self:_OpenMobileModeHall()
  Timer.DelayCall(0.5, function()
    if isvalid(self) then
      self._bOpeningModeHall = false
    end
  end)
end

-- Original source @ModeHallBottomBarButton_OS.lua, lines 75-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.ModeHallBottomBarButton_OS][string:_OpenMobileModeHall]
ModeHallBottomBarButton_OS.OpenMobileModeHall = function(self)
  if Module.IrisSafeHouse and Module.IrisSafeHouse.Config and Module.IrisSafeHouse.Config.IsOverseaHallUIEnabled and not Module.IrisSafeHouse.Config:IsOverseaHallUIEnabled() then
    loginfo("[ModeHallBottomBarButton_OS] bUseOverseaHallUI=false -> ShowModeHallView")
    if Module.IrisSafeHouse.ShowModeHallView then
      Module.IrisSafeHouse:ShowModeHallView()
    end
    return
  end
  print("[OS_ModeHall] ModeHallBottomBarButton_OS -> ShowModeSelectView_OS")
  loginfo("[ModeHallBottomBarButton_OS] _OpenMobileModeHall -> ShowModeSelectView_OS")
  if Module.CommonBar and Module.CommonBar.SetBackBtnVisible then
    Module.CommonBar:SetBackBtnVisible(false)
  end
  if Module.IrisSafeHouse and Module.IrisSafeHouse.ShowModeSelectView_OS then
    Module.IrisSafeHouse:ShowModeSelectView_OS()
  else
    logwarning("[ModeHallBottomBarButton_OS] ShowModeSelectView_OS missing")
  end
end

return ModeHallBottomBarButton_OS
