-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView
-- Debug sources: @LuaUIHUDBaseView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaUIHUDBaseView = {}

-- Original source @LuaUIHUDBaseView.lua, lines 14-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:Ctor]
LuaUIHUDBaseView.Ctor = function(self)
  loginfo("LuaUIHUDBaseView:Ctor ", self._cname)
  self.bIsHud = true
  local uiSetting = self:GetUISettings()
  if uiSetting then
    self:SetSafeZone(uiSetting.bNeedHUDSafeZone)
  end
end

-- Original source @LuaUIHUDBaseView.lua, lines 35-48.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:GetInjectionList]
LuaUIHUDBaseView.GetInjectionList = function(self)
  local luaInjectFuncsNames = {
    "Show_Lua",
    "Hide_Lua",
    "IsInShowState_Lua"
  }
  local class = self:Class()
  for luaFuncName, cppFuncName in pairs(luaNeedInjectFuncsMap) do
    if rawget(class, luaFuncName) then
      table.insert(luaInjectFuncsNames, luaFuncName)
    end
  end
  return luaInjectFuncsNames
end

-- Original source @LuaUIHUDBaseView.lua, lines 50-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:TryOpen]
LuaUIHUDBaseView.TryOpen = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnPreOpen then
    self.__cppinst:OnPreOpen()
  end
  self._shouldRecoveryVisibility = true
  LuaUIBaseView.Open(self)
  local baseHud = UE.BaseHUD.GetHUD(GetWorld(), 0)
  if isvalid(baseHud) and isvalid(baseHud:GetLocalFocusActor()) then
    self:StartLocalFocus(baseHud:GetLocalFocusActor())
  end
  local uiSetting = self:GetUISettings()
  if uiSetting and uiSetting.UILayer ~= EUILayer.HUD and uiSetting.UINavID and IsInEditor() and not VersionUtil.IsShipping() then
    logbox("层级配置错误会导致显示问题，继承自LuaUIHUDBaseView的UI需要配置为EUILayer.HUD", UIName2ID.GetBPFullPathByID(uiSetting.UINavID), debug.traceback())
  end
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if isvalid(hudStateManager) then
    local bIsVisible = hudStateManager:IsVisible_Lua(self)
    if bIsVisible then
      LuaUIBaseView.Show(self, false, true)
    else
      LuaUIBaseView.Hide(self, false, true)
    end
  end
end

-- Original source @LuaUIHUDBaseView.lua, lines 83-94.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:Close]
LuaUIHUDBaseView.Close = function(self)
  local hud = UE.BaseHUD.GetHUD(GetWorld(), 0)
  if isvalid(hud) then
    local cppIns = self.__cppinst
    if isvalid(cppIns) then
      hud:RemoveUI(cppIns)
    else
      logwarning("LuaUIHUDBaseView:Close BaseHUD:RemoveUI but cppIns is nil", self._cname)
    end
  end
  LuaUIBaseView.Close(self)
end

-- Original source @LuaUIHUDBaseView.lua, lines 97-101.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:OnOpen]
LuaUIHUDBaseView.OnOpen = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnOpen then
    self.__cppinst:OnOpen()
  end
end

-- Original source @LuaUIHUDBaseView.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:OnClose]
LuaUIHUDBaseView.OnClose = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnClose then
    self.__cppinst:OnClose()
  end
end

-- Original source @LuaUIHUDBaseView.lua, lines 109-113.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:OnShow]
LuaUIHUDBaseView.OnShow = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnShow then
    self.__cppinst:OnShow()
  end
end

-- Original source @LuaUIHUDBaseView.lua, lines 115-119.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:OnHide]
LuaUIHUDBaseView.OnHide = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnHide then
    self.__cppinst:OnHide()
  end
end

-- Original source @LuaUIHUDBaseView.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:Imp_Show_Lua]
LuaUIHUDBaseView.Imp_Show_Lua = function(self)
  self:Show(false, true)
end

-- Original source @LuaUIHUDBaseView.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:Imp_Hide_Lua]
LuaUIHUDBaseView.Imp_Hide_Lua = function(self)
  self:Hide(false, true)
end

-- Original source @LuaUIHUDBaseView.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:Imp_IsInShowState_Lua]
LuaUIHUDBaseView.Imp_IsInShowState_Lua = function(self)
  return self:IsInShowState()
end

-- Original source @LuaUIHUDBaseView.lua, lines 134-150.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:Destroy]
LuaUIHUDBaseView.Destroy = function(self)
  if IsHD() then
    self:CheckWantedInputMode(false)
  end
  loginfo("LuaUIHUDBaseView:Destroy ", self._cname)
end

-- Original source @LuaUIHUDBaseView.lua, lines 152-156.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:AddStatesToAlwaysShowGameHudState]
LuaUIHUDBaseView.AddStatesToAlwaysShowGameHudState = function(self, stateList)
  for _, state in pairs(stateList) do
    self:AddStateToAlwaysShowGameHudState(state)
  end
end

-- Original source @LuaUIHUDBaseView.lua, lines 158-162.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:AddStatesToVisibleGameHudState]
LuaUIHUDBaseView.AddStatesToVisibleGameHudState = function(self, stateList)
  for _, state in pairs(stateList) do
    self:AddStateToVisibleGameHudState(state)
  end
end

-- Original source @LuaUIHUDBaseView.lua, lines 164-168.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView][string:AddStatesToInVisibleGameHudState]
LuaUIHUDBaseView.AddStatesToInVisibleGameHudState = function(self, stateList)
  for _, state in pairs(stateList) do
    self:AddStateToInVisibleGameHudState(state)
  end
end

return LuaUIHUDBaseView
