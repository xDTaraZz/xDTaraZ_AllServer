ESX = exports["es_extended"]:getSharedObject()

AddEventHandler("playerSpawned", function()
    SetMapZoomDataLevel(0, 0.96, 0.9, 0.08, 0.0, 0.0)
    SetMapZoomDataLevel(1, 1.6, 0.9, 0.08, 0.0, 0.0)
    SetMapZoomDataLevel(2, 8.6, 0.9, 0.08, 0.0, 0.0)
    SetMapZoomDataLevel(3, 12.3, 0.9, 0.08, 0.0, 0.0)
    SetMapZoomDataLevel(4, 22.3, 0.9, 0.08, 0.0, 0.0)

    -- SetRadarZoom(1100)
    if Config.DisplayRadar and Config.DisplayRadar.enable then
        DisplayRadar(false)
    end
end)

CreateThread(function()
	if Config.Slide.enable then 
		CreateThread(function()
			while true do
				Wait(7)
				if IsPedOnFoot(PlayerPedId()) then
					if not IsPedRagdoll(PlayerPedId()) then
						if IsControlPressed(0, Config.Slide.primaryButton) then
							Wait(100)
							if IsControlPressed(0, Config.Slide.secondaryButton) and not IsEntityInWater(PlayerPedId()) then
								while (not HasAnimDictLoaded("missheistfbi3b_ig6_v2")) do RequestAnimDict("missheistfbi3b_ig6_v2") Wait(0) end							
								SetPedMoveRateOverride(PlayerPedId(), 1.25)
								ClearPedSecondaryTask(PlayerPedId())
								TaskPlayAnim(PlayerPedId(), "missheistfbi3b_ig6_v2", "rubble_slide_gunman", 3.0, 1.0, -1, 01, 0, 0, 0, 0)
								ApplyForceToEntityCenterOfMass(PlayerPedId(), 1, 0, 12.8, 0.8, true, true, true, true)
								Wait(250)
								TaskPlayAnim(PlayerPedId(), "missheistfbi3b_ig6_v2", "exit", 3.0, 1.0, -1, 01, 0, 0, 0, 0)
								ClearPedSecondaryTask(PlayerPedId())
								Wait(Config.Slide.cooldown)
							end
						else
							Wait(500)				
						end
					end
				else
					Wait(500)			
				end
			end		
		end)
	end
	CreateThread(function()
		if Config.CustomPauseMenuText.enable then 
			AddTextEntry('FE_THDR_GTAO', Config.CustomPauseMenuText.text)
		end
		if Config.Waypoint.color.enable then 
			ReplaceHudColourWithRgba(Config.Waypoint.color.index, Config.Waypoint.color.r, Config.Waypoint.color.g, Config.Waypoint.color.b, Config.Waypoint.color.a)
		end
		if Config.DisableAmbientSound.enable then 
			StartAudioScene("DLC_MPHEIST_TRANSITION_TO_APT_FADE_IN_RADIO_SCENE")
			SetStaticEmitterEnabled("LOS_SANTOS_VANILLA_UNICORN_01_STAGE",true)
			SetStaticEmitterEnabled("LOS_SANTOS_VANILLA_UNICORN_02_MAIN_ROOM",true)
			SetStaticEmitterEnabled("LOS_SANTOS_VANILLA_UNICORN_03_BACK_ROOM",true)
			SetAmbientZoneListStatePersistent("AZL_DLC_Hei4_Island_Disabled_Zones",false,true)
			SetAmbientZoneListStatePersistent("AZL_DLC_Hei4_Island_Zones",true,true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_STREETRACE",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_SALTON_DIRT_BIKE",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_SALTON",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_POLICE_NEXT_TO_CAR",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_POLICE_CAR",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_POLICE_BIKE",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_MILITARY_PLANES_SMALL",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_MILITARY_PLANES_BIG",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_MECHANIC",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_EMPTY",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_BUSINESSMEN",true)
			SetScenarioTypeEnabled("WORLD_VEHICLE_BIKE_OFF_ROAD_RACE",true)
			StartAudioScene("FBI_HEIST_H5_MUTE_AMBIENCE_SCENE")
			StartAudioScene("CHARACTER_CHANGE_IN_SKY_SCENE")
			SetAudioFlag("PoliceScannerDisabled",true)
			SetAudioFlag("DisableFlightMusic",true)
			SetPlayerCanUseCover(PlayerId(),true)
			SetRandomEventFlag(true)
			SetDeepOceanScaler(0.0)
		end
		if Config.Waypoint.marker.enable then 
			while true do
				local sleep = 1000
				if IsWaypointActive() then
					sleep = 3
					local coords = Citizen.InvokeNative(0xFA7C7F0AADF25D09, GetFirstBlipInfoId(8), Citizen.ResultAsVector())
					local height =  #(GetEntityCoords(PlayerPedId()) - coords)
					if (height > Config.Waypoint.marker.height) then
						height = Config.Waypoint.marker.height
					elseif (height < 30.0) then
						height = 30.0
					end
					DrawMarker( Config.Waypoint.marker.type,  coords.x,  coords.y,  coords.z,  0, 0, 0, 0, 0, 0,  Config.Waypoint.marker.size,  Config.Waypoint.marker.size,  height,  Config.Waypoint.marker.color.r, Config.Waypoint.marker.color.g, Config.Waypoint.marker.color.b, Config.Waypoint.marker.color.a,  0, 0, 2, 0, 0, 0, 0 )
				end
				Wait(sleep)
			end
		end
	end)
	if Config.DisableWeaponR.enable then 
		CreateThread(function()
			while true do
				Citizen.Wait(0)
				DisableControlAction(1, 36,true)
				DisableControlAction(2, 36,true)
				if IsPedArmed(PlayerPedId(), 6) then
					DisableControlAction(1, 140, true)
					DisableControlAction(1, 141, true)
					DisableControlAction(1, 142, true)		
				else
					Citizen.Wait(300)
				end
			end
		end)
	end
	CreateThread(function()
		while true do
			SetPedCanLosePropsOnDamage(PlayerPedId(),false,0)
			SetPedConfigFlag(PlayerPedId(), 35, false)
			N_0xf4f2c0d4ee209e20() 
			N_0x9e4cfff989258472() 
			SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)
			if Config.DisableVehicleDriveByDamage.enable then 
				SetPlayerVehicleDamageModifier(PlayerId(), 0.1) 
				N_0x4757f00bc6323cfe(GetHashKey('WEAPON_RAMMED_BY_CAR'), 0.0)
				N_0x4757f00bc6323cfe(GetHashKey('WEAPON_RUN_OVER_BY_CAR'), 0.0)
			end
			Wait(1000)
		end
	end)
	if Config.StealthKill.enable then 
		CreateThread(function()
			while true do
				Wait(0)
				DisableControlAction(1, 36,true)
				DisableControlAction(2, 36,true)
			end
		end)
	end
end)

