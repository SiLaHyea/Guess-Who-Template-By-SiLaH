if no = 1
{
	global.warning = 0
	global.cardclikcable = 1
	instance_destroy(obj_are_you_sure)
}
else
{
	global.warning = 0
	global.cardclikcable = 1
	keyboard_string = ""
	global.choosencardname = ""
	global.choosennumber = undefined
	room_goto(rm_choose)
}