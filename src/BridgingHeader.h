#pragma once

#include <autoconf.h>
#include <zephyr/kernel.h>
#include <zephyr/display/mb_display.h>

void mb_display_print_wrapper(struct mb_display *disp, uint32_t mode, int32_t duration, const char *fmt);

int init_buttons(void);
int is_button_a_pressed(void);
int is_button_b_pressed(void);
