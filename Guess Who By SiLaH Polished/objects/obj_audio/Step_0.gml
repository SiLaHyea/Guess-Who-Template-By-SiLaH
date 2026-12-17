if keyboard_check_pressed(vk_up)
{
	if audio < 1
	{
		audio += 0.05
	}
	global.mute = false
}
else if keyboard_check_pressed(vk_down)
{
	if audio > 0
	{
		audio -= 0.05
	}
	global.mute = false
}

if audio = 0
{
	global.mute = true
}

if global.mute = false
{
	audio_set_master_gain(0, audio*global.maxsound)
}
else
{
	audio_set_master_gain(0, 0)
}