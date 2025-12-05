# Watcher: A Distributed Uptime Monitor

A lightweight, concurrent website monitoring tool built with **Elixir** and **OTP**. This project demonstrates the power of the Erlang VM (BEAM) in handling multiple concurrent tasks using isolated processes.

## 🚀 Overview

Unlike traditional background job processors in Ruby (like Sidekiq/Resque), **Watcher** leverages Elixir's lightweight processes to monitor multiple URLs simultaneously. Each target URL is managed by its own `GenServer` process, ensuring that a failure in monitoring one site never affects the others.

## ✨ Key Features

* **Concurrency at Core:** Every monitored URL runs in an independent, isolated process.
* **Self-Healing:** Managed by a `DynamicSupervisor`—if a worker process crashes, it is automatically restarted.
* **Real-time CLI Dashboard:** An interactive console interface that updates live to show the status and failure count of each target.
* **State Management:** Tracks failure counts in-memory without the need for an external database like Redis.

## 🛠 Tech Stack

* **Language:** Elixir 1.18+
* **Runtime:** Erlang/OTP 28
* **HTTP Client:** [Req](https://github.com/wojtekmach/req)
* **Architecture:** GenServer, DynamicSupervisor, and Task.async for non-blocking I/O.

## 🏗 Architecture

The application follows the standard OTP design pattern:
1.  **Watcher.Application**: The entry point that starts the supervision tree.
2.  **Watcher.DynamicSupervisor**: Manages the lifecycle of monitoring workers.
3.  **Watcher.Worker (GenServer)**: Handles the logic for a single URL (HTTP requests, state tracking).
4.  **Watcher.Display (GenServer)**: Periodically polls workers and renders the CLI dashboard.

## 🚀 Getting Started

### Prerequisites
* Elixir installed (check with `elixir -v`)
* Hex package manager (`mix local.hex`)

### Installation
1. Clone the repository:
   ```bash
   git clone [https://github.com/your-username/watcher.git](https://github.com/your-username/watcher.git)
   cd watcher
2. Install dependencies:
  ```bash
    mix deps.get
3. Start
  ```bash
    iex -S mix

4. Add URLs to monitor directly from the console:
  ```elixir
    Watcher.watch("[https://elixir-lang.org](https://elixir-lang.org)")
    Watcher.watch("[https://github.com](https://github.com)")