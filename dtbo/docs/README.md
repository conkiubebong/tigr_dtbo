# dtbo

Read, edit and write Android `dtbo.img`, flattened device trees (DTB) and `.dts` text. Data are `list[int]` byte values.

## Contents

- [Quick start](quick-start.md)
- [Format notes](format.md)

## API

`import dtbo` (DT table image)

| Function | What it does |
| --- | --- |
| `dtbo_unpack(data) -> DtboImage` | parse; raises `ValueError` for bad magic, version, truncated table or blobs |
| `dtbo_pack(img) -> list[int]` | rebuild; offsets, sizes and total_size recomputed, gaps/tail kept |
| `dtbo_add(img, data, dt_id, rev, flags)` / `dtbo_remove(img, i)` | add or drop a blob |
| `img.entries[i].data / .id / .rev / .custom` | blob bytes and entry fields (`custom[0]` is flags in v1) |

`from dtbo.fdt import ...` (device tree blobs)

| Function | What it does |
| --- | --- |
| `fdt_parse(data, offset=0) -> FdtTree` / `fdt_pack(tree)` | read and write a blob (the mkdtb step) |
| `fdt_find(tree, path)`, `fdt_has`, `fdt_walk` | nodes by path (`/soc/uart@1000`, base name allowed) |
| `fdt_get/fdt_set/fdt_del(node, name)` | raw property bytes |
| `fdt_u32`, `fdt_cells`, `fdt_str`, `fdt_strs` and `fdt_set_u32/cells/str/strs` | typed access |
| `fdt_add_child`, `fdt_del_child` | edit the tree |
| `dtb_split(data)`, `dtb_split_tail(data)`, `dtb_scan(data)` | kernel dtb bundles: cut by totalsize / find headers |

`from dtbo.dts import ...`

| Function | What it does |
| --- | --- |
| `dts_dump(tree) -> str` | text like `dtc -I dtb -O dts` |
| `dts_parse(text) -> FdtTree` | compile a simple .dts (limits in the module docstring) |

`from dtbo.files import ...` (needs `tigr_fs`, `tigr_win32`)

| Function | What it does |
| --- | --- |
| `dtbo_file_extract(img, dir)` / `dtbo_file_pack(dir, img)` | folder with `dtb_NN.dtb` and `dtbo.txt` |
| `dtb_file_split(file, dir)` / `dtb_file_join(dir, file)` | kernel dtb bundle <-> `dtb_NN.dtb` (+ `tail.bin`) |
| `dtb_file_to_dts(dtb, dts)` / `dts_file_to_dtb(dts, dtb)` | file conversions |
