defmodule SparklineSvgAttrsTest do
  use ExUnit.Case, async: true

  test "to_svg!/1 with custom attrs" do
    assert SparklineSvg.new([1, 2], a: "a", b: 2, "test-c": "c")
           |> SparklineSvg.to_svg!() ==
             ~S'<svg a="a" b="2" height="100%" test-c="c" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"></svg>'
  end

  test "to_svg!/1 with custom attrs (check precision)" do
    assert SparklineSvg.new([1, 2], a: 1.12345)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg a="1.123" height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"></svg>'

    assert SparklineSvg.new([1, 2], a: 1.19999, precision: 1)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg a="1.2" height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"></svg>'
  end

  test "to_svg!/1 with show dots function attribute" do
    assert SparklineSvg.new([1, 2])
           |> SparklineSvg.show_dots("data-value": fn {_x, y} -> "Value: #{y}" end)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><circle cx="2.0" cy="48.0" data-value="Value: 1" fill="black" r="1" /><circle cx="198.0" cy="2.0" data-value="Value: 2" fill="black" r="1" /></svg>'

    assert SparklineSvg.new([{~D[2021-01-01], 1}, {~D[2021-01-02], 2}])
           |> SparklineSvg.show_dots("data-label": fn {x, _y} -> "Label: #{x}" end)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><circle cx="2.0" cy="48.0" data-label="Label: 2021-01-01" fill="black" r="1" /><circle cx="198.0" cy="2.0" data-label="Label: 2021-01-02" fill="black" r="1" /></svg>'
  end

  test "to_svg!/1 with show ref line function attribute" do
    assert SparklineSvg.new([1, 2])
           |> SparklineSvg.show_ref_line(:max,
             "data-label": "Max ref line",
             "data-value": fn y -> "Value: #{y}" end
           )
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><line data-label="Max ref line" data-value="Value: 2" fill="none" stroke="rgba(0, 0, 0, 0.5)" stroke-width="0.25" x1="2" x2="198" y1="2.0" y2="2.0" /></svg>'

    assert SparklineSvg.new([1.2345, 3.654342])
           |> SparklineSvg.show_ref_line(:avg, "data-value": fn y -> "Value: #{y}" end)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><line data-value="Value: 2.444421" fill="none" stroke="rgba(0, 0, 0, 0.5)" stroke-width="0.25" x1="2" x2="198" y1="25.0" y2="25.0" /></svg>'
  end

  test "to_svg!/1 with function attributes receiving raw values" do
    # Numbers are given as is, so they can be used for computations
    assert SparklineSvg.new([1, 2.5])
           |> SparklineSvg.show_dots("data-double": fn {x, y} -> {x * 2, y * 2} |> inspect() end)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><circle cx="2.0" cy="48.0" data-double="{0, 2}" fill="black" r="1" /><circle cx="198.0" cy="2.0" data-double="{2, 5.0}" fill="black" r="1" /></svg>'

    # Float values returned by the function are rounded with the precision option
    assert SparklineSvg.new([1.2345, 3.654342])
           |> SparklineSvg.show_ref_line(:avg, "data-value": fn y -> y * 2 end)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><line data-value="4.889" fill="none" stroke="rgba(0, 0, 0, 0.5)" stroke-width="0.25" x1="2" x2="198" y1="25.0" y2="25.0" /></svg>'
  end

  test "to_svg!/1 with nil attributes" do
    # nil removes a default attribute
    assert SparklineSvg.new([1, 2], width: nil, height: nil)
           |> SparklineSvg.show_area(stroke: nil)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg viewBox="0 0 200 50" xmlns="http://www.w3.org/2000/svg"><path d="M2.0,48.0C31.4,41.1 168.6,8.9 198.0,2.0V50H2.0Z" fill="rgba(0, 0, 0, 0.1)" /></svg>'

    # nil returned by a function removes the attribute for this element only
    assert SparklineSvg.new([1, 2])
           |> SparklineSvg.show_dots("data-max": fn {_x, y} -> if y == 2, do: "true" end)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><circle cx="2.0" cy="48.0" fill="black" r="1" /><circle cx="198.0" cy="2.0" data-max="true" fill="black" r="1" /></svg>'

    # a nil class keeps the default attributes
    assert SparklineSvg.new([1, 2], class: nil)
           |> SparklineSvg.show_dots(class: nil)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><circle cx="2.0" cy="48.0" fill="black" r="1" /><circle cx="198.0" cy="2.0" fill="black" r="1" /></svg>'
  end

  test "to_svg!/1 with atom and String.Chars attributes" do
    assert SparklineSvg.new([{~D[2021-01-01], 1}, {~D[2021-01-02], 2}])
           |> SparklineSvg.show_line("stroke-linecap": :round, "data-visible": true)
           |> SparklineSvg.show_dots("data-date": fn {date, _y} -> date end)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><path d="M2.0,48.0C31.4,41.1 168.6,8.9 198.0,2.0" data-visible="true" fill="none" stroke="black" stroke-linecap="round" stroke-width="0.25" /><circle cx="2.0" cy="48.0" data-date="2021-01-01" fill="black" r="1" /><circle cx="198.0" cy="2.0" data-date="2021-01-02" fill="black" r="1" /></svg>'
  end

  test "to_svg!/1 escapes attribute values and placeholder content" do
    assert SparklineSvg.new([], "aria-label": ~s(Sales "Q1" <b>&</b> 'test'))
           |> SparklineSvg.set_placeholder("<script>alert('no data')</script>")
           |> SparklineSvg.to_svg!() ==
             ~S'<svg aria-label="Sales &quot;Q1&quot; &lt;b&gt;&amp;&lt;/b&gt; &#39;test&#39;" height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><text text-anchor="middle" x="50%" y="50%">&lt;script&gt;alert(&#39;no data&#39;)&lt;/script&gt;</text></svg>'

    labels = %{0 => ~s("Mon" & <Tue>), 1 => "Wed"}

    assert SparklineSvg.new([1, 2], w: 10, h: 10, padding: 1)
           |> SparklineSvg.show_dots("data-label": fn {x, _y} -> labels[x] end)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 10 10" width="100%" xmlns="http://www.w3.org/2000/svg"><circle cx="1.0" cy="9.0" data-label="&quot;Mon&quot; &amp; &lt;Tue&gt;" fill="black" r="1" /><circle cx="9.0" cy="1.0" data-label="Wed" fill="black" r="1" /></svg>'
  end

  test "to_svg!/1 ignores computed attributes given as options" do
    assert SparklineSvg.new([1, 2])
           |> SparklineSvg.show_dots(cx: 5, cy: fn _ -> 5 end)
           |> SparklineSvg.show_ref_line(:max, x1: 0, y2: 0)
           |> SparklineSvg.to_svg!() ==
             ~S'<svg height="100%" viewBox="0 0 200 50" width="100%" xmlns="http://www.w3.org/2000/svg"><circle cx="2.0" cy="48.0" fill="black" r="1" /><circle cx="198.0" cy="2.0" fill="black" r="1" /><line fill="none" stroke="rgba(0, 0, 0, 0.5)" stroke-width="0.25" x1="2" x2="198" y1="2.0" y2="2.0" /></svg>'
  end
end
