-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips2
-- Debug sources: @CommonMessageTips2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonMessageTips2 = {}

-- Original source @CommonMessageTips2.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips2][string:Ctor]
CommonMessageTips2.Ctor = function(self)
  self._wtDFSizeBox = self:Wnd("DFSizeBox_111", UIWidgetBase)
  self._wtDescParentVB = self:Wnd("_wtDescParentVB", UIWidgetBase)
end

-- Original source @CommonMessageTips2.lua, lines 17-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips2][string:OnClose]
CommonMessageTips2.OnClose = function(self)
  if self._tipsAnchor then
    local tipsAnchor = getfromweak(self._tipsAnchor)
    if not isvalid(tipsAnchor) then
      tipsAnchor:UnBindTipsWidget()
    end
    self._tipsAnchor = nil
  end
end

-- Original source @CommonMessageTips2.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips2][string:OnShowBegin]
CommonMessageTips2.OnShowBegin = function(self)
  if DFHD_LUA == 1 then
    self:SetRenderScale(FVector2D(PC_SCALE, PC_SCALE))
  end
end

-- Original source @CommonMessageTips2.lua, lines 33-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips2][string:OnHideBegin]
CommonMessageTips2.OnHideBegin = function(self)
end

-- Original source @CommonMessageTips2.lua, lines 36-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMessageTips2][string:OnInitExtraData]
CommonMessageTips2.OnInitExtraData = function(self, datas)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtDescParentVB)
  self.datas = datas
  for index, data in ipairs(self.datas) do
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CommonMessageTipsText, self._wtDescParentVB, nil)
    local messageTip = getfromweak(weakUIIns)
    if messageTip then
      messageTip:SetData(data)
    else
      loginfo("CommonMessageTips2:OnInitExtraData(parentWidget, datas, alignWidget) messageTip is nil, please check")
    end
  end
end

return CommonMessageTips2
