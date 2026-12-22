# Quick start

Patch a property in every overlay of a dtbo.img (memory API):

```python
from dtbo import dtbo_unpack, dtbo_pack
from dtbo.fdt import fdt_parse, fdt_pack, fdt_find, fdt_set_str

img = dtbo_unpack(data)
for e in img.entries:
    tree = fdt_parse(e.data)
    fdt_set_str(fdt_find(tree, "/"), "model", "patched")
    e.data = fdt_pack(tree)
out = dtbo_pack(img)      # offsets and total_size are recomputed
```

Folder workflow (needs tigr_fs and tigr_win32):

```python
from dtbo.files import dtbo_file_extract, dtbo_file_pack, dtb_file_to_dts

dtbo_file_extract("dtbo.img", "dtbo_dir")      # dtb_00.dtb ... and dtbo.txt
dtb_file_to_dts("dtbo_dir\\dtb_00.dtb", "dtbo_dir\\dtb_00.dts")
dtbo_file_pack("dtbo_dir", "dtbo_new.img")
```

Dump and compile text:

```python
from dtbo.dts import dts_dump, dts_parse
text = dts_dump(fdt_parse(blob))
blob2 = fdt_pack(dts_parse(text))
```
