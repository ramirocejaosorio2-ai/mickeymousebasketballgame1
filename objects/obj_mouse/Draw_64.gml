var _mx      = device_mouse_x_to_gui(0);
var _my      = device_mouse_y_to_gui(0);
var _psi     = round((scale_current - 1.0) * 15);
var _bar_pct = clamp((scale_current - 1.0) / 10.0, 0, 1);

// --- PANEL BACKGROUND ---
var _last_btn     = ui_buttons[array_length(ui_buttons) - 1];
var _panel_right  = max(225, 25 + max(sprite_get_width(spr_pump), sprite_get_width(spr_reset), 180) + 15);
var _panel_bottom = _last_btn.y + _last_btn.h + 15;

draw_set_alpha(0.8);
draw_set_color(c_black);
draw_roundrect(15, 15, _panel_right, _panel_bottom, false);
draw_set_alpha(1.0);

// --- SIZE & PSI GAUGE ---
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(25, 25, $"SIZE: {string_format(scale_current, 1, 1)}x");

draw_set_color(c_dkgray);
draw_rectangle(25, 48, 205, 70, false);

draw_set_color(c_lime);
draw_rectangle(25, 48, 25 + (180 * _bar_pct), 70, false);

draw_set_color(c_white);
draw_rectangle(25, 48, 205, 70, true);
draw_text(25, 78, $"PSI: {_psi} (NO LIMIT)");

// --- RENDER BUTTONS ---
for (var i = 0; i < array_length(ui_buttons); i++) {
    var _b = ui_buttons[i];
    if (variable_struct_exists(_b, "spr")) {
        var _w     = sprite_get_width(_b.spr);
        var _h     = sprite_get_height(_b.spr);
        var _hover = point_in_rectangle(_mx, _my, _b.x, _b.y, _b.x + _w, _b.y + _h);
        var _held  = _hover && mouse_check_button(mb_left);
        var _tint  = _hover ? make_color_rgb(255, 255, 200) : c_white;
        draw_sprite_ext(_b.spr, 0, _b.x, _b.y + (_held ? 2 : 0), 1, 1, 0, _tint, 1.0);
    } else {
        var _hover = point_in_rectangle(_mx, _my, _b.x, _b.y, _b.x + _b.w, _b.y + _b.h);
        draw_set_color(_hover ? c_gray : c_dkgray);
        draw_roundrect(_b.x, _b.y, _b.x + _b.w, _b.y + _b.h, false);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
        draw_text(_b.x + (_b.w * 0.5), _b.y + (_b.h * 0.5), _b.label);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}

draw_set_color(c_white);
