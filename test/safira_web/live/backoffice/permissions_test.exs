defmodule SafiraWeb.Backoffice.PermissionsTest do
  use SafiraWeb.ConnCase

  import Phoenix.LiveViewTest
  import Safira.AccountsFixtures
  import Safira.ContestFixtures
  import Safira.StoreFixtures

  alias Safira.{Accounts, Contest, Repo, Roles, Store}
  alias SafiraWeb.StaffRoles

  defp staff_user_fixture(permissions) do
    {:ok, role} =
      Roles.create_role(%{
        name: "Role #{System.unique_integer([:positive])}",
        permissions: permissions
      })

    {:ok, %{user: user}} =
      Accounts.register_staff_user(%{
        "name" => "Staff User",
        "email" => unique_user_email(),
        "password" => valid_user_password(),
        "handle" => unique_handle(),
        "staff" => %{"role_id" => role.id}
      })

    user
    |> Ecto.Changeset.change(confirmed_at: DateTime.utc_now() |> DateTime.truncate(:second))
    |> Repo.update!()
    |> Repo.preload(staff: :role)
  end

  describe "StaffRoles.has_permission?/2" do
    test "returns true when user has all required permissions" do
      user = staff_user_fixture(%{"badges" => ["show", "revoke"]})

      assert StaffRoles.has_permission?(user, %{"badges" => ["revoke"]})
      assert StaffRoles.has_permission?(user, %{"badges" => ["show", "revoke"]})
    end

    test "returns false when user is missing an action or scope" do
      user = staff_user_fixture(%{"badges" => ["show"]})

      refute StaffRoles.has_permission?(user, %{"badges" => ["revoke"]})
      refute StaffRoles.has_permission?(user, %{"products" => ["show"]})
      refute StaffRoles.has_permission?(nil, %{"badges" => ["show"]})
    end
  end

  describe "patch permission checks" do
    test "redirects when patching to an unauthorized action on badges" do
      user = staff_user_fixture(%{"badges" => ["show"]})
      conn = log_in_user(build_conn(), user)

      {:ok, lv, _html} = live(conn, ~p"/dashboard/badges")

      assert {:error, {:redirect, %{to: "/dashboard/scanner"}}} =
               render_patch(lv, ~p"/dashboard/badges/new")
    end

    test "redirects when patching to an unauthorized action on products" do
      user = staff_user_fixture(%{"products" => ["show"]})
      conn = log_in_user(build_conn(), user)

      {:ok, lv, _html} = live(conn, ~p"/dashboard/store/products")

      assert {:error, {:redirect, %{to: "/dashboard/scanner"}}} =
               render_patch(lv, ~p"/dashboard/store/products/new")
    end
  end

  describe "redeem permission checks" do
    test "blocks badge redeems route and patch without revoke permission" do
      badge = badge_fixture()
      user = staff_user_fixture(%{"badges" => ["show"]})
      conn = log_in_user(build_conn(), user)

      assert {:error, {:redirect, %{to: "/dashboard/scanner"}}} =
               live(conn, ~p"/dashboard/badges/#{badge.id}/redeems")

      {:ok, lv, _html} = live(conn, ~p"/dashboard/badges")

      assert {:error, {:redirect, %{to: "/dashboard/scanner"}}} =
               render_patch(lv, ~p"/dashboard/badges/#{badge.id}/redeems")
    end

    test "blocks attendee redeems route and patch without revoke permission" do
      attendee = attendee_fixture()
      user = staff_user_fixture(%{"attendees" => ["show", "edit"]})
      conn = log_in_user(build_conn(), user)

      assert {:error, {:redirect, %{to: "/dashboard/scanner"}}} =
               live(conn, ~p"/dashboard/attendees/#{attendee.id}/redeem")

      {:ok, lv, _html} = live(conn, ~p"/dashboard/attendees/#{attendee.id}")

      assert {:error, {:redirect, %{to: "/dashboard/scanner"}}} =
               render_patch(lv, ~p"/dashboard/attendees/#{attendee.id}/redeem")
    end

    test "allows accessing badge redeems with revoke permission" do
      badge = badge_fixture()
      user = staff_user_fixture(%{"badges" => ["show", "revoke"]})
      conn = log_in_user(build_conn(), user)

      {:ok, _lv, html} = live(conn, ~p"/dashboard/badges/#{badge.id}/redeems")
      assert html =~ "Refund badge redeems."
    end
  end

  describe "delete event server-side permission checks" do
    test "prevents deleting a badge without delete permission" do
      badge = badge_fixture()
      user = staff_user_fixture(%{"badges" => ["show"]})
      conn = log_in_user(build_conn(), user)

      {:ok, lv, _html} = live(conn, ~p"/dashboard/badges")
      html = render_click(lv, "delete", %{"id" => badge.id})

      assert html =~ "You are not authorized to perform this action."
      assert Contest.get_badge!(badge.id).id == badge.id
    end

    test "allows deleting a badge with delete permission" do
      badge = badge_fixture()
      user = staff_user_fixture(%{"badges" => ["show", "delete"]})
      conn = log_in_user(build_conn(), user)

      {:ok, lv, _html} = live(conn, ~p"/dashboard/badges")
      render_click(lv, "delete", %{"id" => badge.id})

      assert_raise Ecto.NoResultsError, fn ->
        Contest.get_badge!(badge.id)
      end
    end

    test "prevents deleting a product without delete permission" do
      product = product_fixture()
      user = staff_user_fixture(%{"products" => ["show"]})
      conn = log_in_user(build_conn(), user)

      {:ok, lv, _html} = live(conn, ~p"/dashboard/store/products")
      html = render_click(lv, "delete", %{"id" => product.id})

      assert html =~ "You are not authorized to perform this action."
      assert Store.get_product!(product.id).id == product.id
    end

    test "allows deleting a product with delete permission" do
      product = product_fixture()
      user = staff_user_fixture(%{"products" => ["show", "delete"]})
      conn = log_in_user(build_conn(), user)

      {:ok, lv, _html} = live(conn, ~p"/dashboard/store/products")
      render_click(lv, "delete", %{"id" => product.id})

      assert_raise Ecto.NoResultsError, fn ->
        Store.get_product!(product.id)
      end
    end
  end
end
