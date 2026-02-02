# fakescanner

Convert a PDF into a "phone-scanned" looking PDF (B/W, uneven light, slight skew, compression artifacts).

## Requirements

- `ffmpeg`
- `gs` (Ghostscript)
- ImageMagick (`magick` on v7, `convert` on v6)

On macOS (Homebrew), you can install them with:

```bash
brew install ffmpeg ghostscript imagemagick
```

On Debian/Ubuntu:

```bash
sudo apt-get install ffmpeg ghostscript imagemagick
```

## Install (Dotfiles Friendly)

Install as `~/.local/bin/fakescanner`:

```bash
./install.sh
```

Or manually:

```bash
mkdir -p ~/.local/bin
cp ./fakescanner.sh ~/.local/bin/fakescanner
chmod +x ~/.local/bin/fakescanner
```

Make sure `~/.local/bin` is in `PATH`.

## Usage

```bash
fakescanner input.pdf [output.pdf]
```

- If `output.pdf` is omitted, output is named:
  - `input_scannerizzato.pdf`

Example:

```bash
fakescanner "/path/to/document.pdf" "document_scrauso.pdf"
```

Version:

```bash
fakescanner --version
```

## What It Does

Pipeline:

1. Normalizes the input PDF with Ghostscript
2. Renders pages to images
3. Applies phone-scan effects:
   - grayscale
   - contrast/brightness shift
   - blur + noise
   - non-uniform lighting + vignette
   - slight perspective skew
4. Rebuilds a compressed PDF from JPEG pages

## Notes

- Works offline.
- Keeps multipage PDFs.
- Output is rasterized (not vector-preserving).
- Tested on macOS; should work on Linux with the same dependencies.

## Troubleshooting

- `missing dependency: ...`
  - Install required binaries and retry.
- Output too large
  - Reduce `DPI` and/or `JPEG_QUALITY` in `fakescanner.sh`.
- Output too aggressive/light artifacts too strong
  - Tweak `NOISE`, `BLUR`, `LIGHT_*`, and `VIGNETTE_ANGLE` in `fakescanner.sh`.

## License

Apache-2.0. See `LICENSE`.
