-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.OpActXunYouClubModule.OpActXunYouClubModule
-- Debug sources: @OpActXunYouClubModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OpActXunYouClubModule = {}

-- Original source @OpActXunYouClubModule.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXunYouClubModule.OpActXunYouClubModule][string:OnInitModule]
OpActXunYouClubModule.OnInitModule = function(self)
end

-- Original source @OpActXunYouClubModule.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXunYouClubModule.OpActXunYouClubModule][string:OnDestroyModule]
OpActXunYouClubModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @OpActXunYouClubModule.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXunYouClubModule.OpActXunYouClubModule][string:OnGameFlowChangeLeave]
OpActXunYouClubModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @OpActXunYouClubModule.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXunYouClubModule.OpActXunYouClubModule][string:DoSomeThing]
OpActXunYouClubModule.DoSomeThing = function(self, ...)
end

-- Original source @OpActXunYouClubModule.lua, lines 82-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.OpActXunYouClubModule.OpActXunYouClubModule][string:OpenXunYouClub]
OpActXunYouClubModule.OpenXunYouClub = function(self)
  local webUrl = Module.NetworkBusiness:GetWebUIUrl(Module.NetworkBusiness.Config.OpenXunYouPosition.OpAct)
  Module.GCloudSDK:OpenUrl(webUrl, 3, false, true, "", false)
end

return OpActXunYouClubModule
