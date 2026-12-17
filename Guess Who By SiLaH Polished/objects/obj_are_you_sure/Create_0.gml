global.warning = 1

targetx = x
targety = y
spd = 0.2

xx = 100
yy = 75
black = instance_create_depth(x, y, -80, obj_black)
yess = instance_create_depth(x - xx, y + yy, -120, obj_yes_or_no)
yess.no = 0
noo = instance_create_depth(x + xx, y + yy, -120, obj_yes_or_no)
noo.no = 1

audio_play_sound(snd_inventoryopen, 1, 0)