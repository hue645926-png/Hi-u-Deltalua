-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.SafeHouse.SeamlessEntryMainKeyView
-- Debug sources: @SeamlessEntryMainKeyView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SeamlessEntryMainKeyView = {}

-- Original source @SeamlessEntryMainKeyView.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SafeHouse.SeamlessEntryMainKeyView][string:OnHide].<upvalue:log>
SeamlessEntryMainKeyView.OnHide = function(...)
  loginfo("[willpsun][SeamlessEntryMainKeyView]", ...)
end

-- Original source @SeamlessEntryMainKeyView.lua, lines 15-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SafeHouse.SeamlessEntryMainKeyView][string:Ctor]
SeamlessEntryMainKeyView.Ctor = function(self)
  log("Ctor")
  self:SetIsIgnoreWorldForceGc(true)
  self:AddStateToAlwaysShowGameHudState(EGameHUDState.GHS_SeamlessEntry)
  self._SignKeyCache = {}
  self:CacheAllChildLuaUIView(self._SignKeyCache, "SignKey")
  self._ZoomKeyGamepadLeftCache = {}
  self:CacheAllChildLuaUIView(self._ZoomKeyGamepadLeftCache, "ZoomKeyGamepadLeft")
  self._ZoomKeyCache = {}
  self:CacheAllChildLuaUIView(self._ZoomKeyCache, "ZoomKey")
  self._ShowHideLegendKeyCache = {}
  self:CacheAllChildLuaUIView(self._ShowHideLegendKeyCache, "ShowHideLegendKey")
  self._PressSpeakKeyCache = {}
  self:CacheAllChildLuaUIView(self._PressSpeakKeyCache, "PressSpeakKey")
  self._ChatKeyCache = {}
  self:CacheAllChildLuaUIView(self._ChatKeyCache, "ChatKey")
end

-- Original source @SeamlessEntryMainKeyView.lua, lines 34-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SafeHouse.SeamlessEntryMainKeyView][string:CacheAllChildLuaUIView]
SeamlessEntryMainKeyView.CacheAllChildLuaUIView = function(self, cache_list, name)
  log("cache key=", name)
  cache_list[0] = self:Wnd(name, UIWidgetBase)
  if cache_list[0] ~= nil then
    cache_list[1] = cache_list[0]:Wnd("WBP_CommonKeyIconBox", UIWidgetBase)
    if cache_list[1] ~= nil then
      cache_list[2] = cache_list[1]:Wnd("WBP_CommonKeyIcon", UIWidgetBase)
      cache_list[3] = cache_list[1]:Wnd("WBP_CommonKeyIcon_1", UIWidgetBase)
    end
  end
end

-- Original source @SeamlessEntryMainKeyView.lua, lines 46-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SafeHouse.SeamlessEntryMainKeyView][string:OnShow]
SeamlessEntryMainKeyView.OnShow = function(self)
  log("Show")
  local MicrophoneType = Module.GVoice:GetMicrophoneButtonType()
  if self._PressSpeakKeyCache[0] ~= nil then
    if Module.GVoice:IsPressButtonType(MicrophoneType) then
      self._PressSpeakKeyCache[0]:SelfHitTestInvisible()
    else
      self._PressSpeakKeyCache[0]:Collapsed()
    end
  end
end

-- Original source @SeamlessEntryMainKeyView.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SafeHouse.SeamlessEntryMainKeyView][string:OnHide]
SeamlessEntryMainKeyView.OnHide__L58_60 = function(self)
  log("Hide")
end

-- Original source @SeamlessEntryMainKeyView.lua, lines 62-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SafeHouse.SeamlessEntryMainKeyView][string:OnClose]
SeamlessEntryMainKeyView.OnClose = function(self)
  log("OnClose")
  self:SetIsIgnoreWorldForceGc(false)
  local cppInst = self:GetCppInst()
  if cppInst then
    FLuaSimpleBind.DynamicUnbind(cppInst)
    log("FLuaSimpleBind.DynamicUnbind(cppInst)")
  end
  ULuautils.ClearLuaInject(self)
  log("ULuautils.ClearLuaInject(self)")
end

-- Original source @SeamlessEntryMainKeyView.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SafeHouse.SeamlessEntryMainKeyView][string:Destroy]
SeamlessEntryMainKeyView.Destroy = function(self)
  log("Destroy")
end

return SeamlessEntryMainKeyView
