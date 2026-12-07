-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule
-- Debug sources: @RuntimeDebugModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RuntimeDebugModule = {}

-- Original source @RuntimeDebugModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule][string:ShowRuntimeDebug]
RuntimeDebugModule.ShowRuntimeDebug = function(bShow)
  Module.RuntimeDebug:ShowRuntimeDebugWindow(bShow)
end

-- Original source @RuntimeDebugModule.lua, lines 24-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule][string:Ctor]
RuntimeDebugModule.Ctor = function(self)
  self._DebugWindow = nil
  self._bShow = false
  if _WITH_EDITOR == 1 then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleKeyUpEvent:Add(self._OnKeyUp, self)
    UGPGameplayGlobalDelegates.Get(GetGameInstance()).OpenLuaRuntimeDebug:Add(self.ShowRuntimeDebugWindow, self)
  end
end

-- Original source @RuntimeDebugModule.lua, lines 34-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule][string:OnInitModule]
RuntimeDebugModule.OnInitModule = function(self)
end

-- Original source @RuntimeDebugModule.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule][string:OnDestroyModule]
RuntimeDebugModule.OnDestroyModule = function(self)
  if self._DebugWindow then
    Facade.UIManager:CloseUI(self._DebugWindow)
  end
  self._DebugWindow = nil
  self:RemoveAllLuaEvent()
end

-- Original source @RuntimeDebugModule.lua, lines 46-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule][string:OnGameFlowChangeLeave]
RuntimeDebugModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    if self._DebugWindow then
      Facade.UIManager:CloseUI(self._DebugWindow)
    end
    self._DebugWindow = nil
  end
end

-- Original source @RuntimeDebugModule.lua, lines 55-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule][string:ShowRuntimeDebugWindow]
RuntimeDebugModule.ShowRuntimeDebugWindow = function(self, bShow)
  bShow = setdefault(bShow, not self._bShow)
  if bShow == true or bShow == 1 then
    self._bShow = true
    if self._DebugWindow then
      self._DebugWindow:Show()
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.RuntimeDebugWindow, self._OnDebugWindowLoaded, self)
    end
  else
    self._bShow = false
    if self._DebugWindow then
      self._DebugWindow:Hide()
    end
  end
end

-- Original source @RuntimeDebugModule.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule][string:_OnDebugWindowLoaded]
RuntimeDebugModule.OnDebugWindowLoaded = function(self, window)
  self._DebugWindow = window
end

-- Original source @RuntimeDebugModule.lua, lines 90-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RuntimeDebugModule.RuntimeDebugModule][string:_OnKeyUp]
RuntimeDebugModule.OnKeyUp = function(self, inKeyEvent)
  local key = UKismetInputLibrary.GetKey(inKeyEvent)
  if self._DebugWindow and self._bShow then
    if key.KeyName == upKey.KeyName then
      self._DebugWindow:ProcessUpDownKey(true)
    elseif key.KeyName == downKey.KeyName then
      self._DebugWindow:ProcessUpDownKey(false)
    end
  end
end

return RuntimeDebugModule
