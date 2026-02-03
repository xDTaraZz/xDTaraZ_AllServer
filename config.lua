Config = {}

Config.Slide = {
	enable = true,
	primaryButton = 21,      			-- ปุ่ม SHIFT
	secondaryButton = 104,				-- ปุ่ม H
	cooldown = 7 * 1000					-- เวลา คูลดาวน์สไลด์ 10 วิ
}

Config.CustomPauseMenuText = {			-- custom ชื่อ ใน เมนู esc 
	enable = true,
	text = '~b~For You'
}

Config.Waypoint = {						
	marker = {							-- marker เวลามาร์คจุดในแมพ
		enable = true,
		type = 1,
		color = {
			r = 255,
			g = 0,
			b = 0,
			a = 255
		},
		size = 5.0,
		height = 300.0,
	},
	color = {   						-- สีของมาร์ค บน แมพ
		enable = true,     				-- สามารถดูการตั้งค่าได้ที่นี่ https://docs.fivem.net/docs/game-references/hud-colors/
		index = 142,
		r = 250,
		g = 113,
		b = 120,
		a = 255
	}
}

Config.Pointing = {						-- ปิด เปิด ชี้นิ้ว
	enable = true,
	button = 'B'
}

Config.Crouch = {						-- ปิด เปิด นั่งย่อ
	enable = true,
	button = 'LCONTROL'
}

Config.HandsUp = {						-- ปิด เปิด ยกมือ
	enable = true,
	button = 'X'
}

Config.DisableWeaponR = {    			--ปิด เปิด ปืนตบ
	enable = true
}

Config.StealthKill  = {    				--ปิด เปิด สับคอ
	enable = true
}

Config.DisableAmbientSound = {			--ปิด เปิด เสียงก่อสร้าง
	enable = true
}

Config.DisableVehicleDriveByDamage = {  --ปิด เปิด ดาเมจรถชน
	enable = true
}

Config.ClearProp = {					--ปิด เปิด คำสั่งเครียพร๊อพติดมือ
	enable = true,
	command = 'clearprop'
}

Config.VehicleRadio = {	--@ ปิดวิทยุวลาขึ้นรถ
	enable = true
}

Config.DisplayRadar = {	
	enable = true
}