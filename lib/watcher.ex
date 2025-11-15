defmodule Watcher do
  @moduledoc """
  Documentation for `Watcher`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Watcher.hello()
      :world

  """
  def hello do
    :world
  end

  def watch(url) do
    DynamicSupervisor.start_child(Watcher.DynamicSupervisor, {Watcher.Worker, url})
  end
end
