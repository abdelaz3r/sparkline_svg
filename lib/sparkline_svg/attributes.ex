defmodule SparklineSvg.Attributes do
  @moduledoc false

  @doc """
  Build the attributes map of an SVG element from the user options and the element defaults.

  Default attributes are only applied when no `:class` is given, so they don't override the CSS
  targeting that class. Attributes given explicitly are always kept.
  """
  @spec build(keyword(), keyword()) :: map()
  def build(options, defaults) do
    if Keyword.get(options, :class) == nil do
      defaults |> Keyword.merge(options) |> Map.new()
    else
      Map.new(options)
    end
  end
end
