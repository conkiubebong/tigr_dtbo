# Module map

## Capabilities

| Capability | Public API | Verified target |
| --- | --- | --- |
| dtbo.img (DT table v0/v1) | `dtbo_unpack`, `dtbo_pack`, `dtbo_add`, `dtbo_remove`, `dtbo_flags`, `DtboImage`, `DtboEntry` | windows-x64 |
| FDT / DTB read, edit, write | `dtbo.fdt`: `fdt_parse`, `fdt_pack`, `fdt_new`, `fdt_find`, `fdt_has`, `fdt_walk`, `fdt_get`/`fdt_set`/`fdt_del`, `fdt_u32`/`fdt_cells`/`fdt_str`/`fdt_strs` and `fdt_set_*`, `fdt_add_child`, `fdt_del_child` | windows-x64 |
| Kernel dtb bundles | `dtbo.fdt`: `dtb_split`, `dtb_split_tail`, `dtb_scan` | windows-x64 |
| .dts text | `dtbo.dts`: `dts_dump`, `dts_parse`, `dts_value` | windows-x64 |
| Files and folders | `dtbo.files`: `dtbo_file_extract`, `dtbo_file_pack`, `dtb_file_split`, `dtb_file_join`, `dtb_file_to_dts`, `dts_file_to_dtb` | windows-x64 |

Public import: `dtbo`; install with `daomai install tigr_dtbo`.
Direct dependencies: none for `dtbo`, `dtbo.fdt`, `dtbo.dts`; `dtbo.files` needs `tigr_fs` and `tigr_win32`.

## Scope

Rebuilds unmodified dtbo.img, dtb bundles and DTBs byte for byte (header fields, gaps, trailing bytes, strings block order, padding bytes of the structure block). FDT versions 16 and 17. Not done: FDT versions before 16, FDT_NOP tokens are dropped, overlay application (`fdt_overlay`), `&label` references, expressions and `/include/` in the .dts compiler, compression (dtbo.img.lz4 must be decompressed first), AVB footers (kept as raw tail bytes).

## Source ownership

Written from the format descriptions. No upstream source is copied.

## Upstream references

- AOSP DT table format and the Devicetree Specification: see `LICENSE-UPSTREAM`.
