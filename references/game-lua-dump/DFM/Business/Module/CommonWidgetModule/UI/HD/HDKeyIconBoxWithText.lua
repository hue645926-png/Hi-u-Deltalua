-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxWithText
-- Debug sources: @HDKeyIconBoxWithText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDKeyIconBoxWithText = {}

-- Original source @HDKeyIconBoxWithText.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxWithText][string:Ctor]
HDKeyIconBoxWithText.Ctor = function(self)
  self._wtLeftText = self:Wnd("wtLeftText", UITextBlock)
  self._wtRightText = self:Wnd("wtRightText", UITextBlock)
  self._wtKeyIcon = self:Wnd("wtKeyIcon", HDKeyIconBox)
end

-- Original source @HDKeyIconBoxWithText.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxWithText][string:InitByConfig]
HDKeyIconBoxWithText.InitByConfig = function(self, config)
  if config.bDisplayInput then
    self:InitCustom_DisplayInputAction(config.ActionOrAxisName, config.LeftText, config.RightText)
  else
    self:InitCustom(config.ActionOrAxisName, config.LeftText, config.RightText)
  end
end

-- Original source @HDKeyIconBoxWithText.lua, lines 29-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxWithText][string:InitCustom]
HDKeyIconBoxWithText.InitCustom = function(self, actionOrAxisName, leftText, rightText)
  self._wtKeyIcon:InitByActionOrAxisName(actionOrAxisName, 0.0, true, -1, false)
  if leftText then
    self._wtLeftText:SelfHitTestInvisible()
    self._wtLeftText:SetText(leftText)
  else
    self._wtLeftText:Collapsed()
  end
  if rightText then
    self._wtRightText:SelfHitTestInvisible()
    self._wtRightText:SetText(rightText)
  else
    self._wtRightText:Collapsed()
  end
end

-- Original source @HDKeyIconBoxWithText.lua, lines 47-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBoxWithText][string:InitCustom_DisplayInputAction]
HDKeyIconBoxWithText.InitCustom_DisplayInputAction = function(self, displayInputActionName, leftText, rightText)
  self._wtKeyIcon:InitByDisplayInputActionName(displayInputActionName, true, 0, false)
  if leftText then
    self._wtLeftText:SelfHitTestInvisible()
    self._wtLeftText:SetText(leftText)
  else
    self._wtLeftText:Collapsed()
  end
  if rightText then
    self._wtRightText:SelfHitTestInvisible()
    self._wtRightText:SetText(rightText)
  else
    self._wtRightText:Collapsed()
  end
end

return HDKeyIconBoxWithText
