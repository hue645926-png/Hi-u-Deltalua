-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.UIDataStruct.TabUIContentData
-- Debug source: @TabUIContentData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/UIDataStruct/TabUIContentData.lua
-- Native chunk: module_bytecode/000121_TabUIContentData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local TabUIContentData = class("TabUIContentData", Object)

function TabUIContentData:Ctor(tabDataKey, textContent, bShowMainTitleText, imgContentPath, bShowIcon, namedSlotVisibility, reddotRegItem, secondaryTxt)
  self.tabDataKey = setdefault(tabDataKey, 0)
  self.tabContentLuaTb = {}
  self.tabContentLuaTb.SecondaryText = secondaryTxt or ""
  self.tabContentLuaTb.TextContent = setdefault(textContent, Module.CommonUILibrary.Config.Loc.NoParam)
  self.tabContentLuaTb.bShowMainTitleText = setdefault(bShowMainTitleText, false)
  imgContentPath = setdefault(imgContentPath, SystemLoadObjPath.ICON_WAITING)
  self.tabContentLuaTb.bShowIcon = setdefault(bShowIcon, false)
  if bShowIcon then
    self.imgContentPath = imgContentPath
  end
  self.tabContentLuaTb.NamedSlotVisibility = setdefault(namedSlotVisibility, ESlateVisibility.SelfHitTestInvisible)
  self.bShowArrow = false
  self.bLocked = false
  self.reddotProxyInfo = {}
  if reddotRegItem and next(reddotRegItem) then
    self:_Ready4Reddot(reddotRegItem)
  end
end

function TabUIContentData:ResetReddot()
  local reddotProxyInfo = self.reddotProxyInfo
  if reddotProxyInfo and reddotProxyInfo.uiNavId and reddotProxyInfo.curReddotProxy then
    Module.ReddotTrie:UnRegisterStaticReddotDot(reddotProxyInfo.curReddotProxy)
  end
  self.reddotProxyInfo = {}
end

function TabUIContentData:_Ready4Reddot(reddotRegItem)
  self.cacheReddotRegItem = reddotRegItem
end

function TabUIContentData:UpdateReddotProxyInfo(reddotRegItem, typeBtnOnly)
  if next(reddotRegItem) then
    local curProxyInfo = self.reddotProxyInfo
    local curReddotProxy = curProxyInfo.curReddotProxy
    if curReddotProxy == nil then
      curReddotProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(typeBtnOnly, reddotRegItem.reddotDataConfigWithStyleList)
      curProxyInfo = {
        uiNavId = reddotRegItem.uiNavId,
        curReddotProxy = curReddotProxy
      }
    end
    self.reddotProxyInfo = curProxyInfo
  end
end

function TabUIContentData:SetArrowDisplay(bShowArrow)
  self.bShowArrow = bShowArrow
end

function TabUIContentData:SetIsLocked(bLocked)
  self.bLocked = bLocked
end

function TabUIContentData:UpdateTabByLuaTabUIContent(typeBtnOnly, bChecked, bSelectHighlight, tabLevel)
  bSelectHighlight = setdefault(bSelectHighlight, false)
  if typeBtnOnly then
    self.typeBtnOnly = typeBtnOnly
    local curTabContent = self.tabContentLuaTb
    local typeCommonBtn = typeBtnOnly.DFCommonButton or typeBtnOnly.DFCommonCheckButton
    local wtSecondaryText = typeCommonBtn.TextBlockSecondary
    if wtSecondaryText then
      wtSecondaryText:SetText(curTabContent.SecondaryText)
    end
    if typeCommonBtn then
      typeCommonBtn:SetIsShowIcon(curTabContent.bShowIcon)
      typeCommonBtn:SetIsShowMainTitle(curTabContent.bShowMainTitleText)
      if curTabContent.bShowMainTitleText then
        typeCommonBtn:SetMainTitleText4AllState(curTabContent.TextContent)
      end
      if curTabContent.bShowIcon and self.imgContentPath then
        typeBtnOnly:AsyncSetImageIconPathAllState(self.imgContentPath, true)
      end
      if typeCommonBtn.SetNamedSlotVisibility then
        typeCommonBtn:SetNamedSlotVisibility(curTabContent.NamedSlotVisibility)
      end
    end
    if typeCommonBtn.BP_UpdateTextLayout then
      typeCommonBtn:BP_UpdateTextLayout()
    end
    if typeBtnOnly.BP_SetIsLocked then
      typeBtnOnly:BP_SetIsLocked(self.bLocked)
    end
    if bSelectHighlight then
      if typeBtnOnly.SetIsShowHighlight then
        typeBtnOnly:SetIsShowHighlight(bChecked)
      end
    elseif typeBtnOnly.SetIsShowHighlight then
      typeBtnOnly:SetIsShowHighlight(false)
    end
    if self.cacheReddotRegItem then
      self:UpdateReddotProxyInfo(self.cacheReddotRegItem, typeBtnOnly)
      local curProxyInfo = self.reddotProxyInfo
      local curReddotProxy = curProxyInfo.curReddotProxy
      if curReddotProxy then
        curReddotProxy:SetDotPlaceMode(EReddotPlaceMode.Custom)
        typeBtnOnly:ForceLayoutPrepass()
        local tabSize = typeBtnOnly:GetDesiredSize()
        curReddotProxy:SetDotPlaceOffset(FVector2D(tabSize.X - 30, 50))
        if tabLevel == 3 then
          curReddotProxy:SetDotPlaceOffset(FVector2D(0, 12))
        end
      end
    end
  end
  if self.bShowArrow then
  end
end

function TabUIContentData:Destroy()
  self.typeBtnOnly = nil
end

return TabUIContentData
