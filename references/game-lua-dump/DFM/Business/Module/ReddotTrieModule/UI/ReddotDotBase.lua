-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase
-- Debug sources: @ReddotDotBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReddotDotBase = {}

-- Original source @ReddotDotBase.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:Ctor]
ReddotDotBase.Ctor = function(self)
end

-- Original source @ReddotDotBase.lua, lines 14-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:OnInitExtraData]
ReddotDotBase.OnInitExtraData = function(self, params)
  if params then
    self._reddotType = params.reddotType or EReddotType.None
    self._playInAnim = params.playInAnim == nil and true or params.playInAnim
    self._inAnimDelay = params.inAnimDelay or 0
  else
    self._reddotType = EReddotType.None
    self._playInAnim = true
    self._inAnimDelay = 0
  end
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ReddotDotBase.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:OnShowBegin]
ReddotDotBase.OnShowBegin = function(self)
  if self.PlayAnim then
    self:PlayAnim()
  end
end

-- Original source @ReddotDotBase.lua, lines 33-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:PlayAnim]
ReddotDotBase.PlayAnim = function(self)
  if self._playInAnim then
    if self.SetRenderOpacity then
      self:SetRenderOpacity(0)
    end
    if self.inAnimHandle then
      Timer.CancelDelay(self.inAnimHandle)
    end
    self.inAnimHandle = Timer.DelayCall(self._inAnimDelay, function()
      self:PlayInAnim()
    end, self)
  elseif self.Anim_Loop then
    self:PlayWidgetAnimAt(self.Anim_Loop, 0, 0, EUMGSequencePlayMode.Forward, 1)
  end
end

-- Original source @ReddotDotBase.lua, lines 49-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:PlayInAnim]
ReddotDotBase.PlayInAnim = function(self)
  if not isvalid(self.__cppinst) then
    logwarning("ReddotDotBase:PlayInAnim self._cppinst is invalid")
    return
  end
  if self.SetRenderOpacity then
    self:SetRenderOpacity(1)
  end
  self:PlayWidgetAnimAt(self.Anim_In, 0, 1, EUMGSequencePlayMode.Forward, 1)
end

-- Original source @ReddotDotBase.lua, lines 59-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:OnAnimFinished]
ReddotDotBase.OnAnimFinished = function(self, anim)
  if anim == self.Anim_In and self.Anim_Loop then
    self:PlayWidgetAnimAt(self.Anim_Loop, 0, 0, EUMGSequencePlayMode.Forward, 1)
  end
end

-- Original source @ReddotDotBase.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:SetInstanceId]
ReddotDotBase.SetInstanceId = function(self, instanceId)
  if instanceId then
    self.instanceId = instanceId
  else
    logerror("ReddotDotBase:SetChildInstanceId(instanceId) instanceID为 nil")
  end
end

-- Original source @ReddotDotBase.lua, lines 75-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:SetAbsPos]
ReddotDotBase.SetAbsPos = function(self, newPos)
  self.Slot:SetOffsets(FMargin(0, -newPos.Y, -newPos.X, 0))
end

-- Original source @ReddotDotBase.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:OnHideBegin]
ReddotDotBase.OnHideBegin = function(self)
  loginfo("ReddotDotBase:OnHideBegin")
end

-- Original source @ReddotDotBase.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.UI.ReddotDotBase][string:Destroy]
ReddotDotBase.Destroy = function(self)
  if self.inAnimHandle then
    Timer.CancelDelay(self.inAnimHandle)
    self.inAnimHandle = nil
  end
end

return ReddotDotBase
