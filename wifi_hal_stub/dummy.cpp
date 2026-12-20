#include <stdint.h>
#include "wifi_hal.h"

// MediaTek has no wifi vendor HAL in this tree; report "not supported" (same as the generic libwifi-hal).
wifi_error init_wifi_vendor_hal_func_table(wifi_hal_fn *fn) {
    return WIFI_ERROR_NOT_SUPPORTED;
}
