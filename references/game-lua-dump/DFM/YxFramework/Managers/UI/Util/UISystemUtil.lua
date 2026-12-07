-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Util.UISystemUtil
-- Debug sources: @UISystemUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISystemUtil = {}

-- Original source @UISystemUtil.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UISystemUtil][string:OpenWeb]
UISystemUtil.OpenWeb = function(url)
  UKismetSystemLibrary.LaunchUrl(url)
end

return UISystemUtil
