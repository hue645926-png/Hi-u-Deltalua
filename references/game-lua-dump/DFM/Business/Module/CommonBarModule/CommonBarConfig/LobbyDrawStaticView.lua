-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.CommonBarConfig
-- Debug sources: @LobbyDrawStaticView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarConfig = {}

-- Original source @LobbyDrawStaticView.lua, lines 137-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:2][string:reddotTrieTabRegItem][string:reddotDataConfigWithStyleList][number:1][string:reddotStyle][string:fPlaceOperation]
CommonBarConfig.reddotDataConfigWithStyleList_reddotStyle_fPlaceOperation = function(reddot)
  local anchors = FAnchors()
  anchors.Minimum = FVector2D(1, 0)
  anchors.Maximum = FVector2D(1, 0)
  local canvasSlot = reddot.Slot
  canvasSlot:SetAnchors(anchors)
  canvasSlot:SetPosition(FVector2D(0, 0))
  canvasSlot:SetAlignment(FVector2D(1, 0))
end

return CommonBarConfig
