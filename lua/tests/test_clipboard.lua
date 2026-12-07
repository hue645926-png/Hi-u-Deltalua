local base=arg[1];local UI=assert(loadfile(arg[2]or base..'/login_ui.lua','bt'))();local Input=dofile(base..'/input_router.lua')
local first='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345';local second='QWJZX-73MCY-TUYCZ';local n=0
local function check(v,message)n=n+1;assert(v,message)end
local function label(w)if w.text then return w.text end;for _,c in ipairs(w.children or {})do local s=label(c);if s then return s end end end
local function scenario(provider,viaImport,mode)
 local e=dofile(base..'/tests/floating_ui_fixture.lua')();local current=first;local calls=0;local selected;local library={};local name,method
 if provider=='extension'then name,method='ULuaExtension','GetFromClipboard'
 elseif provider=='utils'then name,method='ULuautils','ClipboardPaste'
 else name,method='UGPToolGUI','GetClipboardText'end
 library[method]=function(...)
  calls=calls+1
  local args={...}
  if mode=='receiver'then assert(args[1]==library and args[2]=='','class receiver + FString out argument expected')
  elseif provider=='utils'then assert(select('#',...)==1 and args[1]=='','exact FString out argument is required')
  else assert(select('#',...)==0,'GetFromClipboard/GetClipboardText has no input arguments')end
  if mode=='boxed'then return setmetatable({},{__tostring=function()return current end})
  elseif mode=='tuple'then return true,current
  else return current end
 end
 local imp=e.import
 e.import=function(class)
  if class=='Vector2D'then return e.FVector2D elseif class=='LinearColor'then return e.FLinearColor end
  if viaImport and class==name:sub(2)then return library end
  return imp(class)
 end
 if not viaImport then e[name]=library end
 local ui=UI.new(e,function(key)selected=key end,function()return''end,function()end,Input)
 ui.tick(.1)
 local expected=(viaImport and name:sub(2)or name)..'.'..method
 check(ui.diagnostics().clipboard==expected,'the real game clipboard provider is selected: '..expected)
 check(ui.diagnostics().clipboard_state=='pasted','native clipboard read is successful')
 local function button(value)for _,w in ipairs(e.widgets)do if w.kind=='Button'and label(w)==value then return w end end end
 button('ĐĂNG NHẬP').OnClicked:emit();ui.tick(.1);check(selected==first,'initial clipboard fill submits exactly the copied key')
 current=second;selected=nil;button('DÁN KEY').OnClicked:emit();ui.tick(.1);ui.tick(.1)
 local displayed=false;for _,w in ipairs(e.widgets)do if w.kind=='TextBlock'and w.text==second then displayed=true end end
 check(displayed and selected==nil,'Dán key replaces the remembered value without logging in')
 button('DÁN VÀ ĐĂNG NHẬP').OnClicked:emit();ui.tick(.1);check(selected==second,'Dán và đăng nhập reads the newest clipboard instead of cached key')
 local inputCount=ui.diagnostics().input.actions;local readCount=calls;ui.status({phase='connecting',busy=true,message='Đang xác thực'});current=first;button('DÁN KEY').OnClicked:emit();ui.tick(.1);
 check(calls==readCount and ui.diagnostics().input.actions==inputCount,'busy state cannot read the clipboard or change selected key')
 ui.close()
end
scenario('extension',false,'string')
scenario('extension',true,'boxed')
scenario('utils',false,'string')
scenario('utils',false,'tuple')
scenario('utils',false,'receiver')
scenario('gui',false,'string')
print('Game clipboard API PASS: '..n..' assertions; ULuaExtension.GetFromClipboard, ULuautils out parameter, text conversion and both paste actions')
