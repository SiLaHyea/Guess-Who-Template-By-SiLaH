a = 0
xxx = 0
yyy = 0
xxxstart = 40
yyystart = 100 + global.cardstarty
var _length = ceil(array_length(global.card[0])/10)
if _length <= 3
{
	_length = 4
}
else if _length > 5
{
	_length = 5
}
var kat = _length/4
size = 2.5*global.cardsize/kat
spacex = 40*size*kat*global.cardspacex
spacey = 57*size*global.cardspacey

obj_main.alarm[0] = global.musicwaitbetween

randomise()
global.musicwich = 0
global.musicqueue = array_shuffle(global.musicqueue)
if !(is_undefined(global.mainmusic))
{
	if audio_is_playing(global.mainmusic) and !(is_undefined(obj_main.start_song))
	{
		audio_sound_gain(obj_main.start_song, 0, 7000)
	}
}

with(instance_create_depth(global.roomwidth/2, global.roomheight,-50, obj_notes))
{
	image_xscale = 8
	image_yscale = 8
	targety = global.roomheight
}

with(instance_create_depth(1250, 30,-10, obj_reset_button))
{
	image_xscale = 8
	image_yscale = 8
}

with(instance_create_depth(50, 730,-10, obj_audio))
{
	image_xscale = 8
	image_yscale = 8
}

with(instance_create_depth(1250, 30,-10, obj_music))
{
	x = 50
	y = 50
	targetx = 50
	image_xscale = 5
	image_yscale = 5
	image_alpha = 0
}

repeat(array_length(global.card[0]))
{
	var spr = global.card[0][a]
	with(instance_create_depth(xxxstart + xxx*spacex, yyystart + yyy*spacey, 0, obj_card))
	{
		if other.a <= array_length(global.card[1]) - 1
		{
			name = global.card[1][other.a]
		}
		var sizekat = 1
		if sprite_exists(spr)
		{
			sprite_index = spr
			if sprite_get_width(spr) / sprite_get_height(spr) > 2/3
			{
				sizekat = sprite_get_height(spr)/48
				xlimit = sprite_get_height(spr)*(2*global.cardwidth/3)
			}
			else
			{
				sizekat = sprite_get_width(spr)/32
				ylimit = sprite_get_width(spr)*(3/2)
			}
		}
		image_xscale = other.size*global.cardwidth/sizekat
		image_yscale = other.size*global.cardwidth/sizekat
		with(instance_create_depth(x, y, 10, obj_card_back))
		{
			sprite_index = spr_card_back
			image_xscale = other.image_xscale*sizekat*global.cardwidth
			image_yscale = other.image_yscale*sizekat
			connect = other.id
		}
		a = other.a
	}
	a += 1
	xxx += 1
	if xxx >= 10
	{
		xxx = 0
		yyy += 1
	}
}
with(instance_create_depth(1070, 100, 0, obj_card_chosen))
{
	image_xscale = 7.5
	image_yscale = 7.5
	with(instance_create_depth(x, y, 10, obj_card_back))
	{
		sprite_index = spr_card_back
		image_xscale = other.image_xscale
		image_yscale = other.image_yscale
		connect = other.id
		nomouse = 1
	}
	
	if global.choosencardname != ""
	{
		var spr = global.card[0][global.choosennumber]
		var sizekat = 1
		if sprite_exists(spr)
		{
			sprite_index = spr
			if sprite_get_width(spr) / sprite_get_height(spr) > 2/3
			{
				sizekat = sprite_get_height(spr)/48
				xlimit = sprite_get_height(spr)*(2/3)
			}
			else
			{
				sizekat = sprite_get_width(spr)/32
				ylimit = sprite_get_width(spr)*(3/2)
			}
		}
		image_xscale = 7.5/sizekat
		image_yscale = 7.5/sizekat
	}
	alarm[0] = 1
}