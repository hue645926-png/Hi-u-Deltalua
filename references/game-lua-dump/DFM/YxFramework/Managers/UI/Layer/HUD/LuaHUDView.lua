-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView
-- Debug sources: @LuaHUDView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaHUDView = {}

-- Original source @LuaHUDView.lua, lines 13-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:Ctor]
LuaHUDView.Ctor = function(self)
  loginfo("LuaHUDView:Ctor ", self._cname)
  self.bIsHud = true
  self.bResponsible = true
  local uiSetting = self:GetUISettings()
  if uiSetting then
    self:SetSafeZone(uiSetting.bNeedHUDSafeZone)
  end
  self:SetIsIgnoreWorldForceGc(true)
  self:SetCppValue("bTransformWorld", true)
end

-- Original source @LuaHUDView.lua, lines 36-49.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:GetInjectionList]
LuaHUDView.GetInjectionList = function(self)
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

-- Original source @LuaHUDView.lua, lines 50-71.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:TryOpen]
LuaHUDView.TryOpen = function(self)
  self:InitLoadSubUIs()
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
    logbox("层级配置错误会导致显示问题，继承自LuaHUDView的UI需要配置为EUILayer.HUD", UIName2ID.GetBPFullPathByID(uiSetting.UINavID), debug.traceback())
  end
end

-- Original source @LuaHUDView.lua, lines 73-84.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:Close]
LuaHUDView.Close = function(self)
  local hud = UE.BaseHUD.GetHUD(GetWorld(), 0)
  if isvalid(hud) then
    local cppIns = self.__cppinst
    if isvalid(cppIns) then
      hud:RemoveUI(cppIns)
    else
      logwarning("LuaHUDView:Close BaseHUD:RemoveUI but cppIns is nil", self._cname)
    end
  end
  LuaUIBaseView.Close(self)
end

-- Original source @LuaHUDView.lua, lines 87-91.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:OnOpen]
LuaHUDView.OnOpen = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnOpen then
    self.__cppinst:OnOpen()
  end
end

-- Original source @LuaHUDView.lua, lines 93-97.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:OnClose]
LuaHUDView.OnClose = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnClose then
    self.__cppinst:OnClose()
  end
end

-- Original source @LuaHUDView.lua, lines 99-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:OnShow]
LuaHUDView.OnShow = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnShow then
    self.__cppinst:OnShow()
  end
end

-- Original source @LuaHUDView.lua, lines 105-109.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:OnHide]
LuaHUDView.OnHide = function(self)
  if isvalid(self.__cppinst) and self.__cppinst.OnHide then
    self.__cppinst:OnHide()
  end
end

-- Original source @LuaHUDView.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:Imp_Show_Lua]
LuaHUDView.Imp_Show_Lua = function(self)
  self:Show(false, true)
end

-- Original source @LuaHUDView.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:Imp_Hide_Lua]
LuaHUDView.Imp_Hide_Lua = function(self)
  self:Hide(false, true)
end

-- Original source @LuaHUDView.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:Imp_IsInShowState_Lua]
LuaHUDView.Imp_IsInShowState_Lua = function(self)
  return self:IsInShowState()
end

-- Original source @LuaHUDView.lua, lines 124-133.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:Destroy]
LuaHUDView.Destroy = function(self)
  if IsHD() then
    self:CheckWantedInputMode(false)
  end
  loginfo("LuaHUDView:Destroy ", self._cname)
end

-- Original source @LuaHUDView.lua, lines 136-140.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:PreCppInstRelease]
LuaHUDView.PreCppInstRelease = function(self)
  loginfo("LuaHUDView:PreCppInstRelease()", self._debugName)
  LuaUIBaseView.PreCppInstRelease(self)
end

-- Original source @LuaHUDView.lua, lines 145-151.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:GetSubUIList]
LuaHUDView.GetSubUIList = function(self)
  local luaSubUIList = {}
  return luaSubUIList
end

-- Original source @LuaHUDView.lua, lines 152-162.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView][string:OnLoadSubResData]
LuaHUDView.OnLoadSubResData = function(self, mapPath2ResIns, loadingResult)
  if loadingResult ~= -1 then
    logerror("[ Virtual Function ]Must Override; loadingResult:", loadingResult, "[AsyncLoadSubUIs] 子UI在异步回调中调用CreateSubUIBindOwner创建, 在OnClose/Destroy中调用FinalCloseUI关闭，以免实例和资源泄露")
    return loadingResult
  end
end

return LuaHUDView
