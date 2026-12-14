package.path="./?.lua;"..package.path
local App=require("nvhmod.app")
local Settings=require("nvhmod.settings")
local fixture=dofile("tests/game_fixture.lua")
local checks=0
local function check(v,m)checks=checks+1;assert(v,m)end
local function near(a,b)return math.abs(a-b)<1e-6 end
local function run(dpi)
    local e=fixture()
    e.classes.WidgetLayoutLibrary.GetViewportScale=function()return dpi end
    local app=App.new(e,{});app:start();check(e.waitReady(app),"prepared UI becomes ready")
    local menu=app.menu;menu:switchPage("aim");e.frames(3)
    local delegates=e.classes.DFMGameHudDelegates.Get(e.instance)
    local function point(x,y,id)return{GetScreenSpacePosition=function()return e.FVector2D(x,y)end,GetPointerIndex=function()return id or 0 end}end
    local function bounds(slider)
        return menu.left+(menu.bodyLeft+slider.x)*menu.scale,
            menu.top+(menu.bodyTop+slider.y-(menu.scrollOffset or 0)+slider.h/2)*menu.scale,
            slider.w*menu.scale
    end
    local function find(key,page)
        for _,slider in ipairs(menu.sliders)do if slider.key==key and slider.pageKey==(page or menu.page)then return slider end end
        error("missing slider "..key)
    end
    local function selectGroup(group)
        e.frames(8)
        menu.goldGroups.aim[group].button.button.OnClicked:emit();e.frames(3)
        assert(menu.goldSelected.aim==group)
    end
    local function drag(slider,ratio)
        if slider.pageKey=="aim" and slider.groupKey~=menu.goldSelected.aim then selectGroup(slider.groupKey)end
        local x,y,w=bounds(slider)
        delegates.OnHandleMouseButtonDownEvent:emit(point(x+w*.5,y))
        delegates.OnHandleMouseMoveEvent:emit(point(x+w*ratio,y))
        delegates.OnHandleMouseButtonUpEvent:emit(point(x+w*ratio,y))
        e.frames(1)
    end
    local before=#e.widgets
    selectGroup(2)
    local recoil
    for _,entry in ipairs(menu.targets)do if entry.pageKey=="aim" and entry.optionKey=="aim_recoil"then recoil=entry end end
    check(recoil~=nil and recoil.text:GetText()=="Bù giật dọc khi bắn","recoil on/off is a prepared, visible AIM control")
    check(recoil.rect.y>=menu.top+menu.bodyTop*menu.scale and recoil.rect.y+recoil.rect.h<=menu.top+(menu.bodyTop+menu.bodyHeight)*menu.scale,"recoil toggle is visible without scrolling")
    recoil.button.OnClicked:emit();e.frames(2)
    check(app.config.values.aim_recoil==true,"recoil menu toggle enables the feature")
    local radius=find("aim_radius")
    check(menu.scrollMax==0,"AIM controls fit the selected group")
    drag(radius,1);check(app.config.values.aim_radius==500,"delegate drag reaches slider maximum")
    drag(radius,-1);check(app.config.values.aim_radius==10,"drag beyond track clamps to minimum")
    drag(radius,.5)
    check(app.config.values.aim_radius==260,"slider quantizes to its declared step")
    check(menu.scrollOffset==0,"horizontal slider drag does not scroll menu")
    drag(find("aim_recoil_degrees"),1)
    check(near(app.config.values.aim_recoil_degrees,1.5),"fractional recoil slider reaches 1.5 degrees")
    drag(find("prediction_strength"),.25)
    check(app.config.values.prediction_strength==50,"prediction slider directly changes strength")
    check(#e.widgets==before,"dragging creates no widgets")
    -- Nhấn trực tiếp vào thanh phải đổi giá trị, không cần có mouse-move.
    selectGroup(1)
    local x,y,w=bounds(radius)
    delegates.OnHandleMouseButtonDownEvent:emit(point(x+w,y))
    delegates.OnHandleMouseButtonUpEvent:emit(point(x+w,y));e.frames(1)
    check(app.config.values.aim_radius==500,"tapping the track sets value immediately")
    -- Cộng/trừ vẫn hoạt động sau thao tác kéo và tuân theo cùng step.
    e.frames(8)
    local plus
    for _,entry in ipairs(menu.targets)do
        if entry.pageKey=="aim" and entry.text:GetText()=="−" and near(entry.y,radius.y)then plus=entry;break end
    end
    check(plus~=nil,"minus button remains next to slider")
    plus.button.OnClicked:emit();e.frames(2)
    check(app.config.values.aim_radius==490,"minus remains functional after dragging")
    -- Poll cảm ứng không cần delegate; pixel được đổi đúng theo DPI.
    local touch={down=false,x=0,y=0}
    e.controller.GetInputTouchState=function(_,finger)if finger==0 then return touch.x,touch.y,touch.down end;return 0,0,false end
    x,y,w=bounds(radius)
    touch.x=(x+w*.25)*dpi;touch.y=y*dpi;touch.down=true;e.frames(1)
    touch.x=(x+w)*dpi;e.frames(1);touch.down=false;e.frames(1)
    check(app.config.values.aim_radius==500,"touch polling drags at DPI "..dpi)
    local old=app.config.values.aim_radius
    menu:switchPage("fps");e.frames(1)
    delegates.OnHandleMouseButtonDownEvent:emit(point(x,y))
    delegates.OnHandleMouseMoveEvent:emit(point(x+w,y))
    delegates.OnHandleMouseButtonUpEvent:emit(point(x+w,y));e.frames(1)
    check(app.config.values.aim_radius==old,"hidden-page slider cannot change AIM settings")
    -- Trang có cuộn: hit-test phải trừ đúng scroll offset.
    menu:switchPage("esp");e.frames(1)
    local s=find("font_size")
    menu:setScroll(math.max(0,s.y-150));e.frames(1)
    local scrolled=menu.scrollOffset
    drag(s,1)
    check(app.config.values.font_size==32 and menu.scrollOffset==scrolled,"slider hit-testing respects scrolled content")
    menu:setOpen(false)
    check(menu:beginGesture(x,y)==nil,"closed menu sliders ignore touch")
    app:stop()
end
run(1);run(.75)
print("Slider input PASS: "..checks.." assertions; native delegates, touch polling, DPI, scroll, hidden tabs and zero widget allocation")
