defmodule LisiereWeb.PageController do
  use LisiereWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
