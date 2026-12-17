obj_scroll_wheel_front.y = 
y + ((sprite_get_height(sprite_index) - 4)*image_yscale - scale)*value


if !(is_undefined(my_front))
{
	if instance_exists(my_front)
	{
		with(my_front)
		{
			x = other.x - other.image_xscale*(other.xsc - 1)/2
		}
	}
}