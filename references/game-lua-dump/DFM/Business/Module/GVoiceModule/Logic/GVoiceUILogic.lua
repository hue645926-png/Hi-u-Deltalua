-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GVoiceModule.Logic.GVoiceUILogic
-- Debug sources: @GVoiceUILogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GVoiceUILogic = {}

-- Original source @GVoiceUILogic.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceUILogic][string:UpdatePanelPosition].<upvalue:log>
GVoiceUILogic.UpdatePanelPosition = function(...)
  loginfo("[GVoiceUILogic]", ...)
end

-- Original source @GVoiceUILogic.lua, lines 27-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceUILogic][string:UpdatePanelPosition]
GVoiceUILogic.UpdatePanelPosition__L27_72 = function(parentWidget, panelWidget, anchor, offsetCenter, offsetVec)
  log("GVoiceUILogic.UpdatePanelPosition")
  local widgetAlignment = anchor or FVector2D(0, 0)
  offsetCenter = offsetCenter or FVector2D(0, 0)
  if parentWidget == nil then
    return
  end
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(panelWidget)
  local detailViewX = panelWidget:GetDesiredSize().X
  local detailViewY = panelWidget:GetDesiredSize().Y
  local targetAbsolutePos = parentWidget:GetCachedGeometry():GetAbsolutePositionAtCoordinates(offsetCenter)
  local targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
  local xPos = targetLocalPosition.X
  local yPos = targetLocalPosition.Y
  local parentPosition = targetLocalPosition
  if offsetVec then
    parentPosition = parentPosition + offsetVec
  end
  panelWidget.Slot:SetAlignment(widgetAlignment)
  panelWidget.Slot:SetPosition(parentPosition)
  panelWidget:SetRenderOpacity(1)
end

-- Original source @GVoiceUILogic.lua, lines 74-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceUILogic][string:GetMicrophoneButtonImagePath]
GVoiceUILogic.GetMicrophoneButtonImagePath = function(buttonType)
  local isPress = Module.GVoice:IsPressButtonType(buttonType)
  local imagePath = ""
  if isPress then
    imagePath = Module.GVoice.Config.MicrophonePressButtonImage[buttonType]
  else
    imagePath = Module.GVoice.Config.MicrophoneButtonImage[buttonType]
  end
  imagePath = imagePath or ""
  return imagePath
end

-- Original source @GVoiceUILogic.lua, lines 86-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceUILogic][string:GetSpeakerButtonImagePath]
GVoiceUILogic.GetSpeakerButtonImagePath = function(buttonType)
  local isPress = Module.GVoice:IsPressButtonType(buttonType)
  local imagePath = Module.GVoice.Config.SpeakerButtonImage[buttonType]
  return imagePath
end

-- Original source @GVoiceUILogic.lua, lines 92-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceUILogic][string:GetButtonText]
GVoiceUILogic.GetButtonText = function(buttonType)
  local str = ""
  if buttonType == EGVoiceButtonType.Close or buttonType == EGVoiceButtonType.ClosePress then
    str = tostring(Module.GVoice.Config.Loc.GVoiceButtonText_Close)
  elseif buttonType == EGVoiceButtonType.Team or buttonType == EGVoiceButtonType.TeamPress then
    str = tostring(Module.GVoice.Config.Loc.GVoiceButtonText_Team)
  elseif buttonType == EGVoiceButtonType.All or buttonType == EGVoiceButtonType.AllPress then
    str = tostring(Module.GVoice.Config.Loc.GVoiceButtonText_All)
  elseif buttonType == EGVoiceButtonType.Camp or buttonType == EGVoiceButtonType.CampPress then
    str = tostring(Module.GVoice.Config.Loc.GVoiceButtonText_Camp)
  end
  return str
end

return GVoiceUILogic
