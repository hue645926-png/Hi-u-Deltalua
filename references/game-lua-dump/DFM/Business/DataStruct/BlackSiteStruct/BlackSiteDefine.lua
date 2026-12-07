-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.BlackSiteStruct.BlackSiteDefine
-- Debug source: @BlackSiteDefine.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/BlackSiteStruct/BlackSiteDefine.lua
-- Native chunk: module_bytecode/000010_BlackSiteDefine.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

BlackSiteDefine = {
  EBlackSiteItemDisplayType = {
    None = 1,
    Single = 2,
    Double = 3
  },
  EBlackSiteProduceLineState = {
    Normal = 1,
    Producing = 2,
    Complete = 3
  },
  EBlackSitePreconditionsType = {
    SeasonLevel = 1,
    DeviceLevel = 2,
    QualityLevel = 3,
    Task = 4
  },
  EBlackSiteEntranceType = {
    Construct = 1,
    Produce = 2,
    CollectionRoomManagement = 3,
    CollectionCatalog = 4,
    WeaponRack = 5
  },
  EBlackSiteBtnCD = {FormulaCollect = 1, Subscribe = 5},
  EBlackSiteMainPanelTabIDX = {UpgradeAndProduce = 1, CollectionRoom = 2},
  EBlackSiteProduceItemExpiredType = {
    None = 1,
    Expired = 2,
    ProduceFinishExpired = 3
  }
}
return BlackSiteDefine
