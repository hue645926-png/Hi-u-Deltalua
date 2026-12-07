-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent
-- Debug sources: @IVQualityComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVQualityComponent = {}

-- Original source @IVQualityComponent.lua, lines 30-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:Ctor]
IVQualityComponent.Ctor = function(self)
  self._bChecked = false
  self._quality = 0
  self._wtBottomLine = self:Wnd("wtBottomLine", UIImage)
  self._wtColorRoot = self:Wnd("wtColorRoot", UIWidgetBase)
  self._wtArrowIcon_1 = self:Wnd("wtArrowIcon_1", UIImage)
  self._canvasPanel_Root = self:Wnd("CanvasPanel_Root", UICanvasPanel)
  self._guid4LootingShowAll = 0
  self._timer = nil
  self._showAllComp = nil
end

-- Original source @IVQualityComponent.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:OnHide]
IVQualityComponent.OnHide = function(self)
  self:_InternalRemoveGlobalComponents()
end

-- Original source @IVQualityComponent.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:OnEnableComponent]
IVQualityComponent.OnEnableComponent = function(self, bEnable)
  if not bEnable then
    self:_InternalRemoveGlobalComponents()
  end
end

-- Original source @IVQualityComponent.lua, lines 65-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:BindItem]
IVQualityComponent.BindItem = function(self, item)
  IVComponentBase.BindItem(self, item)
  self:_InternalRemoveGlobalComponents()
end

-- Original source @IVQualityComponent.lua, lines 72-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:RefreshComponent]
IVQualityComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  self:SelfHitTestInvisible()
  local itemFeature = self._item and self._item:GetFeature()
  local isWeapon = itemFeature and itemFeature.IsWeapon and itemFeature:IsWeapon() and self._item.itemSubType ~= ItemConfig.EWeaponItemType.Melee
  local isAdapter = itemFeature and itemFeature.IsAdapter and itemFeature:IsAdapter()
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if self:IsSpecialQuality() or currentGameFlow == EGameFlowStageType.Lobby and isAdapter then
    self:Collapsed()
    return
  end
  local quality = self._item.quality
  if isWeapon then
    local weaponDesc = self._item:GetRawDescObj()
    local skinid = weaponDesc and weaponDesc:GetSkinInfo() and weaponDesc:GetSkinInfo().SkinId
    local bShowWeaponQuality = skinid and skinid ~= 0 and self:IsCommonItemView()
    if not bShowWeaponQuality or currentGameFlow == EGameFlowStageType.Lobby then
      self:Collapsed()
      return
    elseif skinid ~= 0 then
      local skinInfo = ItemConfigTool.GetItemConfigById(skinid)
      quality = skinInfo and skinInfo.quality or quality
    end
  end
  self._quality = quality
  if 0 < quality then
    self:SetCppValue("BpType", quality - 1)
    self:BP_SetType()
    self:SelfHitTestInvisible()
  else
    self:Collapsed()
  end
end

-- Original source @IVQualityComponent.lua, lines 116-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:RefreshByQuality]
IVQualityComponent.RefreshByQuality = function(self, quality)
  self._quality = quality
  if 0 < quality then
    ItemConfigTool.SetQualityColorByQuality(self._wtBottomLine, quality)
    ItemConfigTool.SetQualityColorByQuality(self._wtArrowIcon_1, quality)
  else
    self:Collapsed()
  end
end

-- Original source @IVQualityComponent.lua, lines 128-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:RefreshByID]
IVQualityComponent.RefreshByID = function(self, id)
  local quality = ItemConfigTool.GetItemQuality(id)
  self:RefreshByQuality(quality)
end

-- Original source @IVQualityComponent.lua, lines 133-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:PlayQualityAnim]
IVQualityComponent.PlayQualityAnim = function(self)
  if self._quality <= 3 then
  else
    self:PlayWidgetAnim(self.Ani_looting)
  end
end

-- Original source @IVQualityComponent.lua, lines 141-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:PlaySearchAnim]
IVQualityComponent.PlaySearchAnim = function(self, fullSearchTime)
  local anim = self.Ani_looting_shaoguang
  local sourceAnimTime = anim:GetEndTime() - anim:GetStartTime()
  local animSpeed = fullSearchTime / sourceAnimTime
  self:PlayWidgetAnim(anim, 1, EUMGSequencePlayMode.Forward, animSpeed)
end

-- Original source @IVQualityComponent.lua, lines 150-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:PlaySearchDoneAnim]
IVQualityComponent.PlaySearchDoneAnim = function(self)
  if not self._item then
    self:_InternalRemoveGlobalComponents()
    return
  end
  local quality = self._item.quality
  local bPlayAnimation = IVQualityLootingShowAllComponent.GetIsPlayAnimationFromQuality(quality)
  if not bPlayAnimation then
    self:_InternalRemoveGlobalComponents()
    return
  end
  local component = self:AddShowAllComponent()
  if isvalid(component) then
    component:BindItem(self._item)
    component:SetParent(self)
    component:SetComponentFullSize()
    Timer.CancelDelay(self._timer)
    self._timer = Timer.DelayCall(component:PlayAnimation_LootingShowAll(quality), self._InternalRemoveGlobalComponents, self)
  end
end

-- Original source @IVQualityComponent.lua, lines 176-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:_InternalRemoveGlobalComponents]
IVQualityComponent.InternalRemoveGlobalComponents = function(self)
  Timer.CancelDelay(self._timer)
  self._timer = nil
  if CommonWidgetConfig.bUseIVCompPool then
    if iscppvalid(self._showAllComp) and iscppvalid(self._canvasPanel_Root) and self._canvasPanel_Root.RemoveChild then
      self._canvasPanel_Root:RemoveChild(self._showAllComp)
      Module.CommonWidget:FreeIVComp(self._showAllComp, UIName2ID.IVQualityLootingShowAllComponent)
      self._showAllComp = nil
    end
  else
    self:RemoveGlobalRegisterSubUI(IVQualityLootingShowAllComponentID)
    if isvalid(self._canvasPanel_Root) and self._canvasPanel_Root.GetAllChildren then
      for _, child in ipairs(self._canvasPanel_Root:GetAllChildren()) do
        if child._cname == "IVQualityLootingShowAllComponent" then
          logerror("[before] IVQualityComponent:_InternalRemoveGlobalComponents still a child of", child, self._item.name, self._item.gid)
          self._canvasPanel_Root:RemoveChild(child)
          trycall(Facade.UIManager.CloseUI, Facade.UIManager, child)
        end
      end
      for _, child in ipairs(self._canvasPanel_Root:GetAllChildren()) do
        if child._cname == "IVQualityLootingShowAllComponent" then
          logerror("[after] IVQualityComponent:_InternalRemoveGlobalComponents still a child of", child, self._item.name, self._item.gid)
        end
      end
    end
  end
end

-- Original source @IVQualityComponent.lua, lines 208-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent][string:AddShowAllComponent]
IVQualityComponent.AddShowAllComponent = function(self)
  if CommonWidgetConfig.bUseIVCompPool then
    if not self._showAllComp then
      self._showAllComp = Module.CommonWidget:ObtainIVComp(UIName2ID.IVQualityLootingShowAllComponent)
      self._canvasPanel_Root:AddChild(self._showAllComp)
    end
    return self._showAllComp
  else
    return self:AddGlobalRegisterSubUI(IVQualityLootingShowAllComponentID, UIName2ID.IVQualityLootingShowAllComponent, true, self._canvasPanel_Root)
  end
end

return IVQualityComponent
