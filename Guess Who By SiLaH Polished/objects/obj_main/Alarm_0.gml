if room = rm_play
{
	if !(is_undefined(global.mainmusic))
	{
		if audio_is_playing(global.mainmusic) and !(is_undefined(obj_main.start_song))
		{
			audio_stop_sound(global.mainmusic)
			obj_main.start_song = undefined
		}
	}
	if array_length(global.musics) > 0
	{
		audio_play_sound(global.musics[global.musicqueue[global.musicwich]], 1, false)
		obj_music.txt = global.musicnames[global.musicqueue[global.musicwich]]
		obj_music.x -= 20
		obj_music.image_alpha = 0
	}
}