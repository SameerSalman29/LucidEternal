// --- Movement Variables ---
x_speed = 0;
y_speed += 0.5; // gravity

// Horizontal movement
if (keyboard_check(vk_right)) {
    x_speed = walk_speed;
    image_xscale = -1; // face right
} 
else if (keyboard_check(vk_left)) {
    x_speed = -walk_speed;
    image_xscale = 1; // face left
}

// Horizontal movement with room-edge checks
if (x + x_speed > room_width) {
    x_speed = 0; // block right edge
}
else if (x + x_speed < 0) {
    x_speed = 0; // block left edge
}

// Move horizontally
move_and_collide(x_speed, 0, oSolid);

// Move vertically
move_and_collide(0, y_speed, oSolid);

// Jumping
if (place_meeting(x, y + 1, oSolid)) {
    if (keyboard_check_pressed(vk_up)) {
        y_speed = -7; // jump
    } else {
        y_speed = 0; // grounded
    }
}

// Collision with spikes
if (place_meeting(x, y, oSpike)) {
    room_restart();
}

// Vertical room boundaries reset
if (y > room_height || y < 0) {
    room_restart();
}