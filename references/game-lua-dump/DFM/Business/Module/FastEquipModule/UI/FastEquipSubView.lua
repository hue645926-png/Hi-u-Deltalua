-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.UI.FastEquipSubView
-- Debug sources: @FastEquipSubView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipSubView = {}

-- Original source @FastEquipSubView.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipSubView][string:Ctor]
FastEquipSubView.Ctor = function(self)
  self._wtWrapBox = self:Wnd("SubSocketBox", UIWidgetBase)
end

-- Original source @FastEquipSubView.lua, lines 15-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipSubView][string:SetSocketInfos]
FastEquipSubView.SetSocketInfos = function(self, SocketInfos, ParentNode, RootItem, bCanFastEquip)
  self._wtWrapBox:ClearChildren()
  for index, socket in ipairs(SocketInfos) do
    if socket.SocketName ~= "Rea_point" and socket.SocketName ~= "FSig_point" then
      local socketItem = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.FastEquipSubItemView)
      self._wtWrapBox:AddChild(socketItem)
      socketItem:SetDraggable(bCanFastEquip)
      socketItem:SetSocketInfo(socket, ParentNode, RootItem)
    end
  end
end

-- Original source @FastEquipSubView.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipSubView][string:OnClicked]
FastEquipSubView.OnClicked = function(self)
end

return FastEquipSubView
