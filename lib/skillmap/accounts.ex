defmodule Skillmap.Accounts do
  use Ash.Domain, otp_app: :skillmap, extensions: [AshAdmin.Domain]

  admin do
    show? true
  end

  resources do
    resource Skillmap.Accounts.Token
    resource Skillmap.Accounts.User
  end
end
