-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BeaconfireRewardsTableStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BeaconfireRewardsTableStruct = {}

-- Original source @BeaconfireRewardsTableStruct.lua, lines 5-7.
-- First live path: PRIMARY._G[string:BeaconfireRewardsTableStruct][string:Ctor]
BeaconfireRewardsTableStruct.BeaconfireRewardsTableStruct_Ctor = function(self, BeaconfireConfig)
  self:InitBeaconfireStruct(BeaconfireConfig)
end

-- Original source @BeaconfireRewardsTableStruct.lua, lines 9-72.
-- First live path: PRIMARY._G[string:BeaconfireRewardsTableStruct][string:InitBeaconfireStruct]
BeaconfireRewardsTableStruct.BeaconfireRewardsTableStruct_InitBeaconfireStruct = function(self, BeaconfireConfig)
  self.ActionLevel = BeaconfireConfig.ActionLevel or 0
  self.UnlockType1 = BeaconfireConfig.UnlockType1 or ""
  self.UnlockName1 = BeaconfireConfig.UnlockName1 or ""
  self.TextDesc1 = BeaconfireConfig.TextDesc1 or ""
  self.IconType1 = BeaconfireConfig.IconType1 or 0
  self.IconPathOrID1 = BeaconfireConfig.IconPathOrID1 or ""
  self.IsMap1 = BeaconfireConfig.IsMap1 or 0
  self.UnlockType2 = BeaconfireConfig.UnlockType2 or ""
  self.UnlockName2 = BeaconfireConfig.UnlockName2 or ""
  self.TextDesc2 = BeaconfireConfig.TextDesc2 or ""
  self.IconType2 = BeaconfireConfig.IconType2 or 0
  self.IconPathOrID2 = BeaconfireConfig.IconPathOrID2 or ""
  self.IsMap2 = BeaconfireConfig.IsMap2 or 0
  self.UnlockType3 = BeaconfireConfig.UnlockType3 or ""
  self.UnlockName3 = BeaconfireConfig.UnlockName3 or ""
  self.TextDesc3 = BeaconfireConfig.TextDesc3 or ""
  self.IconType3 = BeaconfireConfig.IconType3 or 0
  self.IconPathOrID3 = BeaconfireConfig.IconPathOrID3 or ""
  self.IsMap3 = BeaconfireConfig.IsMap3 or 0
  self.UnlockType4 = BeaconfireConfig.UnlockType4 or ""
  self.UnlockName4 = BeaconfireConfig.UnlockName4 or ""
  self.TextDesc4 = BeaconfireConfig.TextDesc4 or ""
  self.IconType4 = BeaconfireConfig.IconType4 or 0
  self.IconPathOrID4 = BeaconfireConfig.IconPathOrID4 or ""
  self.IsMap4 = BeaconfireConfig.IsMap4 or 0
  self.RewardItemID = BeaconfireConfig.RewardItemID or 0
  self.RewardItemName = BeaconfireConfig.RewardItemName or ""
  self.RewardItemDesc = BeaconfireConfig.RewardItemDesc or ""
  self.RewardItemNum = BeaconfireConfig.RewardItemNum or 0
  self.RewardInventoryTypeStr = BeaconfireConfig.RewardInventoryTypeStr or 0
  self.IsBind = BeaconfireConfig.IsBind or 0
end

return BeaconfireRewardsTableStruct
