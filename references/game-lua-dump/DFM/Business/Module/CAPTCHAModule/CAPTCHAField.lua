-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CAPTCHAModule.CAPTCHAField
-- Debug sources: @CAPTCHAField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CAPTCHAField = {}

-- Original source @CAPTCHAField.lua, lines 15-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAField][string:Ctor]
CAPTCHAField.Ctor = function(self)
  self._CAPTCHAConfig = Facade.TableManager:GetTable("DFCAPTCHAConfig")
  self._CAPTCHAResult = nil
  self._lastCAPTCHASceneID = nil
end

-- Original source @CAPTCHAField.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAField][string:OnDeclareField]
CAPTCHAField.OnDeclareField = function(self)
end

-- Original source @CAPTCHAField.lua, lines 45-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAField][string:GetCAPTCHAConfig]
CAPTCHAField.GetCAPTCHAConfig = function(self, sceneType)
  if self._CAPTCHAConfig then
    local Name = DFCAPTCHALibrary.GetSceneName(sceneType)
    logwarning("GetCAPTCHAConfig name " .. Name)
    return self._CAPTCHAConfig[Name:sub(20)]
  end
  return nil
end

-- Original source @CAPTCHAField.lua, lines 56-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAField][string:GetCAPTCHAAppID]
CAPTCHAField.GetCAPTCHAAppID = function(self, scene_id)
  local Row = self:GetCAPTCHAConfig(scene_id)
  if Row then
    return Row.AppID
  end
  return ""
end

-- Original source @CAPTCHAField.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAField][string:GetCAPTCHADescribe]
CAPTCHAField.GetCAPTCHADescribe = function(self, scene_id)
  local Row = self:GetCAPTCHAConfig(scene_id)
  if Row then
    return Row.SceneDescribe
  end
  return ""
end

-- Original source @CAPTCHAField.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAField][string:GetCAPTCHAMaxDuration]
CAPTCHAField.GetCAPTCHAMaxDuration = function(self, scene_id)
  local Row = self:GetCAPTCHAConfig(scene_id)
  if Row then
    return Row.MaxStayDuration
  end
  return 0
end

-- Original source @CAPTCHAField.lua, lines 87-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAField][string:GetCAPTCHAUrl]
CAPTCHAField.GetCAPTCHAUrl = function(self, scene_id)
  local Row = self:GetCAPTCHAConfig(scene_id)
  local url = "Html/C=D7F69D6E0BFF961764439F3F009CB8F49711668FA865990DD92CA5DDBF5D94AD.html"
  if Row and Row.SceneHtml ~= "" then
    url = Row.SceneHtml
  end
  return url
end

return CAPTCHAField
