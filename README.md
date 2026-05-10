# Garden Stake Labels

Parametric 3D-printable plant labels for the garden, modeled in OpenSCAD.

An L-profile pin keeps the stake rigid in soil while raised text on the
vertical wall stays readable. Long names can wrap onto two lines with an
optional divider rule.

## Files

- `garden_stake.scad` - Parametric model (open in OpenSCAD)
- `export_all.sh` - Batch export of every label to STL
- `stl/` - Pre-rendered STL files ready to print

## Usage

Open `garden_stake.scad` in OpenSCAD. Use the **Customizer** to set:

- `label` - Top line text (or the only line, if `label2` is empty)
- `label2` - Optional second line for long names
- `total_length` - Stake length (default 255 mm)
- `text_size` - Letter size for single-line labels (default 20 mm)
- `multiline_text_size` - Letter size when using two lines (default 15 mm)
- `divider_thickness` - Rule line between rows (0 = off)
- `divider_extra_length` - How far the rule extends past the text

Press **F6** for a full render, then **File → Export → Export as STL**.

To batch-export all labels at once:

```bash
bash export_all.sh
```

Requires `openscad.com` (Windows) or `openscad` (Linux/macOS) on PATH or at
the path set inside `export_all.sh`.

## Print orientation

Lay flat on the build plate as exported. The L-profile prints without
supports. Recommended:

- Nozzle: 0.4 mm
- Layer height: 0.2 mm
- Walls / top / bottom: default
- Infill: 15–20 %

## License

[Creative Commons Attribution-NonCommercial 4.0](LICENSE) - free to use,
adapt and share for non-commercial purposes with attribution.
