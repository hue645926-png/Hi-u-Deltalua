-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Mandel.M<truncated>
-- Debug sources: @MandelBrickBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local M_truncated = {}

-- Original source @MandelBrickBtn.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Mandel.M<truncated>][string:Ctor]
M_truncated.Ctor = function(self)
  loginfo("MandelBrickBtn:Ctor")
  self._wtMandelbtn = self:Wnd("DFButton_0", UIButton)
  self._wtMandelbtn:Event("OnClicked", self.OnMandelBtnClick, self)
  self._wtMandelImage = self:Wnd("DFImage_68", UIImage)
  self._wtMandelImageFX = self:Wnd("DFImage_fx_sao", UIImage)
  self._wtMandelGetPanel = self:Wnd("DFBorder_55", UIWidgetBase)
  self._bPlayFinishAnim = false
end

-- Original source @MandelBrickBtn.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Mandel.M<truncated>][string:OnMandelBtnClick]
M_truncated.OnMandelBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.MandelPopWindow, nil, nil)
end

-- Original source @MandelBrickBtn.lua, lines 25-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Mandel.M<truncated>][string:SetMandelInfo]
M_truncated.SetMandelInfo = function(self, info)
  loginfo("MandelBrickBtn:SetMandelInfo", info.type_id)
  self:SetImage(Module.BattlefieldEntry.Config.MandelBrickIcon[info.type_id])
  if self:IsAnimationPlaying(self.WBP_Hall_ActiveMandel_loop) then
    self:StopAnimation(self.WBP_Hall_ActiveMandel_loop)
  end
  local tipRecordServer = Server.TipsRecordServer
  if info.bFinish then
    self._wtMandelGetPanel:SelfHitTestInvisible()
    if not tipRecordServer:GetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim) then
      tipRecordServer:SetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim, true)
      self:PlayAnimation(self.complete, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  else
    tipRecordServer:SetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim, false)
    self._wtMandelGetPanel:Collapsed()
    self:PlayAnimation(self.WBP_Hall_ActiveMandel_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @MandelBrickBtn.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Mandel.M<truncated>][string:SetImage]
M_truncated.SetImage = function(self, path)
  loginfo("MandelBrickBtn:SetImage", path)
  self._wtMandelImage:AsyncSetImagePath(path, false)
  self:SetImageFX(path)
end

-- Original source @MandelBrickBtn.lua, lines 51-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Mandel.M<truncated>][string:SetImageFX]
M_truncated.SetImageFX = function(self, imagePath)
  local imageAssetCache = Facade.UIManager.stubUIImageRes:TryGetResByPath(imagePath)
  if imageAssetCache == nil or not isvalid(imageAssetCache) then
    local function fOnImageLoadFinished(mapPath2ResIns)
      local _, asset = next(mapPath2ResIns)
      
      if asset and isvalid(asset) then
        local MatIns = self._wtMandelImageFX:GetDynamicMaterial()
        if MatIns then
          MatIns:SetTextureParameterValue("Texture_Main", asset)
        end
      end
    end
    
    Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath, fOnImageLoadFinished)
  else
    local MatIns = self._wtMandelImageFX:GetDynamicMaterial()
    if MatIns then
      MatIns:SetTextureParameterValue("Texture_Main", imageAssetCache)
    end
  end
end

return M_truncated
