defmodule SkillmapWeb.PageController do
  use SkillmapWeb, :controller

  def home(conn, _params) do
    render(conn, :landing_content)
  end
end
