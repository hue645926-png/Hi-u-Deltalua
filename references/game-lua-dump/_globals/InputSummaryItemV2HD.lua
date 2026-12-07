-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @InputSummaryItemV2HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputSummaryItemV2HD = {}

-- Original source @InputSummaryItemV2HD.lua, lines 29-43.
-- First live path: PRIMARY.debug.registry[number:23390]
InputSummaryItemV2HD.InputSummaryItemV2HD = function(self)
  if IsHD() and WidgetUtil.IsGamepad() and not self._bShowGamepadHoverHint then
    return
  end
  self._hTips = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonHDKeyTips_V1,
      data = {
        actionName = self._actionName,
        bUIOnly = true,
        bHideKeyIcon = self._tipsHideKeyIcon
      }
    }
  }, self._wtTipsAnchor)
end

-- Original source @InputSummaryItemV2HD.lua, lines 45-50.
-- First live path: PRIMARY.debug.registry[number:23392]
InputSummaryItemV2HD.InputSummaryItemV2HD__L45_50 = function(self)
  if self._hTips then
    Module.CommonTips:RemoveAssembledTips(self._hTips, self._wtTipsAnchor)
    self._hTips = nil
  end
end

-- Original source @InputSummaryItemV2HD.lua, lines 52-60.
-- First live path: PRIMARY.debug.registry[number:23388]
InputSummaryItemV2HD.InputSummaryItemV2HD__L52_60 = function(self)
  if self:IsCanBeClicked() then
    if self._eventProxy then
      self._eventProxy()
    end
  else
    self:_OnCheckFailed()
  end
end

return InputSummaryItemV2HD
