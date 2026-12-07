-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.Logic.HD.CommonTipsHDLogic
-- Debug sources: @CommonTipsHDLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsHDLogic = {}

-- Original source @CommonTipsHDLogic.lua, lines 9-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.Logic.HD.CommonTipsHDLogic][string:ShowCommonHoverTipsHD]
CommonTipsHDLogic.ShowCommonHoverTipsHD = function(data, tipsAnchor)
  local function onTipsLoaded(uiIns)
    if uiIns.SetData then
      uiIns:SetData(data)
    end
    if isvalid(tipsAnchor) then
      tipsAnchor:BindTipsWidget(uiIns)
    else
      UIUtil.AttachWidgetToMouse2(uiIns, nil, FVector2D(10, 10))
    end
  end

  local newHandle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonHoverTipsHD, onTipsLoaded, nil)
  return newHandle
end

-- Original source @CommonTipsHDLogic.lua, lines 24-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.Logic.HD.CommonTipsHDLogic][string:RemoveCommonHoverTipsHD]
CommonTipsHDLogic.RemoveCommonHoverTipsHD = function(handle, tipsAnchor)
  if handle then
    local uiIns = handle:GetUIIns()
    if uiIns then
      if isvalid(tipsAnchor) then
        tipsAnchor:UnbindTipsWidget()
      else
        UIUtil.DetachWidgetFromMouse(uiIns)
      end
    end
    Facade.UIManager:CloseUIByHandle(handle)
  end
end

-- Original source @CommonTipsHDLogic.lua, lines 39-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.Logic.HD.CommonTipsHDLogic][string:HideCommonHoverTipsHD]
CommonTipsHDLogic.HideCommonHoverTipsHD = function(handle, tipsAnchor)
  if handle then
    local uiIns = handle:GetUIIns()
    if uiIns and not hasdestroy(uiIns) then
      if isvalid(tipsAnchor) then
        tipsAnchor:UnbindTipsWidget()
      end
      uiIns:Collapsed()
    end
  end
end

-- Original source @CommonTipsHDLogic.lua, lines 51-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.Logic.HD.CommonTipsHDLogic][string:RecoverCommonHoverTipsHD]
CommonTipsHDLogic.RecoverCommonHoverTipsHD = function(handle, tipsAnchor)
  if handle then
    local uiIns = handle:GetUIIns()
    if uiIns and not hasdestroy(uiIns) then
      if isvalid(tipsAnchor) then
        tipsAnchor:BindTipsWidget(uiIns)
      end
      uiIns:SelfHitTestInvisible()
    end
  end
end

return CommonTipsHDLogic
