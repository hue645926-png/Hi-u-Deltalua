-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Component.ContainerMask
-- Debug sources: @ContainerMask.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ContainerMask = {}

-- Original source @ContainerMask.lua, lines 26-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:Ctor]
ContainerMask.Ctor = function(self)
  self._wtExpiredTxt = self:Wnd("wtExpiredTxt", UITextBlock)
  self._wtLeftBtn = self:Wnd("wtLeftBtn", DFCommonButtonOnly)
  self._wtLeftBtn:Event("OnClicked", self.LeftBtnClicked, self)
  if IsHD() then
    self._wtLeftBtn:Event("OnHovered", self.LeftBtnHovered, self)
    self._wtLeftBtn:Event("OnUnHovered", self.LeftBtnUnHovered, self)
  end
  self._wtRightBtn = self:Wnd("wtRightBtn", DFCommonButtonOnly)
  self._wtRightBtn:Event("OnClicked", self.RightBtnClicked, self)
  if IsHD() then
    self._wtRightBtn:Event("OnHovered", self.RightBtnHovered, self)
    self._wtRightBtn:Event("OnUnHovered", self.RightBtnUnHovered, self)
  end
  self._wtContainerName = self:Wnd("wtContainerName", UITextBlock)
  self._wtTipsBtn = self:Wnd("wtTipsBtn", DFCommonCheckButtonOnly)
  self._wtCutdownTxt = self:Wnd("wtCountDownTxt", UITextBlock)
  self._wtNormalTxt = self:Wnd("wtNormalTxt", UITextBlock)
  self._wtUnLockPanelTxt = self:Wnd("wtUnLockPanelTxt", UITextBlock)
  self._wtTipsBtn_1 = self:Wnd("wtTipsBtn_1", UIWidgetBase)
  self._wtGotoUnlockBtn = self:Wnd("wtGotoUnlockBtn", DFCommonButtonOnly)
  self._wtGotoUnlockBtn:Event("OnClicked", self.UnLockBtnClicked, self)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._TipsOnHover, self._TipsOnUnhovered)
  self._wtDFTipsAnchor_1 = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor_1", self._TipsOnHover_1, self._TipsOnUnhovered_1)
  self._widgetType = nil
  self._titleTxt = nil
end

-- Original source @ContainerMask.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:OnShow]
ContainerMask.OnShow = function(self)
end

-- Original source @ContainerMask.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:OnInitExtraData]
ContainerMask.OnInitExtraData = function(self, item)
  self._item = item
end

-- Original source @ContainerMask.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:HideLeftBtn]
ContainerMask.HideLeftBtn = function(self)
  self._wtLeftBtn:Collapsed()
end

-- Original source @ContainerMask.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:InitWidgetPanel]
ContainerMask.InitWidgetPanel = function(self, type, txt)
  self:SetWidgetType(type)
  self:SetWidgetTitle(txt)
end

-- Original source @ContainerMask.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetWidgetType]
ContainerMask.SetWidgetType = function(self, type)
  self._widgetType = type
  self:SetType(self._widgetType)
  self:SetType(type)
  self.hoverDescription = ContainerMask.MapSlotType2Description[type]
end

-- Original source @ContainerMask.lua, lines 110-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetWidgetTitle]
ContainerMask.SetWidgetTitle = function(self, txt)
  self._titleTxt = txt and txt or ""
  if self._widgetType == InventoryConfig.EContainerMaskType.NormalState then
    self._wtNormalTxt:SetText(self._titleTxt)
  elseif self._widgetType == InventoryConfig.EContainerMaskType.ExpiredStatus then
    self._wtExpiredTxt:SetText(self._titleTxt)
  elseif self._widgetType == InventoryConfig.EContainerMaskType.JumpState then
    self._wtUnLockPanelTxt:SetText(self._titleTxt)
  end
end

-- Original source @ContainerMask.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetExpiredTime]
ContainerMask.SetExpiredTime = function(self, timeStr)
  self._wtCutdownTxt:SetText(timeStr)
end

-- Original source @ContainerMask.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetLeftBtnTitle]
ContainerMask.SetLeftBtnTitle = function(self, txt)
  self._wtLeftBtn:SetMainTitle(txt)
end

-- Original source @ContainerMask.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetRightBtnTitle]
ContainerMask.SetRightBtnTitle = function(self, txt)
  self._wtRightBtn:SetMainTitle(txt)
end

-- Original source @ContainerMask.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetGotoUnlockBtnTitle]
ContainerMask.SetGotoUnlockBtnTitle = function(self, txt)
  self._wtGotoUnlockBtn:SetMainTitle(txt)
end

-- Original source @ContainerMask.lua, lines 144-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:_TipsOnHover]
ContainerMask.TipsOnHover = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
  self.hoverHandle = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = self.hoverDescription
      }
    }
  }, self._wtDFTipsAnchor)
end

-- Original source @ContainerMask.lua, lines 155-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:_TipsOnUnhovered]
ContainerMask.TipsOnUnhovered = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @ContainerMask.lua, lines 162-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:_TipsOnHover_1]
ContainerMask.TipsOnHover_1 = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor_1)
    self.hoverHandle = nil
  end
  self.hoverHandle = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = self.hoverDescription
      }
    }
  }, self._wtDFTipsAnchor_1)
end

