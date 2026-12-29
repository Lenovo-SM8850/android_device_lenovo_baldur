#
# SPDX-License-Identifier: Apache-2.0
#

import hashlib
from pathlib import Path

from extract_utils.fixups_blob import (
    BlobFixupCtx,
    File,
)


def blob_fixup(
    ctx: BlobFixupCtx,
    file: File,
    file_path: str,
    *args,
    **kwargs,
):
    path = Path(file_path)
    data = bytearray(path.read_bytes())
    if hashlib.sha256(data[0x2c4000:0x13e4484]).hexdigest() != (
        '2fdb007599d592dc74d1f3032ce00f6620dacc2d061cc8c83fd0f8045d164af4'
    ):
        raise ValueError(f'{file.dst}: unexpected or already patched CamX .text')

    # TorchNode ignores frame currents. Share duplicate tails to scale torchCurrent
    # by level/4 and mark changed channels valid, keeping full current by default.
    patches = (
        (0x117d67c, '6600c0f2', '8600c0f2'),
        (0x11faf8c,
         'fb8340f9 1b1900b4 6a7f40b9 6a000035 7a8340b9 7a860034 63d240b9 7f000a6b '
         'a1000054 60d640b9 6a8340b9 1f000a6b',
         '682a40b9 1f050071 69de40b9 20060054 fb8340f9 9b1800b4 6aaf4f29 43010b2a '
         '03860034 63025a29 7f000a6b 00004b7a'),
        (0x11fb058,
         '610240f9 3a100090 5a233691 fb4740f9 3f001aeb 00130054',
         '97000014 e87f40f9 680100b4 080140b9 0a050051 02040014'),
        (0x11fb084,
         'ca1000b0 4aed45f9 44814039 64120836 96000014',
         '92000014 29fd42d3 6a2e5a29 5f01096b 57030014'),
        (0x11fbdec,
         '610240f9 3a100090 5a233691 fb4740f9 3f001aeb 60a6ff54 9bfcff17',
         '32fdff17 6001497a 00a6ff54 69261a29 2a008052 6a0e01b9 2cfdff17'),
        (0x11fc070,
         'cb100090 6bed45f9 75a14039 f57a0f37 f0fbff17',
         'd6fbff17 5f0d0071 a880ff54 297da89b 02fcff17'),
    )
    for offset, old, new in patches:
        before, after = bytes.fromhex(old), bytes.fromhex(new)
        if len(before) != len(after) or data[offset:offset + len(before)] != before:
            raise ValueError(f'{file.dst}: unexpected CamX code at {offset:#x}')
        data[offset:offset + len(before)] = after
    path.write_bytes(data)
