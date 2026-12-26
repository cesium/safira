defmodule SafiraWeb.UserRegistrationLiveTest do
  use SafiraWeb.ConnCase, async: true

  import Phoenix.LiveViewTest
  import Safira.AccountsFixtures

  alias Safira.Constants

  setup do
    Constants.set("registrations_open", "true")
    :ok
  end

  describe "Registration page" do
    test "renders registration page", %{conn: conn} do
      {:ok, _lv, html} = live(conn, ~p"/users/register")

      assert html =~ "Register"
      assert html =~ "Log in"
    end

    test "redirects if already logged in", %{conn: conn} do
      result =
        conn
        |> log_in_user(user_fixture())
        |> live(~p"/users/register")
        |> follow_redirect(conn, "/app/")

      assert {:ok, _conn} = result
    end

    test "is not found when registrations are closed", %{conn: conn} do
      Constants.set("registrations_open", "false")

      assert_error_sent 404, fn -> get(conn, ~p"/users/register") end
    end

    test "is not found on live navigation when registrations are closed", %{conn: conn} do
      {:ok, lv, _html} = live(conn, ~p"/users/log_in")
      Constants.set("registrations_open", "false")

      assert {%{reason: "reload", status: 404}, _} =
               catch_exit(live_redirect(lv, to: ~p"/users/register"))
    end

    test "renders errors for invalid data", %{conn: conn} do
      {:ok, lv, _html} = live(conn, ~p"/users/register")

      result =
        lv
        |> element("#registration_form")
        |> render_change(user: %{"email" => "with spaces", "password" => "too short"})

      assert result =~ "Register"
      assert result =~ "must have the @ sign and no spaces"
      assert result =~ "should be at least 12 character"
    end
  end

  describe "registration navigation" do
    test "redirects to login page when the Log in button is clicked", %{conn: conn} do
      {:ok, lv, _html} = live(conn, ~p"/users/register")

      {:ok, _login_live, login_html} =
        lv
        |> element(~s|a[href="/users/log_in"][aria-label="Back"]|)
        |> render_click()
        |> follow_redirect(conn, ~p"/users/log_in")

      assert login_html =~ "Log in"
    end
  end
end
