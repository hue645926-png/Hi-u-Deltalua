-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AccountBindModule.AccountBindConfig
-- Debug source: @AccountBindConfig.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AccountBindModule/AccountBindConfig.lua
-- Native chunk: module_bytecode/000143_AccountBindConfig.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAccountBind)
UITable[UIName2ID.AccountBindPanel] = {
  UILayer = EUILayer.Pop,
  LuaPath = "DFM.Business.Module.AccountBindModule.UI.AccountBindPanel",
  BPKey = "WBP_WW_GarenaAccountBinding_Pop"
}
UITable[UIName2ID.AccountBindItem] = {
  UILayer = EUILayer.Pop,
  LuaPath = "DFM.Business.Module.AccountBindModule.UI.AccountBindItem",
  BPKey = "WBP_WW_GarenaAccountBinding_Button"
}
local AccountBindConfig = {
  ChannelName = {
    [EChannelType.kChannelApple] = "Apple",
    [EChannelType.kChannelGooglePlay] = "Google",
    [EChannelType.kChannelGarena] = "Garena",
    [EChannelType.kChannelFacebook] = "Facebook",
    [EChannelType.kChannelLine] = "Line"
  },
  Loc = {
    GarenaAccountBindSuccessedInfo = NSLOCTEXT("AccountBindModule", "Lua_AccountBind_SuccessedInfo", "账号绑定成功,请使用%s账号重新登录"),
    GarenaAccountBindCancelledInfo = NSLOCTEXT("AccountBindModule", "Lua_AccountBind_CancelledInfo", "绑定失败，请重新尝试"),
    GarenaAccountBindFailedInfo = NSLOCTEXT("AccountBindModule", "Lua_AccountBind_FailedInfo", "您尝试绑定的账号已绑定过其他游戏账号/已注册过游戏角色，请更换其他账号再次尝试绑定"),
    GarenaAccountBindingInfo = NSLOCTEXT("AccountBindModule", "Lua_AccountBinding_Info", "账号绑定流程中，请稍后再重试！"),
    GarenaAccountBindedInfo = NSLOCTEXT("AccountBindModule", "Lua_AccountBinded_Info", "已绑定"),
    GarenaAccountBindInfo = NSLOCTEXT("AccountBindModule", "Lua_AccountBind_Info", "绑定"),
    GarenaAccountBindBackToLogin = NSLOCTEXT("AccountBindModule", "Lua_AccountBind_Proto_BackToLogin", "返回登录")
  },
  GarenaIOSBindList = {
    {
      ChannelID = EChannelType.kChannelApple,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_001.GarenaAccountBinding_Sp_Icon_001'"
    },
    {
      ChannelID = EChannelType.kChannelGarena,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_004.GarenaAccountBinding_Sp_Icon_004'"
    },
    {
      ChannelID = EChannelType.kChannelFacebook,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_002.GarenaAccountBinding_Sp_Icon_002'"
    },
    {
      ChannelID = EChannelType.kChannelGooglePlay,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_003.GarenaAccountBinding_Sp_Icon_003'"
    },
    {
      ChannelID = EChannelType.kChannelLine,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_005.GarenaAccountBinding_Sp_Icon_005'"
    }
  },
  GarenaAndroidBindList = {
    {
      ChannelID = EChannelType.kChannelGarena,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_004.GarenaAccountBinding_Sp_Icon_004'"
    },
    {
      ChannelID = EChannelType.kChannelFacebook,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_002.GarenaAccountBinding_Sp_Icon_002'"
    },
    {
      ChannelID = EChannelType.kChannelGooglePlay,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_003.GarenaAccountBinding_Sp_Icon_003'"
    },
    {
      ChannelID = EChannelType.kChannelLine,
      BGPath = "Texture2D'/Game/UI/UIAtlas/Global/GarenaAccountBinding/Sp/GarenaAccountBinding_Sp_Icon_005.GarenaAccountBinding_Sp_Icon_005'"
    }
  }
}
return AccountBindConfig
