x += (targetx - x)*spd

if array_length(global.musics) > 0
{
	if audio_is_playing(global.musics[global.musicqueue[global.musicwich]])
	{
		if image_alpha < 1
		{
			image_alpha += 0.05
		}
	}
	else
	{
		image_alpha -= 0.005
	}
}
else
{
	image_alpha = 0
}