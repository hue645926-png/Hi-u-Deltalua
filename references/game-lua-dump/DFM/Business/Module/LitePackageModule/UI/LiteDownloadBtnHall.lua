-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall
-- Debug sources: @LiteDownloadBtnHall.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiteDownloadBtnHall = {}

-- Original source @LiteDownloadBtnHall.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:Ctor]
LiteDownloadBtnHall.Ctor = function(self)
  self._wtDownloadBtn = self:Wnd("wtSetupBtn", UIButton)
  self._wtDownloadBtn:Event("OnClicked", self.OnDownloadBtnClicked, self)
end

-- Original source @LiteDownloadBtnHall.lua, lines 20-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:OnOpen]
LiteDownloadBtnHall.OnOpen = function(self)
  self:AddListeners()
  if LiteDownloadManager:IsSupportLitePackage() then
    self._wtDownloadBtn:Visible()
    self.tickTime = 0
    self.isPlayAni = false
    LuaTickController:Get():RemoveTick(self)
    LuaTickController:Get():RegisterTick(self)
  else
    self._wtDownloadBtn:Hidden()
  end
end

-- Original source @LiteDownloadBtnHall.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:OnClose]
LiteDownloadBtnHall.OnClose = function(self)
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @LiteDownloadBtnHall.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:Update]
LiteDownloadBtnHall.Update = function(self, delta)
  self.tickTime = self.tickTime + delta
  if self.tickTime > 0.1 then
    self.tickTime = 0
    self:CheckAniState()
  end
end

-- Original source @LiteDownloadBtnHall.lua, lines 47-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:CheckAniState]
LiteDownloadBtnHall.CheckAniState = function(self)
  local bHasQuestDownloading = LiteDownloadManager:IsQuestDownloading()
  if bHasQuestDownloading and self.isPlayAni == false then
    self:ShowDownlaodingAni()
  end
  if bHasQuestDownloading == false and self.isPlayAni == true then
    self:CloseDownloaidngAni()
  end
end

-- Original source @LiteDownloadBtnHall.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:ShowDownlaodingAni]
LiteDownloadBtnHall.ShowDownlaodingAni = function(self)
  self.isPlayAni = true
  self:PlayWidgetAnim(self.WBP_Hall_TopLeft_loop, 0, EUMGSequencePlayMode.Forward, 1.0, true)
end

-- Original source @LiteDownloadBtnHall.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:CloseDownloaidngAni]
LiteDownloadBtnHall.CloseDownloaidngAni = function(self)
  self.isPlayAni = false
  self:StopWidgetAnim(self.WBP_Hall_TopLeft_loop)
end

-- Original source @LiteDownloadBtnHall.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:OnDownloadBtnClicked]
LiteDownloadBtnHall.OnDownloadBtnClicked = function(self)
  Module.LitePackage:ShowMainPanel()
end

-- Original source @LiteDownloadBtnHall.lua, lines 80-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:OnMainPanelTest]
LiteDownloadBtnHall.OnMainPanelTest = function(self)
end

-- Original source @LiteDownloadBtnHall.lua, lines 83-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadBtnHall][string:OnCSAuctionOrderChangeNtf]
LiteDownloadBtnHall.OnCSAuctionOrderChangeNtf = function(self, ntf)
end

return LiteDownloadBtnHall
