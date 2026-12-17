audio_play_sound(snd_enter, 1, 0)

if array_length(global.musics) > 0
{
	if audio_is_playing(global.musics[global.musicqueue[global.musicwich]])
	{
		audio_stop_sound(global.musics[global.musicqueue[global.musicwich]])
	}
}

if (is_undefined(obj_main.start_song))
{
	if !(is_undefined(global.mainmusic))
	{
		obj_main.start_song = audio_play_sound(global.mainmusic, 1, 1, 0)
		audio_sound_gain(obj_main.start_song, 1, 10000)
	}
}
else
{
	if !(is_undefined(obj_main.start_song))
	{
		show_debug_message(obj_main.start_song)
		audio_sound_gain(obj_main.start_song, 1, 5000)
	}
}

with(instance_create_depth(1200, 30,-10, obj_back_button))
{
	image_xscale = 8
	image_yscale = 8
}

with(instance_create_depth(50, 50,-10, obj_audio))
{
	image_xscale = 8
	image_yscale = 8
}

a = 0
xxx = 0
yyy = 0
xxxstart = 35
var _length = ceil(array_length(global.card[0])/10)
if _length <= 3
{
	_length = 4
}
else if _length > 5
{
	_length = 5
}
yyystart = 100
var kat = _length/4
size = 2.5*global.cardsize/kat
spacex = 54*size*kat*global.cardspacex
spacey = 65*size*global.cardspaceychoose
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