-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Logic.BanViewLogic
-- Debug sources: @BanViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BanViewLogic = {}

-- Original source @BanViewLogic.lua, lines 9-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.BanViewLogic][string:OnClientPlayerMatchOver]
BanViewLogic.OnClientPlayerMatchOver = function(Reason)
  if Reason == 8 then
    Facade.UIManager:AsyncShowUI(UIName2ID.BanView, nil, nil)
  end
end

-- Original source @BanViewLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.BanViewLogic][string:AddListeners]
BanViewLogic.AddListeners = function()
  UDFMGameplayDelegates.Get(GetGameInstance()).OnClientPlayerMatchOver:Add(BanViewLogic.OnClientPlayerMatchOver)
end

-- Original source @BanViewLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Logic.BanViewLogic][string:RemoveListeners]
BanViewLogic.RemoveListeners = function()
  UDFMGameplayDelegates.Get(GetGameInstance()).OnClientPlayerMatchOver:Remove(BanViewLogic.OnClientPlayerMatchOver)
end

return BanViewLogic
