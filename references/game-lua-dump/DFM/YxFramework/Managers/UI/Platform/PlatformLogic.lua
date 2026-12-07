-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Platform.PlatformLogic
-- Debug sources: @PlatformLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlatformLogic = {}

-- Original source @PlatformLogic.lua, lines 24-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.PlatformLogic][string:GetAnchorData]
PlatformLogic.GetAnchorData = function(boundingBoxCoordinate)
  if boundingBoxCoordinate then
    local anchorData = import("AnchorData")()
    local fitAnchors = import("Anchors")()
    local minX = boundingBoxCoordinate.Left
    local minY = boundingBoxCoordinate.Top
    local maxX = boundingBoxCoordinate.Right
    local maxY = boundingBoxCoordinate.Bottom
    fitAnchors.Minimum = FVector2D(minX, minY)
    fitAnchors.Maximum = FVector2D(maxX, maxY)
    anchorData.Anchors = fitAnchors
    anchorData.Offsets = defaultOffsets
    anchorData.Alignment = defaultAlignment
    return anchorData
  else
    return PlatformLogic.anchorData
  end
end

-- Original source @PlatformLogic.lua, lines 43-56.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.PlatformLogic][string:GetAnchorDataFromOffsets]
PlatformLogic.GetAnchorDataFromOffsets = function(offsets)
  if offsets then
    local anchorData = import("AnchorData")()
    local fitAnchors = import("Anchors")()
    fitAnchors.Minimum = FVector2D(0, 0)
    fitAnchors.Maximum = FVector2D(1, 1)
    anchorData.Anchors = fitAnchors
    anchorData.Offsets = offsets
    anchorData.Alignment = defaultAlignment
    return anchorData
  else
    return PlatformLogic.anchorData
  end
end

-- Original source @PlatformLogic.lua, lines 61-67.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.PlatformLogic][string:IsOutOfAreaType]
PlatformLogic.IsOutOfAreaType = function(layerType)
  if layerType == EUILayer.Sub or layerType == EUILayer.HUD then
    return true
  else
    return false
  end
end

-- Original source @PlatformLogic.lua, lines 72-78.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.PlatformLogic][string:IsForceAreaType]
PlatformLogic.IsForceAreaType = function(layerType)
  if layerType == EUILayer.Loading or layerType == EUILayer.Admin then
    return true
  else
    return false
  end
end

-- Original source @PlatformLogic.lua, lines 83-96.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.PlatformLogic][string:IsHUDAreaType]
PlatformLogic.IsHUDAreaType = function(layerType)
  if layerType == EUILayer.HUD_ScreenEffect or layerType == EUILayer.HUD_Mark or layerType == EUILayer.HUD_Hint or layerType == EUILayer.HUD_Common or layerType == EUILayer.HUD_Feedback or layerType == EUILayer.HUD_Touch or layerType == EUILayer.HUD_Popup or layerType == EUILayer.HUD_LargePopup then
    return true
  else
    return false
  end
end

-- Original source @PlatformLogic.lua, lines 102-140.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Platform.PlatformLogic][string:ClearFrameContainer]
PlatformLogic.ClearFrameContainer = function(wtContainer, wtSkipIns)
  if wtContainer and not hasdestroy(wtContainer) then
    local wtContainerCppIns = wtContainer.__cppinst
    local bImmediate = true
    if wtContainer.GetAllChildren then
      for i, uiIns in pairs(wtContainer:GetAllChildren()) do
        if uiIns ~= wtSkipIns then
          if not hasdestroy(uiIns) then
            if issubclass(LAI.GetObjectClass(uiIns), UE.BaseUIView) then
            else
              local bLuaPendingKill = true
              Facade.UIManager:FinalCloseUI(uiIns, bImmediate, bLuaPendingKill)
              logframe("[ GameFlow Debug ] ******* Lua Clean All UI-------------", wtContainer, wtContainerCppIns, " GetAllChildren FinalCloseUI", uiIns._cname)
            end
          else
            logwarning("[ GameFlow Debug ] ******* Lua Clean All UI-------------", wtContainer, wtContainerCppIns, " GetAllChildren FinalCloseUI but ui hasdestroy", hasdestroy(uiIns))
          end
        else
          logwarning("[ GameFlow Debug ] ******* Lua Clean All UI-------------", wtContainer, wtContainerCppIns, " GetAllChildren should skip frame container", wtSkipIns)
        end
      end
    end
    if wtSkipIns == nil then
      if wtContainer.ClearChildren then
        wtContainer:ClearChildren()
        logwarning("[ GameFlow Debug ] ******* Lua Clean All UI-------------", wtContainer, wtContainerCppIns, " ClearChildren")
      end
    else
      for i, uiIns in pairs(wtContainer:GetAllChildren()) do
        if uiIns ~= wtSkipIns then
          uiIns:RemoveFromParent()
          logwarning("[ GameFlow Debug ] ******* Lua Clean All UI-------------", wtContainer, wtContainerCppIns, " RemoveFromParent", uiIns._cname)
        end
      end
    end
  end
end

return PlatformLogic
