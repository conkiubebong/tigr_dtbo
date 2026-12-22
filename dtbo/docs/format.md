# Format notes

## dtbo.img

Big endian. Header (32 bytes): magic `0xd7b7ab1e`, total_size, header_size, dt_entry_size, dt_entry_count, dt_entries_offset, page_size, version (0 or 1). Entry (32 bytes): dt_size, dt_offset, id, rev, custom[4]; in version 1 custom[0] is `flags`. The blobs follow the table. Bytes that are not fields (between header and table, gaps, a tail such as an AVB footer, extra bytes of a larger dt_entry_size) are stored and written back, so an unmodified image is identical. After editing, blobs are laid out in the old order with the old gaps and offsets are recomputed.

## FDT

Header (version 17: 40 bytes), memory reserve map, structure block, strings block. The parser keeps the strings block, each property's name offset, padding bytes in the structure block and gaps between the blocks. New property names are appended to the strings block (an existing equal string is reused). FDT_NOP tokens are dropped (`tree.nops` counts them). Versions 16 and 17 only.

## Kernel dtb bundles

Several DTBs one after the other with no padding (total sizes may be odd). `dtb_split` cuts by totalsize from offset 0; `dtb_scan` finds headers at any offset.

## .dts

Dump prints strings, `<0xNN ...>` cells (at least two hex digits) or `[bytes]`, chosen by the same kind of rule as dtc, so output is close to but not guaranteed identical with a given dtc version. The compiler is a subset, see `dtbo/dts.tg`.
