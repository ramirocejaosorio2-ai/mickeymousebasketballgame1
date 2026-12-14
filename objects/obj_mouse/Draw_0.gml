// Connecting hose
draw_set_color(c_black);
var _hose_x1 = pump_x + (sprite_get_width(spr_bbp) * 0.3);
var _hose_x2 = x - (sprite_get_width(spr_mouse) * scale_current * 0.4);
draw_line_width(_hose_x1, pump_y - 16, _hose_x2, y, 4);

// Draw basketball pump & mouse
draw_sprite_ext(spr_bbp, 0, pump_x, pump_y, 1.0, pump_squash, 0, c_white, 1.0);
draw_self();
