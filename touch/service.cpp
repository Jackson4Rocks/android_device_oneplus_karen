/*
 * Copyright (C) 2019 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#define LOG_TAG "vendor.lineage.touch-service.karen"

#include <android-base/logging.h>
#include <android/binder_manager.h>
#include <android/binder_process.h>

#include "TouchscreenGesture.h"

using vendor::lineage::touch::implementation::TouchscreenGesture;

int main() {
    auto service = ndk::SharedRefBase::make<TouchscreenGesture>();
    ABinderProcess_setThreadPoolMaxThreadCount(0);

    binder_status_t status = AServiceManager_addService(
            service->asBinder().get(), "vendor.lineage.touch.ITouchscreenGesture/default");
    CHECK(status == STATUS_OK) << "Failed to register touch gesture service";

    LOG(INFO) << "Touchscreen gesture HAL service ready.";

    ABinderProcess_joinThreadPool();
    LOG(ERROR) << "Touchscreen gesture HAL service failed to join thread pool.";
    return 1;
}
