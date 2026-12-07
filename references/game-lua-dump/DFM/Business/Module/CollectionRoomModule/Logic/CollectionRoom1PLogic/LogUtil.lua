-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoom1PLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitFashion].<upvalue:loginfo>
CollectionRoom1PLogic.InitFashion = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitFashion].<upvalue:logwarning>
CollectionRoom1PLogic.InitFashion__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoom1PLogic][string:_InitEquipment].<upvalue:logerror>
CollectionRoom1PLogic.InitEquipment = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return CollectionRoom1PLogic
