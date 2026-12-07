-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArchiveModule.ArchiveConfig
-- Debug source: @ArchiveConfig.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArchiveModule/ArchiveConfig.lua
-- Native chunk: module_bytecode/000171_ArchiveConfig.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArchive)
UITable[UIName2ID.ChangeArchiveView] = {
  UILayer = EUILayer.Stack,
  LuaPath = string.format(ResourcePath.BUSINESS_MODULE, "ArchiveModule.UI.ChangeArchiveView"),
  BPKey = "WBP_ChangeArchiveView"
}
local ArchiveConfig = {
  Loc = {
    UnusualDeath = NSLOCTEXT("ArchiveModule", "Lua_Archive_UnusualDeath", "{datetime}，{deceased}在{map}中意外遇害。"),
    NormalDeathWithoutAmmo = NSLOCTEXT("ArchiveModule", "Lua_Archive_NormalDeathWithoutAmmo", "{datetime}，{killer}在{map}中淘汰了{deceased}。"),
    NormalDeath = NSLOCTEXT("ArchiveModule", "Lua_Archive_NormalDeath", "{datetime}，{killer}用{weapon}在{map}中淘汰了{deceased}。"),
    NormalDeathWithAmmo = NSLOCTEXT("ArchiveModule", "Lua_Archive_NormalDeathWithAmmo", "{datetime}，{killer}用{weapon}（{ammo}）在{map}中淘汰了{deceased}。"),
    NormalDeathWithAmmoLevel = NSLOCTEXT("ArchiveModule", "Lua_Archive_NormalDeathWithAmmoLevel", "{datetime}，{killer}用{weapon}（{ammo_level}级子弹）在{map}中淘汰了{deceased}。"),
    UnusualDeathWithEquipmentValue = NSLOCTEXT("ArchiveModule", "Lua_Archive_UnusualDeathWithEquipmentValue", "{datetime}，{deceased}在{map}中意外遇害（装备价值{equipmentvalue}哈夫币）。"),
    NormalDeathWithoutAmmoWithEquipmentValue = NSLOCTEXT("ArchiveModule", "Lua_Archive_NormalDeathWithoutAmmoWithEquipmentValue", "{datetime}，{killer}在{map}中淘汰了{deceased}（装备价值{equipmentvalue}哈夫币）。"),
    NormalDeathWithEquipmentValue = NSLOCTEXT("ArchiveModule", "Lua_Archive_NormalDeathWithEquipmentValue", "{datetime}，{killer}用{weapon}在{map}中淘汰了{deceased}（装备价值{equipmentvalue}哈夫币）。"),
    NormalDeathWithAmmoWithEquipmentValue = NSLOCTEXT("ArchiveModule", "Lua_Archive_NormalDeathWithAmmoWithEquipmentValue", "{datetime}，{killer}用{weapon}（{ammo}）在{map}中淘汰了{deceased}（装备价值{equipmentvalue}哈夫币）。"),
    NormalDeathWithAmmoLevelWithEquipmentValue = NSLOCTEXT("ArchiveModule", "Lua_Archive_NormalDeathWithAmmoLevelWithEquipmentValue", "{datetime}，{killer}用{weapon}（{ammo_level}级子弹）在{map}中淘汰了{deceased}（装备价值{equipmentvalue}哈夫币）。"),
    Title = NSLOCTEXT("ArchiveModule", "Lua_Archive_Title", "选择档案"),
    DonotShortage = NSLOCTEXT("ArchiveModule", "Lua_Archive_DonotShortage", "不缺少该物品"),
    Introduction = NSLOCTEXT("ArchiveModule", "Lua_Archive_Introduction", "%s<customstyle color=\"C002\">  %d级  %s</>")
  }
}
return ArchiveConfig
