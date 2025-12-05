defmodule Watcher.Application do
  @moduledoc false
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      # 1. rubn dynamicSupV
      {DynamicSupervisor, strategy: :one_for_one, name: Watcher.DynamicSupervisor},

      # 2. monitor
      {Watcher.Display, []}
    ]

    opts = [strategy: :one_for_one, name: Watcher.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
