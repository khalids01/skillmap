defmodule Skillmap.Accounts.User.Role do
  @moduledoc "Enum distinguishing regular users from admins."

  use Ash.Type.Enum,
    values: [:user, :admin]
end
