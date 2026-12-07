-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2
-- Debug sources: @HDBattlefieldUINavLogic2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDBattlefieldUINavLogic2 = {}

-- Original source @HDBattlefieldUINavLogic2.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:contents][number:19][string:openFunc]
HDBattlefieldUINavLogic2.Init_contents_openFunc = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.BattlefieldEntryMainPanel)
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:idFunc]
HDBattlefieldUINavLogic2.Init_idFunc = function()
  return UIName2ID.BattlefieldEntryMainPanel
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:1][string:logBtnClick]
HDBattlefieldUINavLogic2.Init_logBtnClick = function()
  LogAnalysisTool.SignButtonClicked(10120001)
  logerror("[TopBar]  mp click start")
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:2][string:contents][number:69][string:openFunc]
HDBattlefieldUINavLogic2.Init_contents_openFunc__L32_34 = function()
  Module.ArmedForce:ShowMainMPPanel()
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:2][string:logBtnClick]
HDBattlefieldUINavLogic2.Init_logBtnClick__L41_44 = function()
  LogAnalysisTool.SignButtonClicked(10120002)
  logerror("[TopBar] mp click equip")
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:3][string:contents][number:51][string:openFunc]
HDBattlefieldUINavLogic2.Init_contents_openFunc__L50_53 = function()
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemHeroLobby, UIName2ID.HeroMainPanel)
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:3][string:logBtnClick]
HDBattlefieldUINavLogic2.Init_logBtnClick__L80_83 = function()
  LogAnalysisTool.SignButtonClicked(10120003)
  logerror("[TopBar] mp click hero")
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 89-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:contents][number:1735][string:openFunc]
HDBattlefieldUINavLogic2.Init_contents_openFunc__L89_93 = function()
  Module.Vehicle:OpenInspectorMainUI()
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:4][string:logBtnClick]
HDBattlefieldUINavLogic2.Init_logBtnClick__L100_103 = function()
  LogAnalysisTool.SignButtonClicked(10120024)
  logerror("[TopBar] mp click Vehicle")
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init].<upvalue:_primaryTabGroupInfos>[number:5][string:contents][number:1736][string:openFunc]
HDBattlefieldUINavLogic2.Init_contents_openFunc__L110_112 = function()
  Module.Armory:OpenArmoryWindow()
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:PreloadUIAssets]
HDBattlefieldUINavLogic2.PreloadUIAssets = function()
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 200-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:OnStackViewChange]
HDBattlefieldUINavLogic2.OnStackViewChange = function(operaViewId, operaAction)
  if not Module.CommonBar:IsChangingPrimaryTab() then
  end
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 210-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Init]
HDBattlefieldUINavLogic2.Init = function()
  _bMainTabViewOpened = false
  Module.CommonBar:SetTopbarGameMode(1)
  Module.CommonBar:SetPrimaryTabInfoHD(_primaryTabGroupInfos)
  Module.CommonBar:SetPrimaryTabNavActionsHD({})
  if _hOnStackViewChange then
    Facade.UIManager.Events.evtStackUIChanged:RemoveListenerByHandle(_hOnStackViewChange)
    _hOnStackViewChange = nil
  end
  logwarning("traceback HDBattlefieldUINavLogic.Init()")
  _hOnStackViewChange = Facade.UIManager.Events.evtStackUIChanged:AddListener(HDBattlefieldUINavLogic.OnStackViewChange)
end

-- Original source @HDBattlefieldUINavLogic2.lua, lines 236-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.Logic.HDBattlefieldUINavLogic2][string:Uninit]
HDBattlefieldUINavLogic2.Uninit = function()
  _bMainTabViewOpened = false
  Module.BattlefieldEntry.Config.evtTopBarMpBeforeUnInit:Invoke()
  Module.CommonBar:SetPrimaryTabInfoHD(nil)
  Module.CommonBar:SetPersistentNavActionsHD({})
  Module.CommonBar:SetPrimaryTabNavActionsHD({})
  Module.CommonBar:SetTopbarGameMode(0)
  logwarning("traceback HDBattlefieldUINavLogic.Uninit()")
  if _hOnStackViewChange then
    Facade.UIManager.Events.evtStackUIChanged:RemoveListenerByHandle(_hOnStackViewChange)
    _hOnStackViewChange = nil
  end
end

return HDBattlefieldUINavLogic2
