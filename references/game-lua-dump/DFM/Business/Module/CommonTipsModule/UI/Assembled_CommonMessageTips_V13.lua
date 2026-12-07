-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V13
-- Debug sources: @Assembled_CommonMessageTips_V13.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V13 = {}

-- Original source @Assembled_CommonMessageTips_V13.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V13][string:Ctor]
Assembled_CommonMessageTips_V13.Ctor = function(self)
  self._wtTextContent = self:Wnd("_wtTextContent", UITextBlock)
  self._wtTextStatus = self:Wnd("_wtTextStatus", UITextBlock)
  self._wtProgressBar = self:Wnd("WBP_DFCommonProgressBarV1", DFCommonProgressBarOnly)
end

-- Original source @Assembled_CommonMessageTips_V13.lua, lines 33-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V13][string:OnInitExtraData]
Assembled_CommonMessageTips_V13.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  if not data then
    return
  end
  if self._wtTextContent then
    self._wtTextContent:SetText(data.textContent or "")
  end
  if self._wtTextStatus then
    if data.textStatus and data.textStatus ~= "" then
      self._wtTextStatus:SetText(data.textStatus)
      self._wtTextStatus:SelfHitTestInvisible()
    else
      self._wtTextStatus:Collapsed()
    end
  end
  if self._wtProgressBar then
    if type(data.percent) == "number" then
      self._wtProgressBar:SelfHitTestInvisible()
      local target = math.max(0, math.min(1, data.percent))
      if type(data.lerpFrom) == "number" then
        local from = math.max(0, math.min(1, data.lerpFrom))
        self._wtProgressBar:LerpToPercent(from, target)
      elseif self._wtProgressBar.wtCommonProgressBar and self._wtProgressBar.wtCommonProgressBar.SetPercent then
        self._wtProgressBar.wtCommonProgressBar:SetPercent(target)
      end
    else
      self._wtProgressBar:Collapsed()
    end
  end
end

-- Original source @Assembled_CommonMessageTips_V13.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V13][string:OnShowBegin]
Assembled_CommonMessageTips_V13.OnShowBegin = function(self)
  Assembled_CommonTipsItem.OnShowBegin(self)
end

return Assembled_CommonMessageTips_V13
