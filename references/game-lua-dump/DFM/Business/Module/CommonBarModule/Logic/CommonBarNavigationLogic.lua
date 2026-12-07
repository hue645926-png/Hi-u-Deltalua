-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic
-- Debug sources: @CommonBarNavigationLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarNavigationLogic = {}

-- Original source @CommonBarNavigationLogic.lua, lines 101-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:BeforeJumPprocessing]
CommonBarNavigationLogic.BeforeJumPprocessing = function()
  local AssemblyMainUIInst = Facade.UIManager:GetStackUIByUINavId(UIName2ID.AssemblyMainPanel)
  local AssemblyHDMainUIInst = Facade.UIManager:GetStackUIByUINavId(UIName2ID.AssemblyHDMainPanel)
  local bIsPrepareFlow = false
  if ArmedForceMainUIInst then
    bIsPrepareFlow = ArmedForceMainUIInst:GetEnterFromType() == Module.ArmedForce.Config.EEnterFrom.PrepareFlow or ArmedForceMainUIInst:GetEnterFromType() == Module.ArmedForce.Config.EEnterFrom.Preparation
  end
  if bIsPrepareFlow then
    local curInst = Facade.UIManager:GetCurrentStackUI()
    if curInst and curInst.UINavID and (curInst.UINavID ~= UIName2ID.AssemblyMainPanel or curInst.UINavID ~= UIName2ID.AssemblyHDMainPanel) then
      Facade.UIManager:CloseUI(curInst)
    end
  else
    Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 123-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:CheckSameSys]
CommonBarNavigationLogic.CheckSameSys = function(uiNavID)
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  if currentStackUI and currentStackUI.UINavID and CommonBarNavigationLogic.SameSystemList[uiNavID] and table.contains(CommonBarNavigationLogic.SameSystemList[uiNavID], currentStackUI.UINavID) then
    return true
  end
  return false
end

-- Original source @CommonBarNavigationLogic.lua, lines 136-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnWarehouseMainBtnClicked]
CommonBarNavigationLogic.OnWarehouseMainBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.WarehouseMain) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.Inventory)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 144-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnArmedForceMainBtnClicked]
CommonBarNavigationLogic.OnArmedForceMainBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.AssemblyMainPanel) or not CommonBarNavigationLogic.CheckSameSys(UIName2ID.AssemblyHDMainPanel) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.ArmedForce)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 152-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnChooseMerchantBtnClicked]
CommonBarNavigationLogic.OnChooseMerchantBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.ShopChooseMerchantView) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.Shop)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 160-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnAuctionMainBtnClicked]
CommonBarNavigationLogic.OnAuctionMainBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.AuctionMainPanel) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.Auction)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 168-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnQuestMainBtnClicked]
CommonBarNavigationLogic.OnQuestMainBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.QuestMainPanel) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.Quest)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 176-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnWeaponAssemblyBtnClicked]
CommonBarNavigationLogic.OnWeaponAssemblyBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.GunsmithMainUI) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.Gunsmith)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 184-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnSafeHouseMainBtnClicked]
CommonBarNavigationLogic.OnSafeHouseMainBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.BlackSiteMainPanel) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.BlackSite, {nil, true})
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 192-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnSafeRoom3DProductionMainBtnClicked]
CommonBarNavigationLogic.OnSafeRoom3DProductionMainBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.BlackSiteMainPanel) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.BlackSite)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 200-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnHeroMainBtnClicked]
CommonBarNavigationLogic.OnHeroMainBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.HeroMainPanel) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.Hero)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

-- Original source @CommonBarNavigationLogic.lua, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarNavigationLogic][string:OnCollectionMainBtnClicked]
CommonBarNavigationLogic.OnCollectionMainBtnClicked = function()
  if not CommonBarNavigationLogic.CheckSameSys(UIName2ID.CollectionMainPanel) then
    Module.Jump:JumpTo(Module.Jump.Config.EJumpToModule.Collection)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.NavigationAlreadyInTheSystem)
  end
end

return CommonBarNavigationLogic
