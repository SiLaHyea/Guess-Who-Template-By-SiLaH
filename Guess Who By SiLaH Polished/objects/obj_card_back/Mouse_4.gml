if !(is_undefined(connect)) and nomouse = 0 and global.cardclikcable = 1 and global.warning = 0
{
	if global.choosencardname = ""
	{
		global.choosencardname = connect.name
		global.choosennumber = connect.a
		if instance_exists(obj_card_chosen)
		{
			var spr = connect.sprite_index
			with(obj_card_chosen)
			{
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
		}
		else if room != rm_play
		{
			alarm[0] = 5
		}
	}
	else
	{
		if connect.open = true
		{
			audio_play_sound(snd_SHP_Wire_Scan, 1, 0)
		}
		else
		{
			audio_play_sound(snd_buttonon2, 1, 0)
		}
		connect.open = !connect.open
	}
}