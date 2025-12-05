defmodule Watcher.Display do
  use GenServer

  def start_link(_opts) do
    GenServer.start_link(__MODULE__, %{}, name: __MODULE__)
  end

  def init(state) do
    schedule_refresh()
    {:ok, state}
  end

  def handle_info(:refresh, state) do
    IEx.Helpers.clear()

    workers = get_all_workers()

    IO.puts "=== WATCHER MONITOR ==="
    IO.puts "Active workers: #{length(workers)}"
    IO.puts "----------------------------------------"

    Enum.each(workers, fn pid ->
      stats = Watcher.Worker.get_stats(pid)
      status = if stats.fail_count > 0, do: "❌ ERR: #{stats.fail_count}", else: "✅ OK"
      IO.puts "#{status} | #{stats.url}"
    end)

    schedule_refresh()
    {:noreply, state}
  end

  defp get_all_workers do
    DynamicSupervisor.which_children(Watcher.DynamicSupervisor)
    |> Enum.map(fn {_, pid, _, _} -> pid end)
  end

  defp schedule_refresh do
    Process.send_after(self(), :refresh, 3000)
  end
end
