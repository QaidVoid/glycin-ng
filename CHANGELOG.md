## 0.6.1 — 2026-12-23

### Bug Fixes

- **fuzz:** Make the fuzz crate its own workspace
- **svg:** Enable resvg raster-images for embedded images (#41)

## 0.6.0 — 2026-12-03

### Bug Fixes

- **shim:** Link GLib, GObject and GIO directly (#40)

### Features

- Decode AVIF with an in-house HEIF parser and rav1d (#39)

## 0.5.4 — 2026-11-18

### Bug Fixes

- Restore docs.rs build and clean up clippy warnings (#38)
- **libglycin-shim:** Honour accepted memory formats for raster frames (#35)

### Features

- **libglycin-shim:** Convert float and premultiplied 16-bit frames (#37)

## 0.5.3 — 2026-10-07

### Features

- **engine:** Wire density and icc, fix gboolean return (#31)
- **libglycin-shim:** Implement the glycin 2.2 API (#30)

## 0.5.2 — 2026-09-21

### Bug Fixes

- Avoid variadic g_object_new in the shims on ppc64 (#28)

## 0.5.0 — 2026-09-14

### Features

- **sandbox:** Support seccomp on ppc64, ppc64le and loongarch64 (#25)

## 0.4.2 — 2026-08-19

### Bug Fixes

- **svg:** Actually wire in the empty-group strip (#23)

## 0.4.1 — 2026-08-14

### Bug Fixes

- Silence clippy lints on chunk iteration and casts (#22)
- **pkg:** Drop the pixbuf API and correct runtime deps (#21)

## 0.4.0 — 2026-08-07

### Bug Fixes

- **svg:** Drop empty groups that break opacity layers (#19)

### Features

- Librsvg-2.so.2 compat shim (#18)

## 0.3.2 — 2026-08-03

### Bug Fixes

- **encoder:** Do not pass alpha channel to jpg (#16)

### Performance

- **encoder:** Flatten jpeg alpha without a second buffer

## 0.3.1 — 2026-07-08

### Bug Fixes

- **deps:** Resolve cargo-deny advisories and duplicates
- Accept image/vnd.ms-dds mime for DDS (#15)

## 0.3.0 — 2026-06-19

### Bug Fixes

- Return straight alpha from svg decoder (#9)
- **shim:** Match upstream for frame delay and non-native files (#13)

### Features

- Extract image metadata and CICP from the PNG decoder (#12)
- **shim:** Implement all missing libglycin-2 symbols (#11)

## 0.2.3 — 2026-06-07

### Features

- Svg font rendering (#8)

## 0.2.2 — 2026-05-23

### Bug Fixes

- **c-api:** Include svg in format-name lookup table

### Documentation

- Update README

## 0.2.0 — 2026-05-22

### Documentation

- Add badges

### Features

- **c-api:** Extend header, add pkg-config, add header-drift test (#5)
- **c-api:** Expose loader extras and image orientation (#4)
- **c-api:** Expose the image encoder (#2)
- Implement image encoding and ship `PKGBUILD`

### Refactor

- **shim:** Link against libglycin_ng.so via the C ABI (#6)

## 0.1.0 — 2026-05-21

### Bug Fixes

- **svg:** Expand xi:include data uris before parsing
- **libglycin-shim:** Honor accepted memory formats from caller
- **sandbox:** Gate fadvise64 behind x86_64 cfg
- **sandbox:** Silence worker thread panics on stderr
- **sandbox:** Allow clone3 and align seccomp allowlist with upstream
- Correct webp fuzz target enum spelling

### Documentation

- Drop stale per-decode microsecond table
- Rewrite crate readmes with stronger framing and tables
- Mark svg as supported in README and crate-level docs

### Features

- **svg:** Render at caller-requested scale instead of intrinsic
- **sandbox:** Negotiate landlock up to v6 (fs + net + scope)
- Move svg decoder into glycin-ng main crate (always-on)
- **libglycin-shim:** Add opt-in svg feature backed by resvg (mpl-2.0)
- Scaffold libglycin-shim with gly_ forwarding to glycin_ng
- **pixbuf-loader:** Add masked signatures for ico, cur, and jxl container
- **pixbuf-loader:** Convert f16 channels to u8 instead of zeroing
- **pixbuf-loader:** Wire load_animation through GdkPixbufSimpleAnim
- **pixbuf-loader:** Implement incremental begin/increment/stop load
- Scaffold gdk-pixbuf loader module backed by glycin-ng
- Add benchmarks, expanded orientation and concurrent tests, readme
- Add c abi with opaque handles, header, and example program
- Parse exif orientation and bake into pixels
- Wire jpeg, gif, webp, tiff, bmp, ico, tga, qoi, exr, pnm, dds, jxl decoders
- Decode png and apng with limits and sandbox
- Add landlock, seccomp, and rlimit sandbox layers with worker thread
- Add format sniffer and builder-style image loader
- Add core image, frame, texture, limits, and sandbox posture types

### Performance

- Tune release profile for size (opt-level=z, lto, strip, panic=abort)

### Refactor

- **libglycin-shim:** Ignore gly_loader_set_sandbox_selector


