-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SocialModule.Logic.SocialLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SocialLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnTeammateMapDownloaded].<upvalue:loginfo>
SocialLogic.OnTeammateMapDownloaded = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnTeammateMapDownloaded].<upvalue:logwarning>
SocialLogic.OnTeammateMapDownloaded__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:QQInviteReq].<upvalue:logerror>
SocialLogic.QQInviteReq = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return SocialLogic
