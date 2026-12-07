-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InsuranceModule.InsuranceModule
-- Debug sources: @InsuranceModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InsuranceModule = {}

-- Original source @InsuranceModule.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceModule][string:OpenInsuranceMainPanel]
InsuranceModule.OpenInsuranceMainPanel = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.InsuranceMainView)
  Server.InsuranceServer:SetShowNewBatchTip(false)
end

-- Original source @InsuranceModule.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceModule][string:GetInsuranceRedDot]
InsuranceModule.GetInsuranceRedDot = function(self)
  return Server.InsuranceServer:ShouldShowNewBatchTip()
end

-- Original source @InsuranceModule.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceModule][string:OnDestroyModule]
InsuranceModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @InsuranceModule.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceModule][string:OnGameFlowChangeEnter]
InsuranceModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    Server.InsuranceServer:SendGetHasNewBatchReq()
  end
end

-- Original source @InsuranceModule.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceModule][string:Jump]
InsuranceModule.Jump = function(self)
  local openUINavIdList = {}
  self:OpenInsuranceMainPanel()
  table.insert(openUINavIdList, UIName2ID.InsuranceMainView)
  return openUINavIdList
end

-- Original source @InsuranceModule.lua, lines 41-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InsuranceModule.InsuranceModule][string:SelectedAndInvoke]
InsuranceModule.SelectedAndInvoke = function(self, itemBase, bShowDetail)
  self._insuranceItem = Server.InsuranceServer:GetItem(itemBase.gid)
  Module.CommonWidget:SetItemMultiSelected(itemBase, Module.Insurance.Field:GetSingleBuyItem(itemBase.gid), true)
  Module.Insurance.Config.evtInsuranceItemSelected:Invoke(itemBase.gid, self._insuranceItem._matchId)
  if bShowDetail then
    Module.Insurance.Config.evtInsuranceBroadCast2ItemDetailView:Invoke(itemBase, Module.Insurance.Field:GetSingleBuyItem(itemBase.gid))
  end
end

return InsuranceModule
