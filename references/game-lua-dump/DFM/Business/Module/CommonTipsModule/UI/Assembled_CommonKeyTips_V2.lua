-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2
-- Debug sources: @Assembled_CommonKeyTips_V2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonKeyTips_V2 = {}

-- Original source @Assembled_CommonKeyTips_V2.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2][string:Ctor]
Assembled_CommonKeyTips_V2.Ctor = function(self)
  self._wtItemPanel = self:Wnd("_wtItemPanel", UILightWidget)
  self._wtItemPanel:ClearChildren()
  self._boundActions = {}
end

-- Original source @Assembled_CommonKeyTips_V2.lua, lines 17-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2][string:OnInitExtraData]
Assembled_CommonKeyTips_V2.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  self:_Reset()
  if data.smallTipList then
    self._smallTipList = data.smallTipList
  elseif data.summaryList then
    self._summaryList = data.summaryList
  end
end

-- Original source @Assembled_CommonKeyTips_V2.lua, lines 28-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2][string:OnShowBegin]
Assembled_CommonKeyTips_V2.OnShowBegin = function(self)
  Assembled_CommonTipsItem.OnShowBegin(self)
  if self._smallTipList then
    for _, smallTip in ipairs(self._smallTipList) do
      Facade.UIManager:AddSubUI(self, UIName2ID.Assembled_CommonKeyTips_V2_SmallTip, self._wtItemPanel, nil, smallTip)
    end
    self:BP_ArrangeItems()
  elseif self._summaryList then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    for _, summary in ipairs(self._summaryList) do
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.HDKeyIconBoxText, self._wtItemPanel, nil)
      local keyIconBoxText = getfromweak(weakUIIns)
      if keyIconBoxText then
        keyIconBoxText:SetDisplayActionData(summary.actionName, false, false, summary.optionalStr)
        if summary.type then
          keyIconBoxText:SetType(summary.type)
        else
          keyIconBoxText:SetType(1)
        end
      else
        loginfo("CommonHoverTipsHD:SetData(data) keyIconBoxText is nil, please check")
      end
      if summary.func then
        local newHandle = inputMonitor:AddDisplayActionBinding(summary.actionName, EInputEvent.IE_Pressed, summary.func, summary.caller, EDisplayInputActionPriority.UI_Pop)
        table.insert(self._boundActions, newHandle)
      end
    end
    self:BP_ArrangeItems()
  end
end

-- Original source @Assembled_CommonKeyTips_V2.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2][string:OnHide]
Assembled_CommonKeyTips_V2.OnHide = function(self)
  self:_Reset()
end

-- Original source @Assembled_CommonKeyTips_V2.lua, lines 92-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonKeyTips_V2][string:_Reset]
Assembled_CommonKeyTips_V2.Reset = function(self)
  Facade.UIManager:RemoveAllSubUI(self)
  Facade.UIManager:ClearAllSubUI(self)
  self._wtItemPanel:ClearChildren()
  if next(self._boundActions) then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    for _, handle in ipairs(self._boundActions) do
      inputMonitor:RemoveDisplayActoinBingingForHandle(handle)
    end
    self._boundActions = {}
  end
  self._summaryList = nil
  self._smallTipList = nil
end

return Assembled_CommonKeyTips_V2
