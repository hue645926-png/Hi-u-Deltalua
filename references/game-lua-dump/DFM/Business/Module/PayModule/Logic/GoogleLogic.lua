-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PayModule.Logic.GoogleLogic
-- Debug sources: @GoogleLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GoogleLogic = {}

-- Original source @GoogleLogic.lua, lines 15-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:AddListener]
GoogleLogic.AddListener = function()
  Module.Login.Config.Events.evtOnLanguageChanged:AddListener(this._OnLanguageChanged)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:AddListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:AddListener(this._OnSDKWebBrowserCallback)
  Server.PayServer.Events.evtOnPayServerError:AddListener(this._OnPayServerError)
  Server.PayServer.Events.evtRechargeDataChanged:AddListener(this._OnServerRechargeDataChanged)
end

-- Original source @GoogleLogic.lua, lines 23-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:RemoveListener]
GoogleLogic.RemoveListener = function()
  Module.Login.Config.Events.evtOnLanguageChanged:RemoveListener(this._OnLanguageChanged)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:RemoveListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback:RemoveListener(this._OnSDKWebBrowserCallback)
  Server.PayServer.Events.evtOnPayServerError:RemoveListener(this._OnPayServerError)
  Server.PayServer.Events.evtRechargeDataChanged:RemoveListener(this._OnServerRechargeDataChanged)
end

-- Original source @GoogleLogic.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:_OnCultureChanged]
GoogleLogic.OnCultureChanged = function()
  Server.PayServer:ReqUpdateGwalletInfo()
end

-- Original source @GoogleLogic.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:GetProductInfo]
GoogleLogic.GetProductInfo = function(productIdList)
  Server.PayServer:ReqGetProductInfo(productIdList)
end

-- Original source @GoogleLogic.lua, lines 41-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:Pay]
GoogleLogic.Pay = function(url_params)
  if DFHD_LUA == 1 then
    local extraJson = "{\"webview_window_scale\":0.8}"
    loginfo("[GoogleLogic] Pay url:", url_params, " --extraJson:", extraJson)
    if _use_msdk_browser then
      Module.GCloudSDK:OpenUrl(url_params, 2, false, true, extraJson, true, {useSDKWebBrowser = true})
    else
      local webContentTitle = Module.Pay.Config.Loc.WebViewTitle
      local scale = 0.8
      Module.GCloudSDK:OpenSDKWebBrowserUrl({
        url = url_params,
        title = webContentTitle,
        width_scale = scale,
        height_scale = scale
      })
    end
    Module.CommonTips:ShowConfirmWindowWithSingleBtnAlwaysCallback(Module.Pay.Config.Loc.PayWithWebView, GoogleLogic.ReapplyReceipt, Module.Pay.Config.Loc.PayWithWebViewSucc)
  end
end

-- Original source @GoogleLogic.lua, lines 57-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:ReapplyReceipt]
GoogleLogic.ReapplyReceipt = function()
  local function fOnCSPayDoMidasReprovideRes(res)
    Module.Pay:OnPayFinished()
    
    if res.result == 0 then
      logerror("GoogleLogic PayServer:ReqMidasReprovide success")
    else
      logerror("GoogleLogic PayServer:ReqMidasReprovide res.result:" .. tostring(res.result))
      Server.PayServer.Events.evtOnPayServerError:Invoke(res.result)
    end
  end

  Server.PayServer:ReqMidasReprovide(fOnCSPayDoMidasReprovideRes)
end

-- Original source @GoogleLogic.lua, lines 70-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:_OnGCloudSDKWebBrowserCallback]
GoogleLogic.OnGCloudSDKWebBrowserCallback = function(type, jsonData)
  loginfo("GoogleLogic._OnThirdSDKWebBrowserCallback type:", type, " jsonData:", jsonData)
  GoogleLogic.ReapplyReceipt()
  if jsonData and jsonData ~= "" then
    local JsonData = Json.decode(jsonData)
    if JsonData.goToRecharge then
      Module.Store:ShowStoreRechargeMainPanle()
    end
  end
end

-- Original source @GoogleLogic.lua, lines 81-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:_OnSDKWebBrowserCallback]
GoogleLogic.OnSDKWebBrowserCallback = function(param)
  loginfo("GoogleLogic._OnSDKWebBrowserCallback param:", param)
  GoogleLogic.ReapplyReceipt()
  if param == "goToRecharge" then
    loginfo("GoogleLogic._OnSDKWebBrowserCallback goToRecharge")
    Module.Store:ShowStoreRechargeMainPanle()
  end
end

-- Original source @GoogleLogic.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:GetBusinessId]
GoogleLogic.GetBusinessId = function()
  return _businessId
end

-- Original source @GoogleLogic.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:ShowRequireGoogleScopeTip]
GoogleLogic.ShowRequireGoogleScopeTip = function()
  Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.Pay.Config.Loc.RequireGoogleScopeTip)
end

-- Original source @GoogleLogic.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:_OnPayServerError]
GoogleLogic.OnPayServerError = function(errorCode)
  if errorCode == Err.PayGooglePcTokenIsInvalid then
    GoogleLogic.ShowRequireGoogleScopeTip()
  end
end

-- Original source @GoogleLogic.lua, lines 109-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PayModule.Logic.GoogleLogic][string:_OnServerRechargeDataChanged]
GoogleLogic.OnServerRechargeDataChanged = function()
  local rechargeItemList = Server.PayServer:GetRechargeItemList()
  logwarning("[GoogleLogic] _OnServerRechargeDataChanged")
  if rechargeItemList == nil then
    logerror("CentauriLogic._OnServerRechargeDataChanged rechargeItemList is nil")
    return
  end
  local productIdList = {}
  for _, rechargeItem in pairs(rechargeItemList) do
    table.insert(productIdList, rechargeItem.product_id)
  end
  GoogleLogic.GetProductInfo(productIdList)
end

return GoogleLogic
