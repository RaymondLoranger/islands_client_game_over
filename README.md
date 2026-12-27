# Islands Client Game Over

Reacts to a "game over" state in the _Game of Islands_.

## Prerequisites

When `:end_game` is enabled (the default), `Islands.Client.GameOver.exit/2`
stops the remote game via `Islands.Engine.end_game/1`, so `:islands_engine`
must run on node `:islands_engine@<hostname>`.

## Usage

```elixir
alias Islands.Client.GameOver

# Prints summary, displays the final message, ends the remote game, and exits.
GameOver.exit(state)

# Exits the client process without ending the game on the engine node.
GameOver.exit(state, end_game: false)
```

## Installation

Add `islands_client_game_over` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:islands_client_game_over, "~> 0.1.41"}
  ]
end
```
