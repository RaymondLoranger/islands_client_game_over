defmodule Islands.Client.GameOver.Message.GuessCoord do
  @moduledoc """
  Returns a "game over" message after a guess request.
  """

  alias IO.ANSI.Plus, as: ANSI
  alias Islands.Client.State
  alias Islands.Tally

  @doc """
  Returns a "game over" message for `state` after a guess request.
  """
  @spec message(State.t()) :: ANSI.ansilist()
  def message(
        %State{
          player_id: player_id,
          player_name: player_name,
          tally: %Tally{request: {:guess_coord, player_id, _row, _col}}
        } = _state
      ) do
    [
      :fuchsia_background,
      :light_white,
      "Bravo, #{player_name}, you WON!"
    ]
  end

  def message(%State{
        player_name: player_name,
        tally: %Tally{request: {:guess_coord, _player_id, _row, _col}}
      }) do
    [
      :fuchsia_background,
      :light_white,
      "Sorry, #{player_name}, you lost."
    ]
  end
end
