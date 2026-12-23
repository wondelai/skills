# iOS App Icons

## Format

Provide one 1024 × 1024px icon; the system scales it for every context.

| Format | Result |
|--------|--------|
| Icon Composer file (preferred): one background layer + one or more foreground layers | Liquid Glass highlights and translucency per layer, control over each appearance |
| Flat 1024px PNG | The system splits foreground from background itself; less control |

- Import foreground layers as SVG where possible (PNG for raster artwork), with clear, hard edges
- Use a solid color or gradient for the background, full-bleed and opaque

## Appearances

Default, dark, clear (light and dark), and tinted (light and dark). The system generates any you leave out; check each one in Icon Composer.

## Icon Shape

The system applies the rounded-corner mask. Export square, unmasked artwork. For mockups, use the icon shape from Apple Design Resources instead of a computed radius.

## Icon Guidelines

- Simple, recognizable silhouette
- Works at all sizes (remove fine details for small sizes)
- Must stay recognizable without color (clear and tinted)
- Text only when essential to the brand
