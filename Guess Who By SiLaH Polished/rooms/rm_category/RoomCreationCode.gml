if !(instance_exists(obj_main))
{
	instance_create_depth(0, 0, 0, obj_main)
}

with(instance_create_depth(global.roomwidth/2, 850, -50, obj_seed))
{
	image_xscale = 20
	image_yscale = 7
	image_alpha = 0.5
	mainy = 850
}
var sclx = 100
var scly = 80
var yplc = 220
var xplc = -300
with(instance_create_depth(xplc, yplc, -100, obj_category_things))
{
	image_xscale = sclx
	image_yscale = scly
	txt = "Play"
	mainx = xplc - 150
	spd = 0.2
}
with(instance_create_depth(xplc, yplc + 80, -100, obj_category_things))
{
	image_xscale = sclx
	image_yscale = scly
	txt = "Generate"
	mainx = xplc - 125
	spd = 0.225
}
with(instance_create_depth(xplc, yplc + 160, -100, obj_category_things))
{
	image_xscale = sclx
	image_yscale = scly
	txt = "Delete"
	mainx = xplc - 100
	spd = 0.25
}
with(instance_create_depth(xplc, yplc + 240, -100, obj_category_things))
{
	image_xscale = sclx
	image_yscale = scly
	txt = "Copy"
	mainx = xplc - 75
	spd = 0.275
}
with(instance_create_depth(xplc, yplc + 320, -100, obj_category_things))
{
	image_xscale = sclx
	image_yscale = scly
	txt = "Paste"
	mainx = xplc - 50
	spd = 0.3
}

with(instance_create_depth(50, 28,-10, obj_audio))
{
	image_xscale = 8
	image_yscale = 8
	image_alpha = 0.25
}

var categorypos = 54

with(instance_create_depth(100, categorypos, -100, obj_category_folder))
{
	image_xscale = 50
	image_yscale = 80
}
with(instance_create_depth(100, categorypos + 80, -100, obj_category_refresh))
{
	image_xscale = 50
	image_yscale = 80
}

with(instance_create_depth(global.roomwidth/2, categorypos, -100, obj_category_random))
{
	image_xscale = 200
	image_yscale = 100
	txt = "Random"
	mainx = global.roomwidth/2
	spd = 0.275
}

for(var t = 0; t < array_length(global.allcategories); t++)
{
	with(instance_create_depth(global.roomwidth/2, 160*(t + 1) + categorypos, -100, obj_category_master))
	{
		image_xscale = 200
		image_yscale = 100
		card = t
		mainx = global.roomwidth/2
		spd = 0.25
	}
}

with(instance_create_depth(224, 80, -100, obj_scroll_wheel))
{
	scale = (image_yscale*(1/(array_length(global.allcategories) - 3)))*30
}

if (is_undefined(obj_main.start_song))
{
	if !(is_undefined(global.mainmusic))
	{
		obj_main.start_song = audio_play_sound(global.mainmusic, 1, 1, 0)
		audio_sound_gain(obj_main.start_song, 1, 10000)
	}
}