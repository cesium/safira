defmodule Safira.Accounts.UserNotifier do
  @moduledoc """
  User email notifications.
  """
  import Swoosh.Email

  alias Phoenix.HTML.Safe
  alias Safira.Mailer
  alias SafiraWeb.EmailView

  defp base_html_email(recipient, subject, preheader) do
    sender = {Mailer.get_sender_name(), Mailer.get_sender_address()}

    phx_host =
      if System.get_env("PHX_HOST") != nil do
        "https://" <> System.get_env("PHX_HOST")
      else
        ""
      end

    new()
    |> to(recipient)
    |> from(sender)
    |> subject("[#{elem(sender, 0)}] #{subject}")
    |> assign(:phx_host, phx_host)
    |> assign(:preheader, preheader)
  end

  # The layout reads the email itself (for its subject), so it is passed in as an assign.
  defp render_body(email, template) do
    assigns = Map.put(email.assigns, :email, email)

    html =
      assigns
      |> Map.put(:inner_content, template.(assigns))
      |> EmailView.layout()
      |> Safe.to_iodata()
      |> IO.iodata_to_binary()

    html_body(email, html)
  end

  @doc """
  Deliver instructions to confirm account.
  """
  def deliver_confirmation_instructions(user, url) do
    email =
      base_html_email(
        user.email,
        "Confirm your email",
        "One click and your SEI account is ready."
      )
      |> assign(:user_name, user.name)
      |> assign(:confirm_email_link, url)
      |> render_body(&EmailView.confirm_email/1)

    case Mailer.deliver(email) do
      {:ok, _metadata} -> {:ok, email}
      {:error, reason} -> {:error, reason}
    end
  end

  @doc """
  Deliver instructions to reset a user password.
  """
  def deliver_reset_password_instructions(user, url) do
    email =
      base_html_email(
        user.email,
        "Reset your password",
        "Choose a new password for your SEI account."
      )
      |> assign(:user_name, user.name)
      |> assign(:reset_password_link, url)
      |> render_body(&EmailView.reset_password/1)

    case Mailer.deliver(email) do
      {:ok, _metadata} -> {:ok, email}
      {:error, reason} -> {:error, reason}
    end
  end

  @doc """
  Deliver welcome email.
  """
  def deliver_welcome_email(user) do
    email =
      base_html_email(user.email, "Welcome to SEI", "You're registered for SEI! 🎉")
      |> assign(:user_name, user.name)
      |> render_body(&EmailView.welcome/1)

    case Mailer.deliver(email) do
      {:ok, _metadata} -> {:ok, email}
      {:error, reason} -> {:error, reason}
    end
  end

  @doc """
  Deliver instructions to update a user email.
  """
  def deliver_update_email_instructions(user, url) do
    email =
      base_html_email(
        user.email,
        "Change your email",
        "Confirm the new email for your SEI account."
      )
      |> assign(:user_name, user.name)
      |> assign(:confirm_email_link, url)
      |> render_body(&EmailView.confirm_email_change/1)

    case Mailer.deliver(email) do
      {:ok, _metadata} -> {:ok, email}
      {:error, reason} -> {:error, reason}
    end
  end
end
