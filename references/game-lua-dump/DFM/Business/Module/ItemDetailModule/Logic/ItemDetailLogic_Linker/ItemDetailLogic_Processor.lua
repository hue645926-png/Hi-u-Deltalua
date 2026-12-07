-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker
-- Debug sources: @ItemDetailLogic_Processor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailLogic_Linker = {}

-- Original source @ItemDetailLogic_Processor.lua, lines 10-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OpenItemCommonMiniTips]
ItemDetailLogic_Linker.OpenItemCommonMiniTips = function(selectedBtn, alignWidget, title, titleIcon, tipsData, bKeepParentClickState, adjustAttachAlignment, alignAttachAlignment, deltaSpacing, fOnLoadFinished, fOnCloseUI, bAlignDown)
  local bSetChildHandle = ItemDetailLogic._InternalSetChildHandle(selectedBtn, bKeepParentClickState)
  if bSetChildHandle then
    return
  end
  local ETipsLayerLevel = Module.ItemDetail.Config.ETipsLayerLevel
  Module.ItemDetail:CloseItemDetailPanel(ETipsLayerLevel.Third)
  local layerLevel = Module.ItemDetail.Field:GetPanelHandleNum() + 1

  local function fOnViewFinish(uiIns)
    if adjustAttachAlignment then
      uiIns:UpdateTipsPos(alignWidget, adjustAttachAlignment, alignAttachAlignment, deltaSpacing)
    end
    uiIns:SetTipsLayerLevel(layerLevel)
    if fOnLoadFinished then
      fOnLoadFinished(uiIns)
    end
    uiIns:SetCloseCallback(fOnCloseUI)
  end

  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonMiniTips, fOnViewFinish, nil, selectedBtn, alignWidget, title, titleIcon, tipsData, bKeepParentClickState, deltaSpacing, bAlignDown)
  Module.ItemDetail.Field:SetPanelHandleByLevel(layerLevel, handle)
  bSetChildHandle = isvalid(selectedBtn) and selectedBtn.SetChildHandle
  if bSetChildHandle then
    selectedBtn:SetChildHandle(handle)
  end
  return handle
end

-- Original source @ItemDetailLogic_Processor.lua, lines 39-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:_InternalSetChildHandle]
ItemDetailLogic_Linker.InternalSetChildHandle = function(selectedBtn, bKeepParentClickState)
  local bSetChildHandle = bKeepParentClickState and isvalid(selectedBtn) and selectedBtn.GetChildHandle
  if not bSetChildHandle then
    return false
  end
  local handle = selectedBtn:GetChildHandle()
  local bIsValid = isvalid(handle)
  if not bIsValid then
    return false
  end
  Module.ItemDetail:CloseItemTipsByHandle(handle)
  bIsValid = selectedBtn.SetChildHandle
  if bIsValid then
    selectedBtn:SetChildHandle()
  end
  return true
end

-- Original source @ItemDetailLogic_Processor.lua, lines 59-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CloseItemCommonMiniTips]
ItemDetailLogic_Linker.CloseItemCommonMiniTips = function(selectedBtn)
  local bIsValid = isvalid(selectedBtn) and selectedBtn.GetChildHandle
  if not bIsValid then
    return
  end
  local handle = selectedBtn:GetChildHandle()
  bIsValid = isvalid(handle)
  if not bIsValid then
    return
  end
  Module.ItemDetail:CloseItemTipsByHandle(handle)
end

return ItemDetailLogic_Linker
