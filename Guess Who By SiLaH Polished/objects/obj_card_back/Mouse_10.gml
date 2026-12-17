if !(is_undefined(connect)) and nomouse = 0 and global.cardclikcable = 1 and global.warning = 0 and global.choosencardname != ""
{
	if mouse_check_button(mb_left)
	{
	    if connect.mouse = 0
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
			connect.mouse = 1
		}
	}
	else
	{
		connect.mouse = 0
	}
}