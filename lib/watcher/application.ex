defmodule Watcher.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      # Starts a worker by calling: Watcher.Worker.start_link(arg)
      # {Watcher.Worker, arg}

      # Supervisor.child_spec({Watcher.Worker, "https://google.com"}, id: :google_worker),
      # Supervisor.child_spec({Watcher.Worker, "https://github.com"}, id: :github_worker),
      # Supervisor.child_spec({Watcher.Worker, "https://elixir-lang.org"}, id: :elixir_worker)

      {DynamicSupervisor, strategy: :one_for_one, name: Watcher.DynamicSupervisor}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Watcher.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
