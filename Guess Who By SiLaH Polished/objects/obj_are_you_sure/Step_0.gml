if image_alpha < 1
{
	image_alpha += 0.05
}

x += (targetx - x)*spd
y += (targety - y)*spd

yess.x = x - xx
yess.y = y + yy
yess.image_alpha = image_alpha
yess.image_xscale = image_xscale
yess.image_yscale = image_yscale
noo.x = x + xx
noo.y = y + yy
noo.image_alpha = image_alpha
noo.image_xscale = image_xscale
noo.image_yscale = image_yscale
black.image_xscale = 10000
black.image_yscale = 10000
black.x = x
black.y = y
black.image_alpha = image_alpha/2