if ylimit != 0
{
	draw_sprite_part_ext(
	    sprite_index,
	    image_index,
	    0,
		(sprite_get_height(sprite_index) - ylimit)/2,
	    sprite_get_width(sprite_index),
	    ylimit,
	    x - sprite_xoffset,
	    y - sprite_yoffset,
	    image_xscale,
	    image_yscale,
	    image_blend,
	    image_alpha
	)
}

else if xlimit != 0
{
	draw_sprite_part_ext(
	    sprite_index,
	    image_index,
	    (sprite_get_width(sprite_index) - xlimit)/2,
		0,
	    xlimit,
	    sprite_get_height(sprite_index),
	    x - sprite_xoffset,
	    y - sprite_yoffset,
	    image_xscale,
	    image_yscale,
	    image_blend,
	    image_alpha
	)
}

else
{
	draw_self()
}

if global.choosencardname = ""
{
	draw_text(
	450,
	20, 
	"Choose your character...")
}
else
{
	var pl = sprite_get_width(sprite_index)/2
	if xlimit != 0
	{
		pl = xlimit/2
	}
	
	draw_text(
	x + pl*image_xscale,
	500, 
	"Your Character is:")
	
	draw_text(
	x + pl*image_xscale,
	550, 
	global.choosencardname)
}