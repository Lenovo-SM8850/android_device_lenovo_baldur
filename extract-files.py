#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
    lib_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/lenovo/sm8850-common',
    'hardware/lenovo',
    'hardware/qcom-caf/sm8850',
    'hardware/qcom-caf/wlan',
    'vendor/lenovo/sm8850-common',
    'vendor/qcom/opensource/commonsys-intf/display',
    'vendor/qcom/opensource/dataservices',
]

lib_fixups: lib_fixups_user_type = {
    **lib_fixups,
}

blob_fixups: blob_fixups_user_type = {
    'vendor/bin/hw/android.hardware.bluetooth@aidl-service-qti': blob_fixup()
        .remove_needed('vendor.qti.hardware.fm@1.0.so')
        .remove_needed('libqmi.so'),
    'vendor/lib64/hw/camera.qcom.core.so': blob_fixup()
        .patch_file('blob-patches/camera.qcom.core.py')
        .replace_needed('libtinyxml2.so', 'libtinyxml2-v36.so'),
    # Rows without the panel's 165 Hz fail or fall back to the default row.
    'vendor/etc/perf/perfboostsconfig.xml': blob_fixup()
        .regex_replace(r'(Fps="[^"]*\b144)\b', r'\1, 165'),
}  # fmt: skip

module = ExtractUtilsModule(
    'baldur',
    'lenovo',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
    add_firmware_proprietary_file=True,
)


shared_module = ExtractUtils.get_module('sm8850-common', module.vendor)
module.blob_fixups = {**shared_module.blob_fixups, **module.blob_fixups}
module.lib_fixups = {**shared_module.lib_fixups, **module.lib_fixups}


if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(module, 'sm8850-common', module.vendor)
    utils.run()
