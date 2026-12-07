local base=arg[1];local UI=assert(loadfile(arg[2]or base..'/login_ui.lua','bt'))();local Input=dofile(base..'/input_router.lua')
local e=dofile(base..'/tests/floating_ui_fixture.lua')();local original=e.import;local nativeCalls=0;local requests=0;local selected
e.import=function(name)
 if name=='EditableTextBox'or name=='EditableText'then nativeCalls=nativeCalls+1;error('native IME widget forbidden')end
 local ctor=original(name)
 if name=='Button'or name=='TextBlock'then return function()
  local w=ctor()
  for _,method in ipairs({'SetKeyboardFocus','SetUserFocus','SetIsReadOnly','SetHintText'})do w[method]=function()nativeCalls=nativeCalls+1;error('native text-input API forbidden')end end
  return w
 end end
 return ctor
end
local copied='';e.ULuaExtension={GetFromClipboard=function()return copied end}
local ui=UI.new(e,function(key)requests=requests+1;selected=key end,function()return''end,function()end,Input,{manual=true})
local function label(w)if w.text then return w.text end;for _,child in ipairs(w.children or{})do local s=label(child);if s then return s end end end
local function button(value)for i=#e.widgets,1,-1 do local w=e.widgets[i];if w.kind=='Button'and label(w)==value and next(w.OnClicked.handlers)then return w end end end
local function click(value)assert(button(value),value).OnClicked:emit();ui.tick(.1)end
ui.tick(.1);assert(ui.error()=='',ui.error());assert(ui.diagnostics().entry_mode=='menu_keypad')
local entry
for _,w in ipairs(e.widgets)do if w.kind=='Button'and w.Slot and w.Slot.Position and w.Slot.Position.X==32 and w.Slot.Position.Y==178 then entry=w end end
assert(entry and entry.SetIsFocusable_args[1]==false)
entry.OnClicked:emit();ui.tick(.1);assert(ui.diagnostics().keyboard_open and button('Q').visibility==0,'tapping entry opens in-menu keypad')
entry.OnClicked:emit();ui.tick(.1);assert(ui.diagnostics().keyboard_open,'repeated entry taps do not toggle keypad closed')
for c in ('QWJZX-73MCY-TUYCZ'):gmatch('.')do click(c)end
click('XONG');click('ĐĂNG NHẬP');assert(requests==1 and selected=='QWJZX-73MCY-TUYCZ','complete manual entry works without native text services')
click('ABC');click('XÓA HẾT');click('XONG');selected=nil
click('DÁN VÀ ĐĂNG NHẬP');assert(ui.diagnostics().keyboard_open and requests==1,'empty/invalid clipboard uses safe keypad rather than native focus')
click('XONG');copied='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345';click('DÁN KEY');assert(requests==1 and ui.diagnostics().key_length==#copied)
click('DÁN VÀ ĐĂNG NHẬP');assert(requests==2 and selected==copied)
assert(nativeCalls==0,'no native editable, IME or focus method is attempted on any entry path')
ui.close();assert(e.added==e.removed,'safe entry bindings cleaned up')
print('Safe entry PASS: input tap, repeat tap, manual keypad, empty clipboard, paste/login and cleanup; zero native editable/focus calls')
