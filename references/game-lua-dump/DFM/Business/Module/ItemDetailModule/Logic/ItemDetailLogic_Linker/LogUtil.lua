-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailLogic_Linker = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnAssemblyBtnClicked].<upvalue:loginfo>
ItemDetailLogic_Linker.OnAssemblyBtnClicked = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnPlayPokerBtnClicked].<upvalue:logwarning>
ItemDetailLogic_Linker.OnPlayPokerBtnClicked = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CreateItemDetailBtns].<upvalue:logerror>
ItemDetailLogic_Linker.CreateItemDetailBtns = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ItemDetailLogic_Linker
