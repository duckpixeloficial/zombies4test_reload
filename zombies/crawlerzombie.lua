

local S = minetest.get_translator("zombies4test")

local crawler_drops    = {
 {name = "zombies4test:canned_tomato", chance = 4, min = 1, max = 1},
 {name = "zombies4test:zcoin", chance = 5, min = 1, max = 1},
}

if core.get_modpath("mcl_mobitems") then 
	table.insert(crawler_drops   ,{name = "mcl_mobitems:rotten_flesh", chance = 1, min = 0, max = 2})
end

mobs:register_mob("zombies4test:crawlerzombie", {
	type = "monster",
	passive = false,
	attack_type = "dogfight",
	group_attack = true,
	pathfinding = true,
	reach = 2,
	damage = 1, -- 3
	hp_min = 10,
	hp_max = 10,
	armor = 100,
	collisionbox = {-0.4, 0, -0.4, 0.4, 0.5, 0.4},
	visual = "mesh",
	mesh = "crawlerzombie.b3d",
	textures = {
		{"crawlerzombie.png"},
	},
	makes_footstep_sound = true,
	sounds = {
		random ="zombie_angry",
		--damage = "zombie_hit",
		death = "zombie_death ",
	},
	-----------------------
	pathfinding = 1,
	fear_height = 6,
	stepheight = 1.1,
	walk_velocity = 1,
	run_velocity = 2,
	walk_chance = 50,
	stand_chance = 50,
	jump = true,
	jump_height = 1.1,
	floats = 0,
	view_range = 25,
	fall_damage = 0,
	-------------------------
	drops = {
		{name = "zombies4test:canned_tomato", chance = 4, min = 1, max = 1},
		{name = "zombies4test:zcoin", chance = 5, min = 1, max = 1},
		
	},
	water_damage = 0,
	lava_damage = 1,
	light_damage = 0,
	animation = {
		speed_normal = 15,
		speed_run = 15,
		stand_start = 0,
		stand_end = 80,
		walk_start = 100,
		walk_end = 180,
		run_start = 200,
		run_end = 240,
		punch_start = 200,
		punch_end = 240,
		die_start = 280,
		die_end = 300,
	},

	on_die = function(self, pos) -- POSIÇÃO
		self:death_anim()
		zombies_count(self, pos)
        --[[
		if core.get_modpath("mcl_experience") then 
		   mcl_experience.throw_xp(pos, 3)
		end
		]]
		
		return true -- dont remove mob until death anim finished
	end
})

mobs:register_egg("zombies4test:crawlerzombie", S("Crawler Zombie"), "zombies_egg.png",0)

