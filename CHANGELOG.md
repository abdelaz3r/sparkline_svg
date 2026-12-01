# Changelog

## v1.0.0 (unreleased)

  * Breaking changes
    * Elixir 1.17 or later is required (was 1.13)
    * Options are now the attributes of the SVG elements, and any valid attribute can be given
      ([#43](https://github.com/abdelaz3r/sparkline_svg/pull/43)). See the upgrade table below
    * The `:width` and `:height` options of `new/2` now set the attributes of the `<svg>` element
      (defaults to `"100%"`); the internal dimensions of the chart are set with `:w` and `:h`
    * The placeholder is set with `set_placeholder/3` instead of the `:placeholder` and
      `:placeholder_class` options of `new/2`
      ([#42](https://github.com/abdelaz3r/sparkline_svg/pull/42))
    * Options removed in this version raise an `ArgumentError` naming their replacement
    * Attribute values and placeholder content are escaped
    * Attributes are rendered in alphabetical order, so the output is not byte-for-byte identical
      to v0.5.0
  * Enhancements
    * Dots and reference line attributes can be functions, called with the `{x, y}` datapoint for
      dots and with the value of the line for reference lines
    * Default attributes are not rendered when a `:class` is set, while attributes given
      explicitly are always rendered
    * An attribute set to `nil` is not rendered, which allows removing a default attribute
    * Attribute values can be atoms or any value implementing `String.Chars`

### Upgrading from v0.5.0

| Function          | v0.5.0 option        | v1.0.0 option                          |
| ----------------- | -------------------- | -------------------------------------- |
| `new/2`           | `:width`, `:height`  | `:w`, `:h`                             |
| `new/2`           | `:placeholder`       | `set_placeholder/3`                    |
| `new/2`           | `:placeholder_class` | `:class` option of `set_placeholder/3` |
| `show_dots/2`     | `:radius`            | `:r`                                   |
| `show_dots/2`     | `:color`             | `:fill`                                |
| `show_line/2`     | `:width`             | `:"stroke-width"`                      |
| `show_line/2`     | `:color`             | `:stroke`                              |
| `show_line/2`     | `:dasharray`         | `:"stroke-dasharray"`                  |
| `show_area/2`     | `:color`             | `:fill`                                |
| `add_marker/3`    | `:stroke_width`      | `:"stroke-width"`                      |
| `add_marker/3`    | `:stroke_color`      | `:stroke`                              |
| `add_marker/3`    | `:stroke_dasharray`  | `:"stroke-dasharray"`                  |
| `add_marker/3`    | `:fill_color`        | `:fill`                                |
| `show_ref_line/3` | `:width`             | `:"stroke-width"`                      |
| `show_ref_line/3` | `:color`             | `:stroke`                              |
| `show_ref_line/3` | `:dasharray`         | `:"stroke-dasharray"`                  |

All the removed options raise an `ArgumentError`, except `:width` and `:height` of `new/2` which
are still valid but now set the size of the `<svg>` element instead of the internal dimensions of
the chart: replace them with `:w` and `:h`.

## v0.5.0 (2024-03-25)

  * Enhancements
    * Support `:sort` option to control data sorting
      ([#39](https://github.com/abdelaz3r/sparkline_svg/pull/39))
    * Add `set_x_window/2` function with `:min` and `:max` options 
      ([#33](https://github.com/abdelaz3r/sparkline_svg/pull/33))
    * Improve links in documentation
  * Bug fixes
    * Fix link in documentation
      ([#40](https://github.com/abdelaz3r/sparkline_svg/pull/40))
      ([Juan Barrios](https://github.com/03juan))

## v0.4.0 (2024-03-05)

  * Enhancements
    * Expose number `:precision` through general options
      ([#35](https://github.com/abdelaz3r/sparkline_svg/pull/35))
    * Support `percentile/1` reference line and custom reference lines
      ([#37](https://github.com/abdelaz3r/sparkline_svg/pull/37))
      ([victor felder](https://github.com/vhf))

## v0.3.1 (2024-03-05)

  * Bug fixes
    * Fix crashes when only one value is given

## v0.3.0 (2024-02-27)

  * Enhancements
    * Support `:padding` option specifying padding for specific side

## v0.2.0 (2024-02-21)

  * Enhancements
    * Support `:max` reference line
    * Support `:min` reference line
    * Support `:avg` reference line
    * Support `:median` reference line
    * Support `:dasharray` option for lines, markers, and reference lines

## v0.1.1 (2024-02-12)

  * Bug fixes
    * Fix typespec of `t:SparklineSvg.marker/0` and `t:SparklineSvg.markers/0`

## v0.1.0 (2024-02-11)

  * Enhancements
    * First public release
    * Support line, dots, and area
    * Support markers
