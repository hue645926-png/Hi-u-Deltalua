-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2_SmallTip
-- Debug sources: @Assembled_CommonKeyTips_V2_SmallTip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonKeyTips_V2_SmallTip = {}

-- Original source @Assembled_CommonKeyTips_V2_SmallTip.lua, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2_SmallTip][string:Ctor]
Assembled_CommonKeyTips_V2_SmallTip.Ctor = function(self)
  self._wtTextSmallTip = self:Wnd("_wtTextSmallTip", UITextBlock)
  self.defaultFontStyleID = self._wtTextSmallTip:GetFontStyleID()
  self.defaultstyleRowID = self._wtTextSmallTip.TableRowID
end

-- Original source @Assembled_CommonKeyTips_V2_SmallTip.lua, lines 18-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2_SmallTip][string:OnInitExtraData]
Assembled_CommonKeyTips_V2_SmallTip.OnInitExtraData = function(self, data)
  self._wtTextSmallTip:SetText(data.smallTip)
  UTextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtTextSmallTip, setdefault(data.styleRowId, self.defaultstyleRowID))
  self._wtTextSmallTip:SetFontStyleID(setdefault(data.fontStyleId, self.defaultFontStyleID))
end

-- Original source @Assembled_CommonKeyTips_V2_SmallTip.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2_SmallTip][string:OnDeactivate]
Assembled_CommonKeyTips_V2_SmallTip.OnDeactivate = function(self)
end

return Assembled_CommonKeyTips_V2_SmallTip
