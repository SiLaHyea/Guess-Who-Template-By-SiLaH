if room = rm_choose
{	
	var str = "This is SiLaH's Guess Who game V1.0 Welcome and have fun!!!  "
	var str2 = str
	repeat(20)
	{
		str += str2
	}
	str += "CHOOSE SOMETHING ALLREADY!!!!  "
	var yy = 735
	var cl1 = 29
	var cl2 = 109
	var cl3 = 163
	
	draw_text_colour(global.roomwidth/2 + u, yy, str,
    make_color_rgb(cl1,cl2,cl3),
    make_color_rgb(cl1,cl2,cl3),
    make_color_rgb(cl1,cl2,cl3),
    make_color_rgb(cl1,cl2,cl3),
    1
	)
	draw_text_colour(global.roomwidth/2 + u - string_width(str) - 10, yy, str,
    make_color_rgb(cl1,cl2,cl3),
    make_color_rgb(cl1,cl2,cl3),
    make_color_rgb(cl1,cl2,cl3),
    make_color_rgb(cl1,cl2,cl3),
    1
	)
	draw_text_colour(global.roomwidth/2 + u + (string_width(str) + 10)*2, yy, str,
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
	
	draw_text(
	global.roomwidth/2,
	20, 
	"Choose your character...")
	u -= 4
	
	if u <= -string_width(str) - 10
	{
		u = 0
	}
}