-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.UI.GuideMainUI
-- Debug sources: @GuideMainUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideMainUI = {}

-- Original source @GuideMainUI.lua, lines 18-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:Ctor]
GuideMainUI.Ctor = function(self)
  self._wtPanel = self:Wnd("_wtPanel", UIWidgetBase)
  self._wtSwallowImg = self:Wnd("_wtSwallowImg", UIWidgetBase)
  self._timer = nil
  self._bSwallowTouch = true
  self._navWidgetCount = 0
end

-- Original source @GuideMainUI.lua, lines 28-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:OnOpen]
GuideMainUI.OnOpen = function(self)
  self:AddLuaEvent(GuideConfig.EGuideEvent.evtGuidePause, self._OnPause, self)
  self:AddLuaEvent(GuideConfig.EGuideEvent.evtGuideRestart, self._OnRestart, self)
  self:AddLuaEvent(GuideConfig.EGuideEvent.evtGuideNavChanged, self._OnNavChangedNotify, self)
  UE.GPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(self._OnInputTypeChanged, self)
end

-- Original source @GuideMainUI.lua, lines 36-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:_CreateNavGroup]
GuideMainUI.CreateNavGroup = function(self)
  if not self.wtNavGroup then
    self.wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtPanel, self, "Grid1D")
  end
end

-- Original source @GuideMainUI.lua, lines 42-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:_OnNavChangedNotify]
GuideMainUI.OnNavChangedNotify = function(self, t, name, widgets)
  self._navUINames = self._navUINames or {}
  self._navWidgetCount = self._navWidgetCount or 0
  widgets = setdefault(widgets, {})
  if t == "add" then
    if self._navUINames[name] ~= nil then
      logwarning("_OnNavChanged already exist", name)
      return
    end
    self._navUINames[name] = true
    if widgets and 0 < #widgets then
      self:_CreateNavGroup()
      if self.wtNavGroup then
        for _, widget in ipairs(widgets) do
          self.wtNavGroup:AddNavWidgetToArray(widget)
        end
        self._navWidgetCount = self._navWidgetCount + #widgets
        if self._navWidgetCount > 0 then
          self.wtNavGroup:MarkIsStackControlGroup()
          WidgetUtil.TryFocusDefaultWidgetByGroup(self.wtNavGroup)
        end
      else
        logerror("_OnNavChanged no wtNavGroup", name)
      end
    end
  elseif t == "remove" then
    self:_ReleaseNavi()
  end
  if self._navWidgetCount == 0 then
    self:_ReleaseNavi()
  end
end

-- Original source @GuideMainUI.lua, lines 78-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:_ReleaseNavi]
GuideMainUI.ReleaseNavi = function(self)
  if self.wtNavGroup then
    WidgetUtil.RemoveOneNavigationGroup(self.wtNavGroup)
    self.wtNavGroup = nil
  end
  self._navUINames = {}
  self._navWidgetCount = 0
end

-- Original source @GuideMainUI.lua, lines 101-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:OnClose]
GuideMainUI.OnClose = function(self)
  self:_ReleaseNavi()
  self:_RemoveTimer()
  self:RemoveAllLuaEvent()
  Module.Guide:SetGuideInputGate("GuideMainUI", false)
  Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideMainUI", false, false)
  if IsHD() then
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
  end
end

-- Original source @GuideMainUI.lua, lines 114-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:OnShow]
GuideMainUI.OnShow = function(self)
end

-- Original source @GuideMainUI.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:OnHide]
GuideMainUI.OnHide = function(self)
  self:_RemoveTimer()
end

-- Original source @GuideMainUI.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:_OnPause]
GuideMainUI.OnPause = function(self)
  self:SetSwallowTouchState(self._bSwallowTouch, self._bImmediate)
end

-- Original source @GuideMainUI.lua, lines 135-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:OnNativeOnTouchMoved]
GuideMainUI.OnNativeOnTouchMoved = function(self, inGeometry, inGestureEvent)
end

-- Original source @GuideMainUI.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:OnNativeOnTouchEnded]
GuideMainUI.OnNativeOnTouchEnded = function(self, inGeometry, inGestureEvent)
  GuideConfig.EGuideEvent.evtGuideSwallowBgClicked:Invoke()
end

-- Original source @GuideMainUI.lua, lines 149-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:OnNativeOnMouseMove]
GuideMainUI.OnNativeOnMouseMove = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
  end
end

-- Original source @GuideMainUI.lua, lines 155-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:OnNativeOnMouseButtonUp]
GuideMainUI.OnNativeOnMouseButtonUp = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    GuideConfig.EGuideEvent.evtGuideSwallowBgClicked:Invoke()
  end
end

-- Original source @GuideMainUI.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:Reset]
GuideMainUI.Reset = function(self)
  self:SetSwallowTouchState(true)
end

-- Original source @GuideMainUI.lua, lines 168-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:SetSwallowTouchState]
GuideMainUI.SetSwallowTouchState = function(self, bSwallow, bImmediate)
  self._bSwallowTouch = bSwallow
  self._bImmediate = bImmediate
  bSwallow = bSwallow and not Module.Guide.Field:IsStatePause()
  if bSwallow then
    self:_RemoveTimer()
    self._wtSwallowImg:SetVisibility(ESlateVisibility.Visible)
    Module.Guide:SetGuideInputGate("GuideMainUI", true)
    Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideMainUI", true, false)
    if IsHD() then
      WidgetUtil.SetFreeAnalogCursorIsBlocked(self, true)
    end
  elseif self._bImmediate then
    self:_RemoveTimer()
    self._wtSwallowImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    Module.Guide:SetGuideInputGate("GuideMainUI", false)
    Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideMainUI", false, false)
    if IsHD() then
      WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
    end
  else
    self:_CreateTimer()
  end
end

-- Original source @GuideMainUI.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:_StopGuideInEditor]
GuideMainUI.StopGuideInEditor = function(self)
  Module.Guide:StopAllGuide()
end

-- Original source @GuideMainUI.lua, lines 201-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:_RemoveTimer]
GuideMainUI.RemoveTimer = function(self)
  if self._timer then
    Timer.CancelDelay(self._timer)
    self._timer = nil
  end
end

-- Original source @GuideMainUI.lua, lines 208-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:_CreateTimer]
GuideMainUI.CreateTimer = function(self)
  self:_RemoveTimer()
  self._timer = Timer.DelayCall(0.1, self._DelayCollapsed, self)
end

-- Original source @GuideMainUI.lua, lines 213-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UI.GuideMainUI][string:_DelayCollapsed]
GuideMainUI.DelayCollapsed = function(self)
  self._wtSwallowImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  Module.Guide:SetGuideInputGate("GuideMainUI", false)
  Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideMainUI", false, false)
  if IsHD() then
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
  end
  self._timer = nil
end

return GuideMainUI
