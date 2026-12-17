draw_self()

if global.seed = ""
{
	str = "Paste or generate a seed"
	draw_set_alpha(0.1)
	draw_text(x, y - 15, str)
}
else
{
	str = global.seed
	draw_set_alpha(0.6)
	
	var yy = y - 15
	
	draw_text_colour(global.roomwidth/2 + u, yy, str,
	make_color_rgb(cl1,cl2,cl3),
	make_color_rgb(cl1,cl2,cl3),
	make_color_rgb(cl1,cl2,cl3),
	make_color_rgb(cl1,cl2,cl3),
	1
	)
	draw_text_colour(global.roomwidth/2 + u + string_width(str) + 10, yy, str,
	make_color_rgb(cl1,cl2,cl3),
	make_color_rgb(cl1,cl2,cl3),
	make_color_rgb(cl1,cl2,cl3),
	make_color_rgb(cl1,cl2,cl3),
	1
	)

	u -= 4

	if u <= -string_width(str) - 10
	{
		u = 0
	}
}

draw_set_alpha(1)