defmodule Watcher.Worker do
  use GenServer
  require Logger

  # --- Client API ---

  def start_link(url) do
    GenServer.start_link(__MODULE__, url)
  end

  def get_stats(pid) do
    GenServer.call(pid, :get_stats)
  end

  # --- Server Callbacks ---

  @impl true
  def init(url) do
    state = %{url: url, fail_count: 0}
    send(self(), :check)
    {:ok, state}
  end

  @impl true
  def handle_call(:get_stats, _from, state) do
    {:reply, state, state}
  end

  # сhecking site logic
  @impl true
  def handle_info(:check, state) do
    new_state = case Req.get(state.url, retry: false, receive_timeout: 2000) do
      {:ok, %{status: 200}} ->
        Logger.info("✅ #{state.url} is UP")
        state
      _error ->
        new_count = state.fail_count + 1
        Logger.error("❌ #{state.url} is DOWN (Fails: #{new_count})")
        %{state | fail_count: new_count}
    end

    # restart after 10sec
    Process.send_after(self(), :check, 10_000)
    {:noreply, new_state}
  end
end
