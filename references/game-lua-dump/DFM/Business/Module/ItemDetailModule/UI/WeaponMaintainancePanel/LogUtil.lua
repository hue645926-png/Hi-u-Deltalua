-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.WeaponMaintainancePanel
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponMaintainancePanel = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponMaintainancePanel][string:OnInitExtraData].<upvalue:logwarning>
WeaponMaintainancePanel.OnInitExtraData = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return WeaponMaintainancePanel
