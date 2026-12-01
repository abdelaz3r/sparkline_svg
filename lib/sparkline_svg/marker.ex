defmodule SparklineSvg.Marker do
  @moduledoc false

  alias SparklineSvg.Attributes
  alias SparklineSvg.Marker
  alias SparklineSvg.Type

  @type t :: %Marker{
          position: SparklineSvg.marker(),
          options: map()
        }
  @enforce_keys [:position, :options]
  defstruct [:position, :options]

  @default_single_opts [
    stroke: "red",
    "stroke-width": 0.25
  ]

  @default_range_opts [
    fill: "rgba(255, 0, 0, 0.1)",
    stroke: "red",
    "stroke-width": 0.25
  ]

  @removed_opts [
    stroke_width: :"stroke-width",
    stroke_color: :stroke,
    stroke_dasharray: :"stroke-dasharray",
    fill_color: :fill
  ]

  @spec new(SparklineSvg.marker()) :: t()
  @spec new(SparklineSvg.marker(), SparklineSvg.marker_options()) :: t()
  def new(position, options \\ []) do
    Attributes.check_removed!(options, @removed_opts, "SparklineSvg.add_marker/3")
    defaults = if is_tuple(position), do: @default_range_opts, else: @default_single_opts

    %Marker{position: position, options: Attributes.build(options, defaults)}
  end

  @spec clean(list(t()), SparklineSvg.x()) :: {:ok, list(t())} | {:error, atom()}
  def clean(markers, type) do
    markers =
      Enum.reduce_while(markers, [], fn
        %Marker{position: {x1, x2}} = marker, markers ->
          with {:ok, x1, _type} <- Type.cast_x(x1, type),
               {:ok, x2, _type} <- Type.cast_x(x2, type) do
            {:cont, [%Marker{marker | position: {x1, x2}} | markers]}
          else
            {:error, reason} -> {:halt, {:error, reason}}
          end

        %Marker{position: x} = marker, markers ->
          case Type.cast_x(x, type) do
            {:ok, x, _type} -> {:cont, [%Marker{marker | position: x} | markers]}
            {:error, reason} -> {:halt, {:error, reason}}
          end
      end)

    case markers do
      {:error, reason} -> {:error, reason}
      markers -> {:ok, markers}
    end
  end
end
