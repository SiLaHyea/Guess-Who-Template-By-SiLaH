if array_length(global.allcategories) > 0
{
	if global.cardclikcable = 1 and global.warning = 0
	{
		if point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)
		{
			image_alpha = 1
		}
		else
		{

			image_alpha = 0.5
		}
	}
	else
	{
		image_blend = $7E22A3
	}

	if randomopen = false
	{
		targetx = mainx
	}
	else
	{
		targetx = mainx + 250
	}

	x += (targetx - x)*spd

	plusy += (targetplusy - plusy)*scrollcomebackspeed
	y = mainy + plusy

	if instance_exists(obj_scroll_wheel_front)
	{
		with(obj_scroll_wheel)
		{
			value = other.plusy/other.targetyrangemin
			x = other.x - (global.roomwidth/2 - 224)
		}
	}
}
else
{
	if instance_exists(obj_category_folder)
	{
		obj_category_folder.x = x
		obj_category_folder.y = y
		obj_category_folder.image_xscale = image_xscale
		obj_category_folder.image_yscale = image_yscale
		obj_category_folder.txt = "Add category +"
	}
	if instance_exists(obj_category_refresh)
	{
		obj_category_refresh.x = x
		obj_category_refresh.y = y + 160
		obj_category_refresh.image_xscale = image_xscale
		obj_category_refresh.image_yscale = image_yscale
		obj_category_refresh.txt = "Refresh"
	}
	instance_destroy()
}