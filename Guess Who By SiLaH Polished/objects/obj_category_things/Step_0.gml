if global.cardclikcable = 1 and global.warning = 0
{
	if point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)
	{
		image_alpha = 0.8
	}
	else
	{

		image_alpha = 0.2
	}
}
else
{
	image_blend = $7E22A3
}

if 
randomopen = false or 
(txt = "Copy" and (global.seed = clipboard_get_text() or global.seed = "")) or 
(txt = "Play" and global.seed = "") or
(txt = "Delete" and global.seed = "")
{
	targetx = mainx
}
else
{
	targetx = 150
}

x += (targetx - x)*spd