if Config.Crouch.enable then 
	local crouched = false
	RegisterKeyMapping('crouched', 'Crouched', 'keyboard', Config.Crouch.button)
	RegisterCommand('crouched', function()
		if DoesEntityExist(PlayerPedId()) and not IsEntityDead(PlayerPedId()) then 
            if not GetCurrentPedWeapon(PlayerPedId()) == GetHashKey("WEAPON_UNARMED") then return end
			if not IsPauseMenuActive() then 
				RequestAnimSet( "move_ped_crouched" )
				while (not HasAnimSetLoaded( "move_ped_crouched" )) do Wait(0) end 
				if crouched == true  then 
					ResetPedMovementClipset(PlayerPedId(), 0 )
					crouched = false 
				elseif crouched == false  then
					SetPedMovementClipset(PlayerPedId(), "move_ped_crouched",0.25)
					crouched = true 
				end	
			end 
		end 
	end)   
end

if Config.Pointing.enable then 
	local mp_pointing = false
	local keyPressed = false
	local once = false
	local oldval = false
	local oldvalped = false
	local function startPointing()
		RequestAnimDict("anim@mp_point")
		while not HasAnimDictLoaded("anim@mp_point") do
			Citizen.Wait(0)
		end
		SetPedCurrentWeaponVisible(PlayerPedId(), 0, 1, 1, 1)
		SetPedConfigFlag(PlayerPedId(), 36, 1)
		Citizen.InvokeNative(0x2D537BA194896636, PlayerPedId(), "task_mp_pointing", 0.5, 0, "anim@mp_point", 24)
		RemoveAnimDict("anim@mp_point")
	end

	local function stopPointing()
		Citizen.InvokeNative(0xD01015C7316AE176, PlayerPedId(), "Stop")
		if not IsPedInjured(PlayerPedId()) then
			ClearPedSecondaryTask(PlayerPedId())
		end
		if not IsPedInAnyVehicle(PlayerPedId(), 1) then
			SetPedCurrentWeaponVisible(PlayerPedId(), 1, 1, 1, 1)
		end
		SetPedConfigFlag(PlayerPedId(), 36, 0)
		ClearPedSecondaryTask(PlayerPedId())
	end
	RegisterKeyMapping('point', 'point', 'keyboard', Config.Pointing.button)
	RegisterCommand('point', function()
		if not IsPedInAnyVehicle(PlayerPedId(), true) then
        --  if GetSelectedPedWeapon(PlayerPedId()) ~= GetHashKey("WEAPON_UNARMED") then return end
			if not once then
				once = true
				while true do
					Citizen.Wait(0)

						if not keyPressed then
							if  not mp_pointing and IsPedOnFoot(PlayerPedId()) then

								Citizen.Wait(200)
								if not IsControlPressed(0, 29) then
									SetCurrentPedWeapon(PlayerPedId(), GetHashKey("WEAPON_UNARMED"), true)
									keyPressed = true
									startPointing()
									mp_pointing = true
								else
									keyPressed = true
									while IsControlPressed(0, 29) do
										Citizen.Wait(50)
									end
								end
							elseif (IsControlPressed(0, 29) and mp_pointing) or (not IsPedOnFoot(PlayerPedId()) and mp_pointing) then
								keyPressed = true
								mp_pointing = false
								stopPointing()
							end
						end

						if keyPressed then
							if not IsControlPressed(0, 29) then
								keyPressed = false
							end
						end
						if Citizen.InvokeNative(0x921CE12C489C4C41, PlayerPedId()) and not mp_pointing then
							stopPointing()
						end
						if Citizen.InvokeNative(0x921CE12C489C4C41, PlayerPedId()) then
							if not IsPedOnFoot(PlayerPedId()) then
								stopPointing()
							else
								local camPitch = GetGameplayCamRelativePitch()
								if camPitch < -70.0 then
									camPitch = -70.0
								elseif camPitch > 42.0 then
									camPitch = 42.0
								end
								camPitch = (camPitch + 70.0) / 112.0

								local camHeading = GetGameplayCamRelativeHeading()
								local cosCamHeading = Cos(camHeading)
								local sinCamHeading = Sin(camHeading)
								if camHeading < -180.0 then
									camHeading = -180.0
								elseif camHeading > 180.0 then
									camHeading = 180.0
								end
								camHeading = (camHeading + 180.0) / 360.0

								local blocked = 0
								local nn = 0

								local coords = GetOffsetFromEntityInWorldCoords(PlayerPedId(), (cosCamHeading * -0.2) - (sinCamHeading * (0.4 * camHeading + 0.3)), (sinCamHeading * -0.2) + (cosCamHeading * (0.4 * camHeading + 0.3)), 0.6)
								local ray = Cast_3dRayPointToPoint(coords.x, coords.y, coords.z - 0.2, coords.x, coords.y, coords.z + 0.2, 0.4, 95, PlayerPedId(), 7);
								nn,blocked,coords,coords = GetRaycastResult(ray)

								Citizen.InvokeNative(0xD5BB4025AE449A4E, PlayerPedId(), "Pitch", camPitch)
								Citizen.InvokeNative(0xD5BB4025AE449A4E, PlayerPedId(), "Heading", camHeading * -1.0 + 1.0)
								Citizen.InvokeNative(0xB0A6CFD2C69C1088, PlayerPedId(), "isBlocked", blocked)
								Citizen.InvokeNative(0xB0A6CFD2C69C1088, PlayerPedId(), "isFirstPerson", Citizen.InvokeNative(0xEE778F8C7E1142E2, Citizen.InvokeNative(0x19CAFA3C87F7C2FF)) == 4)
							end
						end	
						if not once then
							break
						end
				end
			else
				once = false	
			end
		end
	end)
