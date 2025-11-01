defmodule Watcher.Worker do
  use GenServer
  require Logger

  # Client API
  def start_link(url) do
    GenServer.start_link(__MODULE__, url)
  end

  # Server Callbacks
  @impl true
  def init(url) do
    # start checking after run
    send(self(), :check)
    {:ok, url}
  end

  @impl true
  def handle_info(:check, url) do
    case Req.get(url) do
      {:ok, %{status: 200}} ->
        Logger.info("✅ #{url} is UP")
      {:ok, %{status: status}} ->
        Logger.warning("⚠️ #{url} returned status #{status}")
      {:error, _reason} ->
        Logger.error("❌ #{url} is DOWN")
    end

    # schedule checking after 10 sec
    Process.send_after(self(), :check, 10_000)
    {:noreply, url}
  end
end
