if global.choosencardname = ""
{
	open = true
}

targetx = mainx + plusx
targety = mainy + plusy

x += (targetx - x)*spd
y += (targety - y)*spd

if abs(targetx - x) < 1
{
	x = targetx
}
if abs(targety - y) < 1
{
	y = targety
}