defmodule SkillmapWeb.PageController do
  use SkillmapWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
