x_speed = 0;
y_speed += 0.5;

if keyboard_check(vk_right) {
    x_speed = walk_speed;
} else if keyboard_check(vk_left) {
    x_speed = -walk_speed;
}

move_and_collide(x_speed, y_speed, oSolid);

if (place_meeting(x, y + 1, oSolid)) {
    if (keyboard_check_pressed(vk_up)) {
        y_speed = -7;
    } else {
        y_speed = 0;
    }
}
if (place_meeting(x, y, oSpike)) { // if heidi collides with the spikes

    room_restart() // restart the level

}
if (y > room_height or y < 0 or x > room_width or x < 0) { // if the player is outside of the room

    room_restart(); 

}
if keyboard_check(vk_right) {

    x_speed = walk_speed; 

    image_xscale = -1; // flip heidi's sprite so she faces right

} else if keyboard_check(vk_left) {

    x_speed = -walk_speed; 

    image_xscale = 1; // reset her sprite so she faces left

}