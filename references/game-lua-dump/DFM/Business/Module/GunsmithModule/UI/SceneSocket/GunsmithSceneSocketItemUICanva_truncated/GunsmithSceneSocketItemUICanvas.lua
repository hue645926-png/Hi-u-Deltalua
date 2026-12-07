-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>
-- Debug sources: @GunsmithSceneSocketItemUICanvas.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSceneSocketItemUICanva_truncated = {}

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 9-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:Ctor]
GunsmithSceneSocketItemUICanva_truncated.Ctor = function(self, cavans, sizeX, sizeY)
  self._canvas = cavans
  self._itemSizeX = sizeX
  self._itemSizeY = sizeY
  self._subUINavID = UIName2ID.GunsmithSceneSocketItemUI
  self._actives = {}
  self._deactives = {}
  self._lastActives = {}
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:Destroy]
GunsmithSceneSocketItemUICanva_truncated.Destroy = function(self)
  self._canvas = nil
  self._actives = nil
  self._deactives = nil
  self._lastActives = nil
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:OnPreUpdate]
GunsmithSceneSocketItemUICanva_truncated.OnPreUpdate = function(self)
  self:_OnResetList(self._lastActives)
  self._lastActives = self._actives
  self._actives = {}
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:OnPostUpdate]
GunsmithSceneSocketItemUICanva_truncated.OnPostUpdate = function(self)
  self:_OnResetList(self._lastActives)
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:SetSubUINavID]
GunsmithSceneSocketItemUICanva_truncated.SetSubUINavID = function(self, subUINavID)
  self._subUINavID = subUINavID
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:SetItemSize]
GunsmithSceneSocketItemUICanva_truncated.SetItemSize = function(self, sizeX, sizeY)
  self._itemSizeX = sizeX
  self._itemSizeY = sizeY
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 46-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:AddChild]
GunsmithSceneSocketItemUICanva_truncated.AddChild = function(self, position, socketGUID)
  local child = self:_InternalAddChild(socketGUID)
  if isinvalid(child) then
    return child
  end
  if position then
    child:SetPosition(position)
  end
  return child
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:Reset]
GunsmithSceneSocketItemUICanva_truncated.Reset = function(self)
  self:_OnResetList(self._lastActives)
  self:_OnResetList(self._actives)
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:PlayAnimation_In]
GunsmithSceneSocketItemUICanva_truncated.PlayAnimation_In = function(self)
  for key, value in pairs(self._actives) do
    if value.PlayAnimation_In then
      value:PlayAnimation_In()
    end
  end
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 70-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:GetItemUIBySocketGUID]
GunsmithSceneSocketItemUICanva_truncated.GetItemUIBySocketGUID = function(self, socketGUID)
  local bIsEmpty = table.isempty(self._actives)
  if bIsEmpty then
    return nil
  end
  return self._actives[socketGUID]
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 78-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:_OnResetList]
GunsmithSceneSocketItemUICanva_truncated.OnResetList = function(self, actives)
  local count = table.nums(actives)
  if 0 < count then
    local socketGUIDList = {}
    for socketGUID, instance in pairs(actives) do
      table.insert(socketGUIDList, socketGUID)
      instance:SetActive(false)
    end
    count = #socketGUIDList
    for i = count, 1, -1 do
      local socketGUID = socketGUIDList[i]
      local instance = actives[socketGUID]
      actives[socketGUID] = nil
      table.insert(self._deactives, instance)
    end
  end
  actives = {}
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:GetItemUIs]
GunsmithSceneSocketItemUICanva_truncated.GetItemUIs = function(self)
  return self._actives
end

-- Original source @GunsmithSceneSocketItemUICanvas.lua, lines 101-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUICanva<truncated>][string:_InternalAddChild]
GunsmithSceneSocketItemUICanva_truncated.InternalAddChild = function(self, socketGUID)
  if self._canvas == nil or socketGUID == nil then
    logerror("GunsmithSceneSocketItemUICanvas:_InternalAddChild Error !!! self._canvas: ", self._canvas, ", socketGUID: ", socketGUID)
    return nil
  end
  local child
  if not table.isempty(self._actives) and self._actives[socketGUID] then
    child = self._actives[socketGUID]
    return child
  end
  local count = table.nums(self._lastActives)
  if 0 < count and self._lastActives[socketGUID] then
    child = self._lastActives[socketGUID]
    self._lastActives[socketGUID] = nil
    self._actives[socketGUID] = child
    return child
  end
  count = #self._deactives
  if 0 < count then
    child = self._deactives[count]
    self._deactives[count] = nil
    self._actives[socketGUID] = child
    return child
  end
  local subUINavID = self._subUINavID or UIName2ID.GunsmithSceneSocketItemUI
  child = Facade.UIManager:CreateSubUIBindOwner(self, subUINavID)
  if child == nil then
    return child
  end
  local slot = self._canvas:AddChildToCanvas(child)
  slot:SetSize(FVector2D(self._itemSizeX, self._itemSizeY))
  slot:SetAlignment(FVector2D(0.5, 0.5))
  self._actives[socketGUID] = child
  child:SetActive(false)
  return child
end

return GunsmithSceneSocketItemUICanva_truncated
