-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Main.ArmedForceSpecialSlotView
-- Debug source: @ArmedForceSpecialSlotView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Main/ArmedForceSpecialSlotView.lua
-- Native chunk: module_bytecode/000228_ArmedForceSpecialSlotView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceViewLogic")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ArmedForceField = Module.ArmedForce.Field
local ArmedForceConfig = Module.ArmedForce.Config
local ArmedForceSpecialSlotView = ui("ArmedForceSpecialSlotView", BaseItemView)

function ArmedForceSpecialSlotView:Ctor()
  self._wtItemIcon = self:Wnd("WBP_Itemview_Image", UIWidgetBase):Wnd("ItemIcon", UIImage)
  self._wtBtn = self:Wnd("Button_125", UIButton)
  self._wtBtn:OverLoadSound(DFMAudioRes.UIUnfold)
  self._wtBtn:Event("OnClicked", self.OnSpecialSlotClicked, self)
end

function ArmedForceSpecialSlotView:OnOpen()
  self:AddListeners()
  if self.Bp_SpecialSlotType == ArmedForceConfig.ESpecialSlotType.SecondaryWeapon or self.Bp_SpecialSlotType == ArmedForceConfig.ESpecialSlotType.ThrowWeapon then
    self:OnRefreshSlot()
  else
  end
end

function ArmedForceSpecialSlotView:OnClose()
  self:RemoveAllLuaEvent()
end

function ArmedForceSpecialSlotView:AddListeners()
  if self.Bp_SpecialSlotType == ArmedForceConfig.ESpecialSlotType.SecondaryWeapon then
    self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self.OnItemMove, self)
  elseif self.Bp_SpecialSlotType == ArmedForceConfig.ESpecialSlotType.Ability then
    self:AddLuaEvent(Server.ArmedForceServer.Events.evtLastPlanChanged, self.OnAbilityNeedUpdate, self)
    self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self.OnAbilityNeedUpdate, self)
    self:AddLuaEvent(Server.HeroServer.Events.evtHeroLastAbilityChanged, self.OnAbilityNeedUpdate, self)
  elseif self.Bp_SpecialSlotType == ArmedForceConfig.ESpecialSlotType.ThrowWeapon then
    self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self.OnRefreshSlot, self)
  end
end

function ArmedForceSpecialSlotView:OnAbilityNeedUpdate()
  self:OnRefreshSlot()
end

function ArmedForceSpecialSlotView:OnItemMove(moveItemInfo)
  if not moveItemInfo or not moveItemInfo.item then
    return
  end
  local oldLoc = moveItemInfo.OldLoc
  local newLoc = moveItemInfo.NewLoc
  local itemSlot = moveItemInfo.item.InSlot
  if oldLoc and oldLoc.ItemSlot and oldLoc.ItemSlot.SlotType == ESlotType.MeleeWeapon or itemSlot and itemSlot.SlotType == ESlotType.MeleeWeapon then
    self:OnRefreshSlot()
  end
end

function ArmedForceSpecialSlotView:OnSpecialSlotClicked()
  ArmedForceConfig.evtSpecialSlotViewClicked:Invoke(self.Bp_SpecialSlotType)
end

function ArmedForceSpecialSlotView:OnRefreshSlot()
  if self.Bp_SpecialSlotType == ArmedForceConfig.ESpecialSlotType.Ability then
    local heroId = Module.Hero:GetCurShowHeroId()
    local gameMode = Server.GameModeServer:GetMainMode()
    local abilityId = Module.ArmedForce:GetHeroModeLastAbility(heroId, gameMode)
    if abilityId ~= 0 then
      self._wtItemIcon:SelfHitTestInvisible()
      local row = ArmedForceConfig.armAbilityTable[tostring(abilityId)]
      if row then
        local iconPath = row.Icon
        self._wtItemIcon:AsyncSetImagePath(iconPath, true)
      end
    else
      self._wtItemIcon:Collapsed()
    end
  elseif self.Bp_SpecialSlotType == ArmedForceConfig.ESpecialSlotType.SecondaryWeapon then
    self._item = Server.InventoryServer:GetSlot(ESlotType.MeleeWeapon):GetEquipItem()
    self._wtItemIcon:Collapsed()
    if self._item then
      RuntimeIconTool.SetItemIcon(self._item, self._wtItemIcon)
      self._wtItemIcon:SelfHitTestInvisible()
    end
  elseif self.Bp_SpecialSlotType == ArmedForceConfig.ESpecialSlotType.ThrowWeapon then
    self._wtItemIcon:Collapsed()
    local heroId = Module.Hero:GetCurShowHeroId()
    local gameMode = Server.GameModeServer:GetMainMode()
    local specialItems = Server.HeroServer:GetHeroModeSpecialItems(heroId, gameMode)
    if specialItems and specialItems[1] then
      local itemAsset = ItemConfigTool.GetItemAssetById(tonumber(specialItems[1].id))
      if itemAsset then
        self._wtItemIcon:AsyncSetImagePath(itemAsset.ItemIconPath)
        self._wtItemIcon:SelfHitTestInvisible()
        return
      else
        loginfo("ArmedForceSpecialSlotView:OnRefreshSlot 兵种特殊道具资源不存在 id=" .. specialItems[1].id)
      end
    else
      loginfo("ArmedForceSpecialSlotView:OnRefreshSlot 没有配置兵种特殊道具")
    end
  end
end

return ArmedForceSpecialSlotView
