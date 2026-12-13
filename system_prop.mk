# karen-specific properties (most platform properties come from
# mt6893-common configs/props/*.prop and are not repeated here)

# Bluetooth (LHDC support, from stock build.prop)
PRODUCT_SYSTEM_PROPERTIES += \
    persist.bluetooth.a2dp.lhdc=true

# Perf (from stock vendor build.prop)
PRODUCT_VENDOR_PROPERTIES += \
    ro.mtk_perf_simple_start_win=1 \
    ro.mtk_perf_fast_start_win=1 \
    ro.mtk_perf_response_time=1

# ZRAM idle writeback
PRODUCT_SYSTEM_PROPERTIES += \
    ro.zram.mark_idle_delay_mins=60 \
    ro.zram.first_wb_delay_mins=1440 \
    ro.zram.periodic_wb_delay_hours=24
