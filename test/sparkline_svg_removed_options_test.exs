defmodule SparklineSvgRemovedOptionsTest do
  use ExUnit.Case, async: true

  test "new/2 raises on options removed in v1.0.0" do
    assert_raise ArgumentError,
                 "the :placeholder option of SparklineSvg.new/2 has been removed in v1.0.0, use SparklineSvg.set_placeholder/3 instead",
                 fn -> SparklineSvg.new([1, 2], placeholder: "No data") end

    assert_raise ArgumentError,
                 "the :placeholder_class option of SparklineSvg.new/2 has been removed in v1.0.0, use the :class option of SparklineSvg.set_placeholder/3 instead",
                 fn -> SparklineSvg.new([1, 2], placeholder_class: "placeholder") end
  end

  test "show_dots/2 raises on options removed in v1.0.0" do
    sparkline = SparklineSvg.new([1, 2])

    assert_raise ArgumentError,
                 "the :radius option of SparklineSvg.show_dots/2 has been removed in v1.0.0, use :r instead",
                 fn -> SparklineSvg.show_dots(sparkline, radius: 2) end

    assert_raise ArgumentError, ~r/the :color option .* use :fill instead/, fn ->
      SparklineSvg.show_dots(sparkline, color: "red")
    end
  end

  test "show_line/2 raises on options removed in v1.0.0" do
    sparkline = SparklineSvg.new([1, 2])

    assert_raise ArgumentError,
                 ~s(the :width option of SparklineSvg.show_line/2 has been removed in v1.0.0, use :"stroke-width" instead),
                 fn -> SparklineSvg.show_line(sparkline, width: 0.5) end

    assert_raise ArgumentError, ~r/the :color option .* use :stroke instead/, fn ->
      SparklineSvg.show_line(sparkline, color: "red")
    end

    assert_raise ArgumentError,
                 ~r/the :dasharray option .* use :"stroke-dasharray" instead/,
                 fn ->
                   SparklineSvg.show_line(sparkline, dasharray: "1 1")
                 end
  end

  test "show_area/2 raises on options removed in v1.0.0" do
    sparkline = SparklineSvg.new([1, 2])

    assert_raise ArgumentError,
                 "the :color option of SparklineSvg.show_area/2 has been removed in v1.0.0, use :fill instead",
                 fn -> SparklineSvg.show_area(sparkline, color: "red") end
  end

  test "add_marker/3 raises on options removed in v1.0.0" do
    sparkline = SparklineSvg.new([1, 2])

    assert_raise ArgumentError,
                 ~s(the :stroke_width option of SparklineSvg.add_marker/3 has been removed in v1.0.0, use :"stroke-width" instead),
                 fn -> SparklineSvg.add_marker(sparkline, 1, stroke_width: 1) end

    assert_raise ArgumentError, ~r/the :stroke_color option .* use :stroke instead/, fn ->
      SparklineSvg.add_marker(sparkline, [1, 2], stroke_color: "red")
    end

    assert_raise ArgumentError, ~r/the :stroke_dasharray option .* use :"stroke-dasharray"/, fn ->
      SparklineSvg.add_marker(sparkline, 1, stroke_dasharray: "1 1")
    end

    assert_raise ArgumentError, ~r/the :fill_color option .* use :fill instead/, fn ->
      SparklineSvg.add_marker(sparkline, {1, 2}, fill_color: "red")
    end
  end

  test "show_ref_line/3 raises on options removed in v1.0.0" do
    sparkline = SparklineSvg.new([1, 2])

    assert_raise ArgumentError,
                 ~s(the :width option of SparklineSvg.show_ref_line/3 has been removed in v1.0.0, use :"stroke-width" instead),
                 fn -> SparklineSvg.show_ref_line(sparkline, :max, width: 0.5) end

    assert_raise ArgumentError, ~r/the :color option .* use :stroke instead/, fn ->
      SparklineSvg.show_ref_line(sparkline, :max, color: "red")
    end

    assert_raise ArgumentError,
                 ~r/the :dasharray option .* use :"stroke-dasharray" instead/,
                 fn ->
                   SparklineSvg.show_ref_line(sparkline, :max, dasharray: "1 1")
                 end
  end

  test "options sharing a name with a removed option elsewhere are still valid" do
    # :width is now the svg attribute on new/2 and the marker options don't include :color
    assert SparklineSvg.new([1, 2], width: 100) |> SparklineSvg.to_svg!() =~ ~s(width="100")

    assert SparklineSvg.new([1, 2])
           |> SparklineSvg.add_marker(1, color: "red")
           |> SparklineSvg.to_svg!() =~ ~s(color="red")
  end
end
