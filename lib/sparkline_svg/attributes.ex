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

  @doc """
  Raise an `ArgumentError` if the options contain an option removed in v1.0.0.

  `removed` is a keyword list of the removed options and their replacement, either the new
  option name (an atom) or a description of what to use instead (a string). `function` is the
  name of the public function the options were given to.
  """
  @spec check_removed!(keyword(), keyword(atom() | String.t()), String.t()) :: :ok
  def check_removed!(options, removed, function) do
    Enum.each(options, fn {name, _value} ->
      case Keyword.fetch(removed, name) do
        {:ok, replacement} ->
          raise ArgumentError,
                "the #{inspect(name)} option of #{function} has been removed in v1.0.0, " <>
                  "use #{format_replacement(replacement)} instead"

        :error ->
          :ok
      end
    end)
  end

  @spec format_replacement(atom() | String.t()) :: String.t()
  defp format_replacement(replacement) when is_atom(replacement), do: inspect(replacement)
  defp format_replacement(replacement), do: replacement
end
