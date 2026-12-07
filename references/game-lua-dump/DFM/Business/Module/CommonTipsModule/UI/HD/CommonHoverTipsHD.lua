-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsHD
-- Debug sources: @CommonHoverTipsHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonHoverTipsHD = {}

-- Original source @CommonHoverTipsHD.lua, lines 10-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsHD][string:Ctor]
CommonHoverTipsHD.Ctor = function(self)
  self._wtTextTitle = self:Wnd("_wtTextTitle", UITextBlock)
  self._wtTextContent = self:Wnd("_wtTextContent", UITextBlock)
  self._wtInputHB = self:Wnd("_wtInputHB", UILightWidget)
  self._wtDescParentHB = self:Wnd("_wtDescParentHB", UILightWidget)
  self._wtSmallTipParentHB = self:Wnd("_wtSmallTipParentHB", UILightWidget)
  self._wtInputParentHB = self:Wnd("_wtInputParentHB", UILightWidget)
  self._wtTextSmallTip = self:Wnd("_wtTextSmallTip", UITextBlock)
  self._boundActions = {}
end

-- Original source @CommonHoverTipsHD.lua, lines 21-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsHD][string:SetData]
CommonHoverTipsHD.SetData = function(self, data)
  self.data = data
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSmallTipParentHB)
  if not data.title and not data.content and not data.smallTip and not data.smallTipList then
    self:SetType(1)
  else
    self:SetType(0)
  end
  if data.title then
    self._wtTextTitle:SelfHitTestInvisible()
    self._wtTextTitle:SetText(data.title)
  else
    self._wtTextTitle:Collapsed()
  end
  if data.content then
    self._wtTextContent:SelfHitTestInvisible()
    self._wtTextContent:SetText(data.content)
  else
    self._wtTextContent:Collapsed()
  end
  if data.summaryList then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtInputHB)
    self._wtInputParentHB:SelfHitTestInvisible()
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    for _, summary in ipairs(data.summaryList) do
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.HDKeyIconBoxText, self._wtInputHB, nil)
      local keyIconBoxText = getfromweak(weakUIIns)
      if keyIconBoxText then
        keyIconBoxText:SetDisplayActionData(summary.actionName, false, false, summary.optionalStr)
        if summary.type then
          keyIconBoxText:SetType(summary.type)
        end
        if summary.padding then
          local uiSlot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(keyIconBoxText)
          if uiSlot then
            uiSlot:SetPadding(summary.padding)
          end
        end
      else
        loginfo("CommonHoverTipsHD:SetData(data) keyIconBoxText is nil, please check")
      end
      if summary.func then
        local newHandle = inputMonitor:AddDisplayActionBinding(summary.actionName, EInputEvent.IE_Pressed, summary.func, summary.caller, EDisplayInputActionPriority.UI_Pop)
        table.insert(self._boundActions, newHandle)
      end
    end
    self:BP_ArrangeSummaryList()
  else
    self._wtInputParentHB:Collapsed()
  end
  if data.smallTip then
    self._wtTextSmallTip:SelfHitTestInvisible()
    self._wtTextSmallTip:SetText(data.smallTip)
  else
    self._wtTextSmallTip:Collapsed()
  end
  if data.smallTipList then
    self._wtSmallTipParentHB:SelfHitTestInvisible()
    for index, smallTipData in ipairs(data.smallTipList) do
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonHoverTipsTextHD, self._wtSmallTipParentHB, nil)
      local smallTip = getfromweak(weakUIIns)
      if smallTip then
        smallTip:SetData(smallTipData)
      else
        loginfo("CommonHoverTipsHD:SetData(data) smallTip is nil, please check")
      end
    end
  else
    self._wtSmallTipParentHB:Collapsed()
  end
end

-- Original source @CommonHoverTipsHD.lua, lines 114-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsHD][string:UnbingActions]
CommonHoverTipsHD.UnbingActions = function(self)
  if next(self._boundActions) then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    for _, handle in ipairs(self._boundActions) do
      inputMonitor:RemoveDisplayActoinBingingForHandle(handle)
    end
    self._boundActions = {}
  end
end

-- Original source @CommonHoverTipsHD.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsHD][string:OnHide]
CommonHoverTipsHD.OnHide = function(self)
  self:UnbingActions()
end

-- Original source @CommonHoverTipsHD.lua, lines 128-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsHD][string:OnOpen]
CommonHoverTipsHD.OnOpen = function(self)
end

-- Original source @CommonHoverTipsHD.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.HD.CommonHoverTipsHD][string:OnClose]
CommonHoverTipsHD.OnClose = function(self)
  self.data = nil
end

return CommonHoverTipsHD
