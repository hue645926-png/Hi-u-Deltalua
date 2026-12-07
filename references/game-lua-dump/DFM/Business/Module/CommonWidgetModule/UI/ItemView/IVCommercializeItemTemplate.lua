-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate
-- Debug sources: @IVCommercializeItemTemplate.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVCommercializeItemTemplate = {}

-- Original source @IVCommercializeItemTemplate.lua, lines 21-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:Ctor]
IVCommercializeItemTemplate.Ctor = function(self)
  self._wtItemBg = self:Wnd("wtItemBg", UIWidgetBase)
  self._wtItemQuality = self:Wnd("wtItemQuality", UIWidgetBase)
  self._wtCializeItemsShading = self:Wnd("wtCializeItemShading", IVCommercializeShadingComponent)
  self._wtCializeItemsIcon = self:Wnd("wtCializeItemsIcon", UIWidgetBase)
  self._wtPressedBg = self:Wnd("wtPressedBg", UIImage)
  self.itemviewMode = CommonWidgetConfig.EIVItemViewMode.CommonViewItemView
  self:RegisterComponent(EComp.ItemBg, self._wtItemBg)
  self:RegisterComponent(EComp.ItemQuality, self._wtItemQuality)
  self:RegisterComponent(EComp.ItemIcon, self._wtCializeItemsIcon)
  self:RegisterComponent(EComp.ItemMark, self._wtCializeItemsShading)
  self:_InitialSetupComponents()
  if IsHD() then
    self:SetCppValue("bIsFocusable", true)
  end
  local iconComponent = self:GetComponent(EComp.ItemIcon)
  iconComponent.RTIParamData.bIsUseHighQualityIcon = true
end

-- Original source @IVCommercializeItemTemplate.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:OnShow]
IVCommercializeItemTemplate.OnShow = function(self)
end

-- Original source @IVCommercializeItemTemplate.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:OnClose]
IVCommercializeItemTemplate.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @IVCommercializeItemTemplate.lua, lines 73-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:RefreshView]
IVCommercializeItemTemplate.RefreshView = function(self)
  self:_SetItemNum()
  self:_RreshInteractionMask()
  IVTemplateBase.RefreshView(self)
end

-- Original source @IVCommercializeItemTemplate.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:RefreshCommercializeIcon]
IVCommercializeItemTemplate.RefreshCommercializeIcon = function(self)
  self.wtCommercializeIcon = self._wtCializeItemsIcon:Wnd("wtCommercializeIcon", UIImage)
  RuntimeIconTool.SetItemIcon(self.item, self.wtCommercializeIcon)
end

-- Original source @IVCommercializeItemTemplate.lua, lines 87-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:_InitialSetupComponents]
IVCommercializeItemTemplate.InitialSetupComponents = function(self)
  local function fDefaultOnClick(self)
    if self.item then
      local function fPanelLoadCallback(uiIns)
        uiIns:UpdateDetailViewPosition(self.itemDetailPanelAlignParent or self)
        
        uiIns:SetSwallowBgTouches(self._bItemDeatilPanelSwallowTouches)
        if self._additionalClickCallback then
          self._additionalClickCallback(true, uiIns)
        end
        uiIns:SetAdapterTipsShowButtonState(false)
      end
      
      local function fPanelCloseCallback()
        if self._additionalClickCallback then
          self._additionalClickCallback(false, uiIns)
        end
      end
      
      if self._itemDetailFromUIId > -1 then
        LogAnalysisTool.SetCurHaveItemDetailUI(self._itemDetailFromUIId)
      end
      Module.ItemDetail:OpenItemDetailPanel(self.item, self, nil, nil, nil, nil, fPanelLoadCallback, nil, nil, fPanelCloseCallback)
      self:SetSelected(self.item, true)
    end
  end

  local fWeakCallback = CreateCallBack(fDefaultOnClick, self)
  self:BindCustomOnClicked(fWeakCallback)
end

-- Original source @IVCommercializeItemTemplate.lua, lines 116-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:_SetItemNum]
IVCommercializeItemTemplate.SetItemNum = function(self)
  if self.item and self.item.num > 1 then
    local bottomRightComp = self:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
    bottomRightComp:SetStyle(Module.CommonWidget.Config.EIVIconTextStyle.Stack)
    self:EnableComponent(EComp.BottomRightIconText, true)
  else
    self:EnableComponent(EComp.BottomRightIconText, false)
  end
end

-- Original source @IVCommercializeItemTemplate.lua, lines 127-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:_RreshInteractionMask]
IVCommercializeItemTemplate.RreshInteractionMask = function(self)
  if self.item and HeroHelperTool.IsMultiActionType(self.item.id) then
    self:FindOrAdd(EComp.InteractionMask, UIName2ID.IVInteractionMaskComponent, EIVSlotPos.MaskLayer)
    self:EnableComponent(EComp.InteractionMask, true)
  else
    self:EnableComponent(EComp.InteractionMask, false)
  end
end

-- Original source @IVCommercializeItemTemplate.lua, lines 140-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:SetSelected]
IVCommercializeItemTemplate.SetSelected = function(self, item, bSelected)
  local bSelfSelected = false
  if item and self.item == item and bSelected then
    bSelfSelected = true
  end
  self:_SetSelected(bSelfSelected)
end

-- Original source @IVCommercializeItemTemplate.lua, lines 149-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:SetIsPressedState]
IVCommercializeItemTemplate.SetIsPressedState = function(self, bPressed)
  if bPressed then
    self._wtPressedBg:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    self._wtPressedBg:SetVisibility(ESlateVisibility.Hidden)
  end
end

-- Original source @IVCommercializeItemTemplate.lua, lines 157-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommercializeItemTemplate][string:_SetSelected]
IVCommercializeItemTemplate.SetSelected__L157_162 = function(self, bSelected)
  if bSelected then
    local selectedComp = self:FindOrAdd(EComp.ItemSelected, UIName2ID.IVItemSelectedComponent, EIVSlotPos.BgLayer)
  end
  self:EnableComponent(EComp.ItemSelected, bSelected)
end

return IVCommercializeItemTemplate
