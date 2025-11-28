#include <stdlib.h>
#include <errno.h>
#include <zephyr/display/mb_display.h>
#include <zephyr/drivers/gpio.h>

void *aligned_alloc(size_t alignment, size_t size);

// Embedded Swift currently requires posix_memalign, but the C libraries in the
// Zephyr SDK do not provide it. Let's implement it and forward the calls to
// aligned_alloc(3).
int
posix_memalign(void **memptr, size_t alignment, size_t size)
{
  void *p = aligned_alloc(alignment, size);
  if (p) {
    *memptr = p;
    return 0;
  }
  return errno;
}

void mb_display_print_wrapper(struct mb_display *disp, uint32_t mode, int32_t duration, const char *fmt) {
    mb_display_print(disp, mode, duration, "%s", fmt);
}

static const struct gpio_dt_spec button_a = GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios);
static const struct gpio_dt_spec button_b = GPIO_DT_SPEC_GET(DT_ALIAS(sw1), gpios);

int init_buttons(void) {
    int ret;
    if (!gpio_is_ready_dt(&button_a)) return -1;
    if (!gpio_is_ready_dt(&button_b)) return -1;

    ret = gpio_pin_configure_dt(&button_a, GPIO_INPUT);
    if (ret < 0) return ret;

    ret = gpio_pin_configure_dt(&button_b, GPIO_INPUT);
    if (ret < 0) return ret;

    return 0;
}

int is_button_a_pressed(void) {
    return gpio_pin_get_dt(&button_a);
}

int is_button_b_pressed(void) {
    return gpio_pin_get_dt(&button_b);
}