end

if Config.HandsUp.enable then 
	local handsup = false
	RegisterKeyMapping('handsup', 'Hands Up', 'keyboard', Config.HandsUp.button)
	RegisterCommand('handsup', function()
		if not IsPedInAnyVehicle(PlayerPedId(), true) then        
            if GetSelectedPedWeapon(PlayerPedId()) ~= GetHashKey("WEAPON_UNARMED") then return end
			if not handsup then
				handsup = true     
				local dict = "missminuteman_1ig_2"
				while (not HasAnimDictLoaded(dict)) do
					RequestAnimDict(dict)
					Citizen.Wait(0)
				end   
				TaskPlayAnim(PlayerPedId(), dict, "handsup_enter", 8.0, 8.0, -1, 50, 0, false, false, false)
				SetCurrentPedWeapon(PlayerPedId(), GetHashKey("WEAPON_UNARMED"), true)
			else
				ClearPedSecondaryTask(PlayerPedId())                    
				handsup = false                                     
			end
		end
	end)
end

if Config.ClearProp.enable then 
	RegisterCommand(Config.ClearProp.command, function()
		local prop = GetGamePool('CObject')
		for _,v in ipairs(prop) do 
			if IsEntityAttachedToEntity(PlayerPedId(),v) then 
				DeleteObject(v)
			end
		end
	end)
end

if Config.VehicleRadio.enable then
	local current = nil
	local onEntercar = false

	local function DisableRadiooo(vehicle)
		if vehicle and vehicle ~= 0 then
			SetVehRadioStation(vehicle, "OFF")
			SetVehicleRadioEnabled(vehicle, false)
		end
	end

	AddEventHandler("esx:enteringVehicle", function()
		onEntercar = true
	end)

	AddEventHandler("esx:enteringVehicleAborted", function()
		onEntercar = false
	end)

	AddEventHandler("esx:enteredVehicle", function()
		if not onEntercar then
			onEntercar = false
		end
		current = GetVehiclePedIsIn(PlayerPedId(), false)
		DisableRadiooo(current)
	end)

	AddEventHandler("esx:exitedVehicle", function()
		current = nil
		onEntercar = false
	end)
end

if Config.DisplayRadar.enable then
	DisplayRadar(false)

	AddEventHandler("esx:enteredVehicle", function()
		local ped = PlayerPedId()
		if IsPedInAnyVehicle(ped, false) and not IsEntityDead(ped) then
            SetRadarZoom(1100)
			DisplayRadar(true)
		end
	end)

	AddEventHandler("esx:exitedVehicle", function()
        SetRadarZoom(1100)
		DisplayRadar(false)
	end)
end