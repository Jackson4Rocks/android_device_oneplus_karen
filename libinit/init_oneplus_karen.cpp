/*
 * Copyright (C) 2021 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <libinit_dalvik_heap.h>
#include <libinit_variant.h>

#include "vendor_init.h"

// Stock build identifiers (Android 13, TP1A.220905.001) taken from the
// CPH2401 firmware dump. The India variant fingerprint is verbatim from
// stock (ro.build.fingerprint in my_manifest/build.prop); the global
// variant uses the same stock build with its own product name.
static const variant_info_t global_info = {
    .prjname_value = "20831",

    .model = "CPH2399",
    .name = "CPH2399EEA",
    .build_fingerprint = "OnePlus/CPH2399EEA/OP557AL1:13/TP1A.220905.001/S.ef7649_3761f:user/release-keys",
    .hw = "20831",
};

static const variant_info_t india_info = {
    .prjname_value = "20827",

    .model = "CPH2401",
    .name = "CPH2401",
    .build_fingerprint = "OnePlus/CPH2401/OP557AL1:13/TP1A.220905.001/S.ef7649_3761f:user/release-keys",
    .hw = "20827",
};

static const std::vector<variant_info_t> variants = {
    global_info,
    india_info,
};

void vendor_load_properties() {
    search_variant(variants);
    set_dalvik_heap();
}
