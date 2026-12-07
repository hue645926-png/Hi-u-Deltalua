local base=arg[1];local UI=dofile(base..'/login_ui.lua');local Input=dofile(base..'/input_router.lua');local key='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345';local n=0
local function check(v,message)n=n+1;assert(v,message)end
local function caption(w)if w.text then return w.text end;for _,child in ipairs(w.children or{})do local s=caption(child);if s then return s end end end
for _,profile in ipairs({'preload','boxed_clipboard','missing_clipboard'})do
 local e=dofile(base..'/tests/floating_ui_fixture.lua')();local original=e.import;local selected
 e.import=function(name)
  assert(name~='EditableTextBox','native editable widget must never be created')
  if profile=='boxed_clipboard'and name=='KismetSystemLibrary'then return{ClipboardPaste=function()return setmetatable({},{__tostring=function()return key end})end}end
  return original(name)
 end
 local ui=UI.new(e,function(value)selected=value end,function()return profile~='boxed_clipboard'and '\239\187\191 '..key..'\n'or''end,function()end,Input)
 local function button(label)for _,w in ipairs(e.widgets)do if w.kind=='Button'and caption(w)==label and next(w.OnClicked.handlers)then return w end end end
 ui.tick(.1);for i=1,30 do ui.tick(.1)end
 check(ui.error()==''and selected==nil,'loading key never submits automatically')
 local visible=false;for _,w in ipairs(e.widgets)do if w.kind=='TextBlock'and w.text==key then visible=true end end
 check(visible,'canonical key is displayed without native editable text')
 button('ĐĂNG NHẬP').OnClicked:emit();ui.tick(.1);check(selected==key,'submit uses model value')
 if profile=='boxed_clipboard'then check(ui.diagnostics().clipboard_state=='pasted'and ui.diagnostics().clipboard_return=='table','boxed clipboard text is converted')end
 button('ABC').OnClicked:emit();ui.tick(.1);button('XÓA HẾT').OnClicked:emit();ui.tick(.1)
 check(ui.diagnostics().key_length==0,'internal keyboard deliberately clears model')
 selected=nil;button('XONG').OnClicked:emit();ui.tick(.1)
 if profile~='boxed_clipboard'then button('ĐĂNG NHẬP').OnClicked:emit();ui.tick(.1);check(selected==nil,'clearing cannot resurrect a saved key')end
 ui.close()
end
print('Canonical key model PASS: '..n..' assertions; preload, boxed clipboard, explicit clear and no native editable widget')
