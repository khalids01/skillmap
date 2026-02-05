defmodule SkillmapWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use SkillmapWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://hexdocs.pm/phoenix/scopes.html)"

  def app(assigns) do
    ~H"""
    <header class="sticky top-0 z-40 border-b border-base-200 bg-base-100/95 backdrop-blur-md">
      <div class="mx-auto flex max-w-6xl items-center justify-between px-4 py-3 sm:px-6 lg:px-8">
        <%!-- Left: Text Logo --%>
        <.link navigate={~p"/"} class="flex items-center gap-3 transition-opacity hover:opacity-80">
          <div class="h-9 w-9 flex items-center justify-center rounded-xl bg-gradient-to-br from-primary to-secondary text-base-50 shadow-md shadow-primary/20">
            <span class="text-xs font-bold uppercase tracking-widest">SM</span>
          </div>
          <span class="text-lg font-black tracking-tight text-base-content uppercase">Skillmap</span>
        </.link>

        <%!-- Center: Navigation --%>
        <nav class="hidden md:flex items-center gap-10 text-xs font-black uppercase tracking-[0.2em] text-base-content/40">
          <a href="#" class="hover:text-primary transition-colors">Home</a>
          <a href="#why" class="hover:text-primary transition-colors">About</a>
          <a href="#philosophy" class="hover:text-primary transition-colors">Contact</a>
        </nav>

        <%!-- Right: User & Theme --%>
        <div class="flex items-center gap-3">
          <div :if={@current_user} class="flex items-center">
            <.dropdown
              id="user-menu"
              position="bottom"
              width="extra_large"
              clickable
              rounded="extra_large"
              class="z-50"
            >
              <:trigger>
                <div class="flex items-center gap-2 rounded-full border border-base-300 bg-base-200/50 pl-1 pr-3 py-1 transition-colors hover:border-primary/50">
                  <div class="h-7 w-7 rounded-full bg-primary/10 flex items-center justify-center text-primary">
                    <.icon name="hero-user-solid" class="size-4" />
                  </div>
                  <span class="text-xs font-bold text-base-content/70 hidden sm:inline">
                    {@current_user.email}
                  </span>
                  <.icon name="hero-chevron-down" class="size-3 text-base-content/40" />
                </div>
              </:trigger>
              <:content class="mt-2 shadow-xl border border-base-200 bg-base-100 rounded-2xl overflow-hidden min-w-[240px] z-50 p-0">
                <div class="px-4 py-3 border-b border-base-200 bg-base-50/50">
                  <p class="text-[10px] uppercase font-bold tracking-widest text-base-content/40">
                    Signed in as
                  </p>
                  <p class="text-sm font-bold truncate">{@current_user.email}</p>
                  <.badge
                    :if={@current_user.role == :admin}
                    variant="shadow"
                    color="danger"
                    size="extra_small"
                    class="mt-2 uppercase"
                  >
                    Admin
                  </.badge>
                </div>

                <div class="flex flex-col">
                  <.link
                    :if={@current_user.role == :admin}
                    navigate={~p"/admin"}
                    class="flex items-center gap-2 text-xs font-bold w-full px-4 py-3 hover:bg-base-200 transition-colors uppercase tracking-wider"
                  >
                    <.icon name="hero-shield-check" class="size-4" /> Admin Dashboard
                  </.link>
                  <.link
                    href={~p"/sign-out"}
                    class="flex items-center gap-2 text-xs font-bold w-full px-4 py-3 text-danger hover:bg-danger/10 transition-colors uppercase tracking-wider border-t border-base-100"
                  >
                    <.icon name="hero-arrow-right-start-on-rectangle" class="size-4" /> Sign out
                  </.link>
                </div>
              </:content>
            </.dropdown>
          </div>

          <.link
            :if={!@current_user}
            navigate={~p"/sign-in"}
            class="hidden sm:inline-flex h-10 items-center justify-center rounded-xl px-6 text-xs font-black uppercase tracking-widest text-base-content bg-base-200 transition-all hover:bg-primary hover:text-white"
          >
            Sign In
          </.link>

          <div class="h-8 w-px bg-base-200 mx-1 hidden sm:block"></div>
          <.theme_toggle />
        </div>
      </div>
    </header>

    <main class="bg-base-100 min-h-screen">
      <div class="mx-auto max-w-6xl px-4 sm:px-6 lg:px-8">
        <div class="space-y-32">
          {@inner_content}
        </div>
      </div>
    </main>

    <.flash_group flash={@flash} />
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <button
      id="theme-toggle"
      phx-hook="ThemeSwitch"
      type="button"
      class="group relative inline-flex h-10 w-10 items-center justify-center rounded-xl bg-base-200/50 border border-base-300 transition-all hover:bg-base-200 hover:border-primary/50 focus:outline-none"
      aria-label="Toggle theme"
    >
      <div class="relative h-5 w-5 pointer-events-none">
        <.icon
          name="hero-computer-desktop-micro"
          class="absolute inset-0 size-5 text-base-content/70 group-hover:text-primary transition-colors"
          data-theme-icon="system"
        />
        <.icon
          name="hero-sun-micro"
          class="absolute inset-0 size-5 text-warning transition-colors"
          data-theme-icon="sun"
        />
        <.icon
          name="hero-moon-micro"
          class="absolute inset-0 size-5 text-primary transition-colors"
          data-theme-icon="moon"
        />
      </div>
      <span class="sr-only">Toggle theme</span>
    </button>
    """
  end
end
