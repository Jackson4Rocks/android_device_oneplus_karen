/*
 * Copyright (C) 2019 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#pragma once

#include <aidl/vendor/lineage/touch/BnTouchscreenGesture.h>
#include <map>
#include <string>

namespace vendor::lineage::touch::implementation {

using aidl::vendor::lineage::touch::Gesture;

class TouchscreenGesture : public BnTouchscreenGesture {
  public:
    ndk::ScopedAStatus getSupportedGestures(std::vector<Gesture>* _aidl_return) override;
    ndk::ScopedAStatus setGestureEnabled(const Gesture& gesture, bool enabled) override;

  private:
    struct GestureInfo {
        int32_t keycode;
        const char* name;
        const char* path;
    };
    static const std::map<int32_t, GestureInfo> kGestureInfoMap;
};

}  // namespace vendor::lineage::touch::implementation
