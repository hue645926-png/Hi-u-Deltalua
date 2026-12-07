-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompImageUI
-- Debug sources: @BackgroundCompImageUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BackgroundCompImageUI = {}

-- Original source @BackgroundCompImageUI.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompImageUI][string:Ctor]
BackgroundCompImageUI.Ctor = function(self)
  self._wtBGImage = self:Wnd("DFImage_BG", UIImage)
  self._imageAssetPathStr = nil
end

-- Original source @BackgroundCompImageUI.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompImageUI][string:OnInitExtraData]
BackgroundCompImageUI.OnInitExtraData = function(self, imageAssetPathStr)
  self._imageAssetPathStr = imageAssetPathStr
end

-- Original source @BackgroundCompImageUI.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompImageUI][string:OnOpen]
BackgroundCompImageUI.OnOpen = function(self)
  logwarning("BackgroundCompImageUI:OnOpen", self._imageAssetPathStr, self)
  self:RefreshComp(self._imageAssetPathStr)
end

-- Original source @BackgroundCompImageUI.lua, lines 24-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompImageUI][string:RefreshComp]
BackgroundCompImageUI.RefreshComp = function(self, imageAssetPathStr)
  if imageAssetPathStr then
    self._wtBGImage:AsyncSetImagePath(imageAssetPathStr, true)
    self._wtBGImage:SetRenderOpacity(1)
    logwarning("BackgroundCompImageUI:RefreshComp Show", self._imageAssetPathStr, self)
  else
    self._wtBGImage:SetRenderOpacity(0)
    logwarning("BackgroundCompImageUI:RefreshComp Hide", self._imageAssetPathStr, self)
  end
end

-- Original source @BackgroundCompImageUI.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompImageUI][string:OnClose]
BackgroundCompImageUI.OnClose = function(self)
  logwarning("BackgroundCompImageUI:OnClose", self._imageAssetPathStr, self)
end

-- Original source @BackgroundCompImageUI.lua, lines 42-43.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompImageUI][string:OnHideBegin]
BackgroundCompImageUI.OnHideBegin = function(self)
end

return BackgroundCompImageUI
