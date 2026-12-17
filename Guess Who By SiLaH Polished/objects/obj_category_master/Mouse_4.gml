var width = global.cardwidth
var size = global.cardsize
var spacex = global.cardspacex
var spacey = global.cardspacey
var starty = global.cardstarty
var spaceychoose = global.cardspaceychoose

global.card = global.allcategories[card]
var length = ceil(array_length(global.card[0])/10)
if length >= 5
{
	width = 1.1
	size = 1
	spacex = 1
	spacey = 1.1
	spaceychoose = 1
	starty = -10
}
else if length <= 4
{
	width = 1
	size = 1
	spacex = 1
	spacey = 1
	spaceychoose = 1
	starty = 0
}


global.cardwidth = width
global.cardsize = size
global.cardspacex = spacex
global.cardspacey = spacey
global.cardstarty = starty
global.cardspaceychoose = spaceychoose
alarm[0] = 1