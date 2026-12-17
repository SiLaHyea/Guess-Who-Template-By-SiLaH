if keyboard_check_pressed(vk_f11)
{
	window_set_fullscreen(!(window_get_fullscreen()))
}

if room = rm_play and array_length(global.musics) > 0
{
	if !(audio_is_playing(global.musics[global.musicqueue[global.musicwich]])) and alarm[0] < 0
	{
		alarm[0] = global.musicwaitbetween
		global.musicwich += 1
		if global.musicwich > array_length(global.musics) - 1
		{
			global.musicwich = 0
		}
	}
	if keyboard_check_pressed(vk_left)
	{
		audio_stop_sound(global.musics[global.musicqueue[global.musicwich]])
	
		if global.musicwich > 0 
		{
			global.musicwich -= 1
		}
		else
		{
			global.musicwich = array_length(global.musics) - 1
		}
		alarm[0] = 1
	}
	else if keyboard_check_pressed(vk_right)
	{
		audio_stop_sound(global.musics[global.musicqueue[global.musicwich]])
	
		if global.musicwich < array_length(global.musics) - 1
		{
			global.musicwich += 1
		}
		else
		{
			global.musicwich = 0
		}
		alarm[0] = 1
	}
}