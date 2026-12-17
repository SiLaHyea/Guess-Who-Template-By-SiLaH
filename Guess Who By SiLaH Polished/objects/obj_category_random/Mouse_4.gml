if randomopen = false
{
	audio_play_sound(snd_inventoryopen, 1, 0)
}
else if randomopen = true
{
	audio_play_sound(snd_inventoryclose, 1, 0)
}

obj_seed.randomopen = !obj_seed.randomopen
obj_category_things.randomopen = !obj_category_things.randomopen
obj_category_master.randomopen = !obj_category_master.randomopen
randomopen = !randomopen