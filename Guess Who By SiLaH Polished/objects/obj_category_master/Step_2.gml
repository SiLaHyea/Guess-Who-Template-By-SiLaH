y = obj_category_random.y + (card + 1)*160
var fadeslowness = 150
if y > obj_category_random.ylimit - fadeslowness
{
	nonclickalpha = nonclickalphamain - clamp
	(y - obj_category_random.ylimit, 0, fadeslowness)*nonclickalphamain/fadeslowness
	clickalpha = clickalphamain - clamp
	(y - obj_category_random.ylimit, 0, fadeslowness)*clickalphamain/fadeslowness
}
else
{
	nonclickalpha = nonclickalphamain
	clickalpha = clickalphamain
}