-- Original source @ContainerMask.lua, lines 173-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:_TipsOnUnhovered_1]
ContainerMask.TipsOnUnhovered_1 = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor_1)
    self.hoverHandle = nil
  end
end

-- Original source @ContainerMask.lua, lines 187-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:LeftBtnClicked]
ContainerMask.LeftBtnClicked = function(self)
  if self._leftBtnClickedCallBack then
    self._leftBtnClickedCallBack()
  end
end

-- Original source @ContainerMask.lua, lines 193-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:LeftBtnHovered]
ContainerMask.LeftBtnHovered = function(self)
  if IsHD() then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "SelectAndCheckItem",
      func = nil,
      caller = nil,
      bUIOnly = true,
      bHideIcon = false
    })
    Module.Inventory.Config.Events.evtBottomBarSetting:Invoke(summaryList)
  end
  if self._leftBtnHoveredCallBack then
    self._leftBtnHoveredCallBack()
  end
end

-- Original source @ContainerMask.lua, lines 205-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:LeftBtnUnHovered]
ContainerMask.LeftBtnUnHovered = function(self)
  if IsHD() then
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  end
  if self._leftBtnUnHoveredCallBack then
    self._leftBtnUnHoveredCallBack()
  end
end

-- Original source @ContainerMask.lua, lines 213-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:RightBtnClicked]
ContainerMask.RightBtnClicked = function(self)
  if self._rightBtnClickedCallBack then
    self._rightBtnClickedCallBack()
  end
end

-- Original source @ContainerMask.lua, lines 219-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:UnLockBtnClicked]
ContainerMask.UnLockBtnClicked = function(self)
  if self._unLockBtnClickedCallBack then
    self._unLockBtnClickedCallBack()
  end
end

-- Original source @ContainerMask.lua, lines 225-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:RightBtnHovered]
ContainerMask.RightBtnHovered = function(self)
  if IsHD() then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "SelectAndCheckItem",
      func = nil,
      caller = nil,
      bUIOnly = true,
      bHideIcon = false
    })
    Module.Inventory.Config.Events.evtBottomBarSetting:Invoke(summaryList)
  end
  if self._rightBtnHoveredCallBack then
    self._rightBtnHoveredCallBack()
  end
end

-- Original source @ContainerMask.lua, lines 237-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:RightBtnUnHovered]
ContainerMask.RightBtnUnHovered = function(self)
  if IsHD() then
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  end
  if self._rightBtnUnHoveredCallBack then
    self._rightBtnUnHoveredCallBack()
  end
end

-- Original source @ContainerMask.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:BindLeftBtn]
ContainerMask.BindLeftBtn = function(self, callback)
  self._leftBtnClickedCallBack = callback
end

-- Original source @ContainerMask.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:BindLeftBtnHovered]
ContainerMask.BindLeftBtnHovered = function(self, callback)
  self._leftBtnHoveredCallBack = callback
end

-- Original source @ContainerMask.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:BindRightBtn]
ContainerMask.BindRightBtn = function(self, callback)
  self._rightBtnClickedCallBack = callback
end

-- Original source @ContainerMask.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:BindRightBtnHovered]
ContainerMask.BindRightBtnHovered = function(self, callback)
  self._rightBtnHoveredCallBack = callback
end

-- Original source @ContainerMask.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:BindUnLockBtn]
ContainerMask.BindUnLockBtn = function(self, callback)
  self._unLockBtnClickedCallBack = callback
end

-- Original source @ContainerMask.lua, lines 278-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:InitWidget]
ContainerMask.InitWidget = function(self, item)
  self._item = item
  self:SetTitle(item)
  self:SetExpiredState()
end

-- Original source @ContainerMask.lua, lines 284-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetExpiredState]
ContainerMask.SetExpiredState = function(self)
  if not self._item then
    return
  end
  local type = 0
  local equipFeature = self._item:GetFeature(EFeatureType.Equipment)
  local itemCanUse = equipFeature and equipFeature:PermissionCanUse()
  if not itemCanUse then
    self:SetCppValue("Type", 1)
    type = 1
  else
    self:SetCppValue("Type", 0)
    type = 0
  end
  self:SetType(type)
end

-- Original source @ContainerMask.lua, lines 302-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetTitle]
ContainerMask.SetTitle = function(self, item)
  self._item = setdefault(item, self._item)
  if not self._item then
    return
  end
  local equipFeature = self._item:GetFeature(EFeatureType.Equipment)
  if equipFeature and equipFeature:IsKeyChain() then
    self._wtExpiredTxt:SetText(string.format(Module.Inventory.Config.Loc.ExpiredMaskTips, self._item.name))
  elseif equipFeature and equipFeature:IsSafeBox() then
    self._wtExpiredTxt:SetText(Module.Inventory.Config.Loc.FultonRecycleExpiredTxt)
  end
end

-- Original source @ContainerMask.lua, lines 316-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.ContainerMask][string:SetBtnState]
ContainerMask.SetBtnState = function(self, bInteraction)
  if bInteraction then
    self._wtLeftBtn:SetBtnEnable(true)
    self._wtRightBtn:SetBtnEnable(true)
  else
    self._wtLeftBtn:SetBtnEnable(false)
    self._wtRightBtn:SetBtnEnable(false)
  end
end

return ContainerMask
