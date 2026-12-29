defmodule SafiraWeb.UserConfirmationLiveTest do
  use SafiraWeb.ConnCase, async: true

  import Phoenix.LiveViewTest
  import Safira.AccountsFixtures

  alias Safira.Accounts

  setup do
    %{user: user_fixture()}
  end

  describe "Confirm user" do
    test "verifies the account and redirects to the app", %{conn: conn, user: user} do
      {:ok, lv, _html} = live(conn, ~p"/users/confirm/#{confirmation_token(user)}")

      assert render(lv) =~ "Email address has been verified!"
      refute render(lv) =~ "invalid or has expired"
      assert_push_event(lv, "redirect", %{url: "/app"})
      assert Accounts.get_user!(user.id).confirmed_at
    end

    test "does not use the token before the page connects", %{conn: conn, user: user} do
      get(conn, ~p"/users/confirm/#{confirmation_token(user)}")

      refute Accounts.get_user!(user.id).confirmed_at
    end

    test "treats a used link as verified for a confirmed logged in user", %{
      conn: conn,
      user: user
    } do
      token = confirmation_token(user)
      {:ok, _} = Accounts.confirm_user(token)

      {:ok, lv, _html} = conn |> log_in_user(user) |> live(~p"/users/confirm/#{token}")

      assert render(lv) =~ "Email address has been verified!"
      assert_push_event(lv, "redirect", %{url: "/app"})
    end

    test "offers a new link when the token is invalid", %{conn: conn} do
      {:ok, lv, _html} = live(conn, ~p"/users/confirm/some-token")

      assert render(lv) =~ "invalid or has expired"
      refute render(lv) =~ "has been verified!"
      assert has_element?(lv, ~s|a[href="/users/confirm"]|)
    end
  end

  defp confirmation_token(user) do
    extract_user_token(&Accounts.deliver_user_confirmation_instructions(user, &1))
  end
end
