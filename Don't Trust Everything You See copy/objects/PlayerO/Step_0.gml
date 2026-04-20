yspeed+=0.1//gravityyy
xspeed=0
if keyboard_check(vk_right)//moving to the right
{
	xspeed=+1
}
if keyboard_check(vk_left)//and then to the left
{
	xspeed=-1
}
if place_meeting(x, y+1, GroundO)//criteria so i can't jump in the air
{
        yspeed=0
        if keyboard_check(vk_up)//jumping!
        {
                yspeed=-2        
        }
}
move_and_collide(xspeed, yspeed, GroundO)//so I dont fall through the ground
if (x<0||x>320||y<0||y>180) 
{
    room_restart();
}
var move = keyboard_check(vk_right) - keyboard_check(vk_left);//scales the direction of the object
if (move != 0) {
    image_xscale = move;
}