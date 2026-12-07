-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.HD.Assembled_CommonHDKeyTips_V1
-- Debug sources: @Assembled_CommonHDKeyTips_V1.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonHDKeyTips_V1 = {}

-- Original source @Assembled_CommonHDKeyTips_V1.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.Assembled_CommonHDKeyTips_V1][string:Ctor]
Assembled_CommonHDKeyTips_V1.Ctor = function(self)
  self._keyIconBoxText = self:Wnd("WBP_CommonKeyIconBoxText", HDKeyIconBoxText)
end

-- Original source @Assembled_CommonHDKeyTips_V1.lua, lines 18-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.Assembled_CommonHDKeyTips_V1][string:OnInitExtraData]
Assembled_CommonHDKeyTips_V1.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  local summary = data
  self.summary = summary
  self:_OnSummaryUpdated()
  if summary and not summary.bUIOnly and summary.func then
    self._hAction = self:AddInputActionBinding(summary.actionName, EInputEvent.IE_Pressed, summary.func, summary.caller, EDisplayInputActionPriority.UI_Tip)
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    local mapping = inputMonitor:GetBestKeyMappingForDisplayAction(summary.actionName)
    if self._keyIconBoxText then
      if mapping.bHold then
        self._keyIconBoxText:SetLongPressBinding(self._hAction, self, summary.actionName)
      else
        self._keyIconBoxText:HideLongPressKeyIconState()
      end
    end
  end
end

-- Original source @Assembled_CommonHDKeyTips_V1.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.Assembled_CommonHDKeyTips_V1][string:OnShowBegin]
Assembled_CommonHDKeyTips_V1.OnShowBegin = function(self)
  Assembled_CommonTipsItem.OnShowBegin(self)
  self:_OnSummaryUpdated()
end

-- Original source @Assembled_CommonHDKeyTips_V1.lua, lines 54-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.Assembled_CommonHDKeyTips_V1][string:_OnSummaryUpdated]
Assembled_CommonHDKeyTips_V1.OnSummaryUpdated = function(self)
  if self.summary then
    local summary = self.summary
    if self._keyIconBoxText then
      self._keyIconBoxText:SetDisplayActionData(summary.actionName, summary.bHideKeyIcon == true, false, summary.optionalStr)
      if summary.type then
        self._keyIconBoxText:SetType(summary.type)
      else
        self._keyIconBoxText:SetType(1)
      end
    end
  end
end

-- Original source @Assembled_CommonHDKeyTips_V1.lua, lines 78-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.Assembled_CommonHDKeyTips_V1][string:OnHide]
Assembled_CommonHDKeyTips_V1.OnHide = function(self)
  if self._hAction then
    self:RemoveInputActionBinding(self._hAction)
    self._hAction = nil
  end
  self.summary = nil
end

return Assembled_CommonHDKeyTips_V1
