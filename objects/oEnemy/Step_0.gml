// --- Enemy basic movement ---
walk_speed = 1;   // pixels per step
x += walk_speed;   // move right by default

// Flip sprite depending on direction
if (walk_speed > 0) {
    image_xscale = 1;  // facing right
} else {
    image_xscale = -1; // facing left
}