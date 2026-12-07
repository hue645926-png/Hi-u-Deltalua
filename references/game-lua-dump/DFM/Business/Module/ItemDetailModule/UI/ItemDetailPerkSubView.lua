-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailPerkSubView
-- Debug sources: @ItemDetailPerkSubView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailPerkSubView = {}

-- Original source @ItemDetailPerkSubView.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPerkSubView][string:Ctor]
ItemDetailPerkSubView.Ctor = function(self)
end

-- Original source @ItemDetailPerkSubView.lua, lines 22-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPerkSubView][string:OnClicked]
ItemDetailPerkSubView.OnClicked = function(self)
  BasePerkView.OnClicked(self)
  if Module.ArmedForce.CheckIsOutFitting() then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.OutfitCantOpPerk)
    return
  end
  if not self._refWeapon.InSlot then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.CannotOpPerk)
    return
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckIsInFrontEnd(curGameFlow) then
    local function fPerkSelectWindowLoaded(window)
      window:InitDataByWeaponItem(self._refWeapon)
    end
    
    Module.Inventory:ShowPerkSelectWindow(fPerkSelectWindowLoaded)
  end
end

return ItemDetailPerkSubView
