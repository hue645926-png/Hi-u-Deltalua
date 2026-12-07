-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIButton = {}

-- Original source @UIButton.lua, lines 12-32.
-- First live path: PRIMARY._G[string:UIButton][string:Ctor]
UIButton.UIButton_Ctor = function(self)
  self._bIsRawButton = true
  self._defaultSound = GlobalUIAudioRes.UIClick
  self._bPlaySound = true
  local cppIns = self.__cppinst
  local btnCppIns = cppIns
  if cppIns[BP_BTN_NAME] then
    self._bIsRawButton = false
    btnCppIns = cppIns[BP_BTN_NAME]
  end
  self:Event("OnClicked", self.PlayBtnSound, self)
  self:Event("OnClicked", self.ProcessGuide, self)
  if btnCppIns and btnCppIns.bIsPlayDefaultSound == false then
    self._bPlaySound = false
  end
end

-- Original source @UIButton.lua, lines 34-35.
-- First live path: PRIMARY._G[string:UIButton][string:Destroy]
UIButton.UIButton_Destroy = function(self)
end

-- Original source @UIButton.lua, lines 41-54.
-- First live path: PRIMARY._G[string:UIButton][string:SetIsEnabled]
UIButton.UIButton_SetIsEnabled = function(self, bEnabled)
  local cppIns = self.__cppinst
  if cppIns then
    local btnCppIns = cppIns
    if cppIns then
      if not self._bIsRawButton then
        btnCppIns = cppIns[BP_BTN_NAME]
      end
      if btnCppIns then
        btnCppIns:SetIsEnabled(bEnabled)
      end
    end
  end
end

-- Original source @UIButton.lua, lines 56-70.
-- First live path: PRIMARY._G[string:UIButton][string:GetIsEnabled]
UIButton.UIButton_GetIsEnabled = function(self)
  local cppIns = self.__cppinst
  if cppIns then
    local btnCppIns = cppIns
    if cppIns then
      if not self._bIsRawButton then
        btnCppIns = cppIns[BP_BTN_NAME]
      end
      if btnCppIns then
        return btnCppIns.bIsEnabled
      end
    end
  end
  return false
end

-- Original source @UIButton.lua, lines 73-75.
-- First live path: PRIMARY._G[string:UIButton][string:OverLoadSound]
UIButton.UIButton_OverLoadSound = function(self, soundEvtName)
  self._defaultSound = soundEvtName
end

-- Original source @UIButton.lua, lines 78-80.
-- First live path: PRIMARY._G[string:UIButton][string:CloseDefaultSound]
UIButton.UIButton_CloseDefaultSound = function(self)
  self._bPlaySound = false
end

-- Original source @UIButton.lua, lines 83-85.
-- First live path: PRIMARY._G[string:UIButton][string:OpenDefaultSound]
UIButton.UIButton_OpenDefaultSound = function(self)
  self._bPlaySound = true
end

-- Original source @UIButton.lua, lines 87-91.
-- First live path: PRIMARY._G[string:UIButton][string:PlayBtnSound]
UIButton.UIButton_PlayBtnSound = function(self)
  if self._bPlaySound then
    Facade.SoundManager:PlayUIAudioEvent(self._defaultSound)
  end
end

-- Original source @UIButton.lua, lines 94-96.
-- First live path: PRIMARY._G[string:UIButton][string:SetGuideEventOnClick]
UIButton.UIButton_SetGuideEventOnClick = function(self, event)
  self._guideEventOnClick = event
end

-- Original source @UIButton.lua, lines 99-101.
-- First live path: PRIMARY._G[string:UIButton][string:SetIsTriggerGuideEvent]
UIButton.UIButton_SetIsTriggerGuideEvent = function(self, bTrigger)
  self._bTriggerGuideEvent = bTrigger
end

-- Original source @UIButton.lua, lines 103-107.
-- First live path: PRIMARY._G[string:UIButton][string:ProcessGuide]
UIButton.UIButton_ProcessGuide = function(self)
  if self._bTriggerGuideEvent then
    self._guideEventOnClick:Invoke()
  end
end

return UIButton
