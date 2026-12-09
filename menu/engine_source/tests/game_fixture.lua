-- API game giả lập có kiểm tra đối số. Không phải bằng chứng chạy trên điện thoại.
return function()
    local e=dofile("tests/umg_fixture.lua")()
    local originalImport=e.import
    local classes={};e.classes=classes;e.enemies={};e.bullets={};e.pickups={};e.projected=0
    e.NVHMOD_RUNTIME_ROOT="/DFM/"
    e.fpsLimit=120;e.rotation={Pitch=0,Yaw=0,Roll=0}
    e.isvalid=function(object)return type(object)=="table" and object.expired~=true end
    e.import=function(name)return classes[name] or originalImport(name)end
    for _,name in ipairs({"ScrollBox","SizeBox"}) do classes[name]=function()return e.make(name)end end
    classes.ScrollBox=function()
        local scroll=e.make("ScrollBox");scroll.offset=0
        function scroll:GetScrollOffset()return self.offset end
        function scroll:SetScrollOffset(value)self.offset=math.max(0,value)end
        return scroll
    end
    for _,name in ipairs({"Pawn","Actor","RangeTarget","RangeTargetActor","GPWeaponBulletProjectile","PickupBase","InventoryPickup","InventoryPickup_DeadBody"}) do
        classes[name]={StaticClass=function()return name end}
    end
    classes.EPropertyClass={Byte=1,Object=2}
    e.slua.Array=function(kind)
        local array={values={}}
        function array:Add(value)self.values[#self.values+1]=value end
        function array:Num()return #self.values end
        function array:Get(index)return self.values[index+1]end
        return array
    end
    e.refs={};e.slua.addRef=function(object)e.refs[object]=(e.refs[object] or 0)+1 end
    e.slua.removeRef=function(object)e.refs[object]=math.max(0,(e.refs[object] or 0)-1)end
    local function copy(value)
        if type(value)~="table" then return value end
        local result={};for key,entry in pairs(value)do result[key]=copy(entry)end;return result
    end
    local function descriptor(id)
        local result={info={SkinId=id or 54,FancyColorID=0,MysticalId=0,MaterialRandomSeed=0,Wear=0}}
        function result:BuildFromModularWeaponDesc(source)self.info=copy(source.info);return true end
        function result:GetSkinInfo()return self.info end
        function result:SetSkinInfo(info)self.info=copy(info);return true end
        function result:SetSkin(id,mode)assert(mode==0);self.info.SkinId=id;return true end
        return result
    end
    classes.GPModularWeaponDesc=function()return descriptor()end
    e.makeDescriptor=descriptor
    local function weapon(id)
        local result={id=id or 18010000021,desc=descriptor(),vertical=1,horizontal=2,refreshes=0,
            WeaponDataComponentAppearance={ModifyWeaponParts=function(_,value)assert(value.info);return true end}}
        function result:GetWeaponId()return self.id end
        function result:GetModularWeaponDesc(mode)assert(mode==false);return self.desc end
        function result:RefreshConfigs(force,number)
            assert(force==true and number==0,"DFVN RefreshConfigs ABI")
            self.refreshes=self.refreshes+1
            if e.failRefresh then e.failRefresh=false;return false end
            return true
        end
        function result:GetFireRecoilVerticalScale()return self.vertical end
        function result:GetFireRecoilHorizontalScale()return self.horizontal end
        function result:SetFireRecoilVerticalScaleSimple(value)self.vertical=value end
        function result:SetFireRecoilHorizontalScaleSimple(value)self.horizontal=value end
        function result:IsFiring()return e.firing==true end
        function result:IsADS()return e.ads==true end
        function result:GetBulletSpeed()return 60000 end
        return result
    end
    e.makeWeapon=weapon;e.weapon=weapon()
    e.debugMaterial={bDisableDepthTest=false}
    local bones={"head","spine_03","spine_02","pelvis","upperarm_l","lowerarm_l","hand_l",
        "upperarm_r","lowerarm_r","hand_r","thigh_l","calf_l","foot_l","thigh_r","calf_r","foot_r","neck_01"}
    local function actor(name,x,y,bot,team)
        local result={name=name,location=e.FVector(x,y,0),scale=e.FVector(1,1,1),skin=39000000001,cameraMode=0}
        result.PlayerState={bIsABot=bot,GetPlayerName=function()return name end,GetTeamID=function()return team end}
        result.SOLCharacterEquipComponent={GetEquipmentItemIdByType=function(_,kind)return 100+kind end}
        result.Mesh={materials={[0]={name="original"}},SkeletalMesh={}}
        function result.Mesh:GetNumMaterials()return 1 end
        function result.Mesh:GetMaterial(index)return self.materials[index]end
        function result.Mesh:SetMaterial(index,value)self.materials[index]=value end
        function result.Mesh:CreateDynamicMaterialInstance(index,material)
            assert(material==e.debugMaterial)
            return {GetMaterial=function()return e.debugMaterial end,
                SetVectorParameterValue=function(self,key,color)assert(key=="Color");self.color=color end}
        end
        function result.Mesh:GetNumBones()return #bones end
        function result.Mesh:GetBoneName(index)return bones[index+1]end
        function result.Mesh:GetSocketLocation(name)
            local index=1;for i,bone in ipairs(bones)do if bone==name then index=i end end
            local z=({90,60,35,0,60,40,20,60,40,20,-20,-50,-85,-20,-50,-85,75})[index]
            return e.FVector(result.location.X,result.location.Y+(index%3)*4,z)
        end
        function result:K2_GetActorLocation()return self.location end
        function result:GetVelocity()return e.FVector(10,0,0)end
        function result:GetHealthComp()return {GetHealth=function()return 80 end,GetMaxHealth=function()return 100 end}end
        function result:GetTeamID()return team end
        function result:IsAI()return bot end
        function result:IsDead()return false end
        function result:GetName()return name end
        function result:GetRealWeapon()return self==e.character and e.weapon or nil end
        function result:GetActorScale3D()return self.scale end
        function result:SetActorScale3D(scale)self.scale=scale end
        function result:GetCurrentClientCharacterAvatarID()return self.skin end
        function result:SetCurrentClientCharacterAvatarID(id)self.skin=id end
        function result:GetGPCameraMode()return self.cameraMode end
        function result:SetGPCameraMode(reason,mode,force,blend)assert(reason==10 and force==false and blend==0);self.cameraMode=mode end
        result.CharacterFashionComponent={currentCharacterHeroID=1001,
            UpdateUsingHeroFashionData=function(_,hero,id,a,b,c)assert(hero==1001 and a and b and c);result.skin=id;return true end,
            OnRep_CharacterAvatarID=function()end}
        return result
    end
    e.makeActor=actor
    e.character=actor("Local",0,0,false,1)
    e.enemies={actor("Enemy",1000,0,false,2),actor("RangeTarget",1200,200,true,3),actor("Friend",500,0,false,1)}
    e.controller={Pawn=e.character,PlayerCameraManager={fov=90}}
    function e.controller:GetPawn()return e.character end
    function e.controller:GetControlRotation()return e.rotation end
    function e.controller:SetControlRotation(rotation)e.rotation=rotation;e.aimChanges=(e.aimChanges or 0)+1 end
    function e.controller:LineOfSightTo(target,origin,alternate)assert(type(target)=="table" and origin.Z and alternate==false);return e.covered~=true end
    function e.controller:GetInputTouchState()return 0,0,false end
    function e.controller.PlayerCameraManager:GetCameraLocation()return e.FVector(0,0,40)end
    function e.controller.PlayerCameraManager:GetFOVAngle()return self.fov end
    function e.controller.PlayerCameraManager:SetFOV(value)self.fov=value end
    e.GameplayStatics={
        GetPlayerController=function(world,index)assert(world==e.world and index==0);return e.controller end,
        GetPlayerCharacter=function(world,index)assert(world==e.world and index==0);return e.character end,
        GetGameState=function()return {PlayerArray={}}end,
        GetAllActorsOfClass=function(world,class,output)
            assert(world==e.world and output,"native out TArray")
            local source=class=="Pawn" and e.enemies or class=="GPWeaponBulletProjectile" and e.bullets or
                (class=="InventoryPickup" or class=="PickupBase" or class=="InventoryPickup_DeadBody") and e.pickups or {}
            for _,value in ipairs(source)do output:Add(value)end
        end,
    }
    classes.Rotator=function(pitch,yaw,roll)return {Pitch=pitch,Yaw=yaw,Roll=roll}end
    classes.WidgetLayoutLibrary={GetViewportSize=function()return {X=1280,Y=720}end,GetViewportScale=function()return 1 end,
        ProjectWorldLocationToWidgetPosition=function(controller,point,output,relative)
            assert(controller==e.controller and relative==false);e.projected=e.projected+1
            output.X=640+point.Y*.1;output.Y=360-point.Z*.2;return true
        end}
    classes.KismetSystemLibrary={GetConsoleVariableFloatValue=function(name)assert(name=="t.MaxFPS");return e.fpsLimit end,
        ExecuteConsoleCommand=function(world,command,controller)
            assert(world==e.world and controller==e.controller);e.fpsLimit=assert(tonumber(command:match('t%.MaxFPS (.+)')));return true
        end}
    classes.EEquipmentType={Helmet=1,Armor=2,Backpack=3}
    classes.EGPCharacterCameraModeReason={ECameraModeReason_UserXppChange=10}
    classes.EGPCharacterCameraModeType={ECameraMode_FPP=0,ECameraMode_TPP=1}
    classes.ULuaExtension={GetFromClipboard=function()return e.clipboard end}
    local delegates={OnHandleMouseButtonDownEvent=e.event(),OnHandleMouseMoveEvent=e.event(),OnHandleMouseButtonUpEvent=e.event()}
    classes.DFMGameHudDelegates={Get=function(instance)assert(instance==e.instance);return delegates end}
    e.Facade.GameFlowManager={GetWorld=function()return e.world end,GetCharacter=function()return e.character end,
        CheckIsInFrontEnd=function()return false end,IsLoading=function()return e.loading==true end}
    e.viewportClass={viewportClass=true}
    e.Facade.ResourceManager.AsyncLoadResource=function(_,owner,path,callback,extra)
        assert(owner==nil and extra==nil,"resource load uses the verified game signature")
        callback({[path]=path:find("WBP_TitleWithLine",1,true) and e.viewportClass or e.debugMaterial})
    end
    e.tables={
        ["WeaponBase/WeaponRecoilTable"]={{FireRecoilVerticalScale=2,FireRecoilHorizontalScale=3,RecoilShakePitch=4,EnableSpringGunKick=true}},
        ["WeaponBase/WeaponSpreadTable"]={{Spread=5,SpreadMax=6}},
        ["WeaponSkin/WeaponSkinDataTable"]={
            [28010050272]={BaseWeaponId=18010000021,Name="SCAR-H - Đẳng Cấp Game Thủ"},
            [28010030021]={BaseWeaponId=18010000021,Name="SCAR-H - Công Nghệ Cổ Điển"}},
        ["WeaponSkin/MeleeWeaponSkinDataTable"]={[28101250009]={MeleeWeaponID=18020000001,Name="Hắc Ưng"}},
        ["Hero/HeroFashionData"]={[39000000001]={BelongedHeroID=1001,Name="Gốc"},[39000000002]={BelongedHeroID=1001,Name="Mẫu mới"}},
        ["Hero/HeroData"]={[1001]={Name="Đặc vụ"}},
        ["WeaponSkin/WeaponFancyColorSkinTable"]={[12]={SkinId=28010050272,FancyColorID=12,Name="Xanh"}},
        ["WeaponSkin/MysticalSkinColorMaterial"]={[24]={SkinID=28010050272,AppearanceID=24,Name="Mẫu gạch"}},
    }
    e.Facade.TableManager={GetTable=function(_,path)return e.tables[path]end}
    e.package={loaded={['DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool']={GetItemName=function(id)return "Vật phẩm "..tostring(id)end}}}
    function e.waitReady(app,limit)
        for _=1,limit or 600 do
            e.frames(1)
            if app.runtime and app.runtime.ready then e.frames(2);return true end
            if app.stopped then break end
        end
        return false
    end
    return e
end
