-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemProtectionBodyPanel
-- Debug sources: @ItemProtectionBodyPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemProtectionBodyPanel = {}

-- Original source @ItemProtectionBodyPanel.lua, lines 10-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProtectionBodyPanel][string:Ctor]
ItemProtectionBodyPanel.Ctor = function(self)
  self:Wnd("wtCloseBtn", UIButton):Event("OnClicked", self._OnCloseBtnClick, self)
  self:Wnd("wtCloseBtn1", UIButton):Event("OnClicked", self._OnCloseBtnClick, self)
  self._ProtectionBoneName2Widget = {
    TopHead = {
      self._wtTopHeadImg,
      self._wtTopHeadBox
    },
    LeftHead = {
      self._wtEarImg,
      self._wtEarBox
    },
    RightHead = {
      self._wtEarImg,
      self._wtEarBox
    },
    FrontHead = {
      self._wFrontHeadImg,
      self._wtFrontHeadBox
    },
    BackHead = {
      self._wtBackHeadImg,
      self._wtBackHeadBox
    },
    LeftShoulder = {
      self._wtBodyImg,
      self._wtBodyBox
    },
    RightShoulder = {
      self._wtBodyImg,
      self._wtBodyBox
    },
    Spine = {
      self._wtBodyImg,
      self._wtBodyBox
    },
    Spine1 = {
      self._wtBodyImg,
      self._wtBodyBox
    },
    Spine2 = {
      self._wtBodyImg,
      self._wtSpineBox
    },
    RightArm = {
      self._wtArmImg,
      self._wtArmBox
    },
    LeftArm = {
      self._wtArmImg,
      self._wtArmBox
    },
    RightUpLeg = {
      self._wtLegImg,
      self._wtLegBox
    },
    LeftUpLeg = {
      self._wtLegImg,
      self._wtLegBox
    },
    Hips = {
      self._wtHipsImg,
      self._wtHipsBox
    },
    Neck = {
      self._wtNeckImg,
      self._wtNeckBox
    }
  }
end

-- Original source @ItemProtectionBodyPanel.lua, lines 35-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProtectionBodyPanel][string:OnInitExtraData]
ItemProtectionBodyPanel.OnInitExtraData = function(self, itemInfo)
  if itemInfo == nil then
    logerror(" ItemProtectionBodyPanel OnInitExtraData : itemInfo is nil")
    return
  end
  self._itemInfo = itemInfo
end

-- Original source @ItemProtectionBodyPanel.lua, lines 43-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProtectionBodyPanel][string:OnOpen]
ItemProtectionBodyPanel.OnOpen = function(self)
  if self._itemInfo.itemSubType == EEquipmentType.Helmet then
    self._wtBodyPartSwitcher:SetActiveWidgetIndex(0)
  else
    self._wtBodyPartSwitcher:SetActiveWidgetIndex(1)
  end
  for i, v in pairs(self._ProtectionBoneName2Widget) do
    v[1]:SetVisibility(ESlateVisibility.Collapsed)
    v[2]:SetVisibility(ESlateVisibility.Collapsed)
  end
  local visibleBoneWidgetsMaps = {}
  for _, protectionBoneName in ipairs(self._itemInfo:GetFeature(EFeatureType.Equipment).protectionBones) do
    local boneWidgets = self._ProtectionBoneName2Widget[protectionBoneName]
    if boneWidgets then
      if not visibleBoneWidgetsMaps[boneWidgets] then
        boneWidgets[1]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        boneWidgets[2]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        visibleBoneWidgetsMaps[boneWidgets] = true
      end
    else
      Module.CommonTips:ShowSimpleTip(string.format(Module.ItemDetail.Config.Loc.errBoneNotFound, self._itemInfo.name, self._itemInfo.id))
    end
  end
end

-- Original source @ItemProtectionBodyPanel.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProtectionBodyPanel][string:_OnCloseBtnClick]
ItemProtectionBodyPanel.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

return ItemProtectionBodyPanel
