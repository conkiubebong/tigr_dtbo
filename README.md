# tigr_dtbo

Android `dtbo.img` (DT table v0/v1), flattened device tree (DTB) and `.dts` reader, editor and writer in pure Tigr. An unmodified dtbo.img or DTB is rebuilt byte for byte.

See [the documentation](dtbo/docs/README.md).

## Install

```sh
daomai install tigr_dtbo
daomai install tigr_fs          # only for dtbo.files
daomai install tigr_win32       # needed by tigr_fs on Windows
```

DaoMai 0.2.4 does not install dependencies, hence the extra lines. The in-memory API needs none of them.

## Import

```python
import dtbo
from dtbo.fdt import fdt_parse, fdt_pack
from dtbo.dts import dts_dump, dts_parse
from dtbo.files import dtbo_file_extract, dtbo_file_pack
```

## Quick start

```python
from dtbo import dtbo_unpack, dtbo_pack
from dtbo.fdt import fdt_parse, fdt_pack, fdt_find, fdt_set_str

img = dtbo_unpack(data)
tree = fdt_parse(img.entries[0].data)
fdt_set_str(fdt_find(tree, "/"), "model", "patched")
img.entries[0].data = fdt_pack(tree)
out = dtbo_pack(img)
```

## Capabilities

- dtbo.img unpack/pack (v0 and v1), add/remove blobs; folder form `dtb_NN.dtb` + `dtbo.txt`.
- FDT v16/v17: parse, walk, read/patch properties and nodes, write; kernel dtb bundle split/scan.
- `.dts` dump (dtc style) and a compiler for a simple subset (nodes, strings, cells, bytes, `/bits/`, labels ignored).

Runtime: DaoMai/Tigr on Windows x64. Not supported: compressed images (decompress lz4 first), FDT < 16, `&label` references and expressions in the .dts compiler, overlay application.

## Origin

The formats follow the AOSP DT table description and the Devicetree Specification. No code is included. See `dtbo/LICENSE-UPSTREAM`.
