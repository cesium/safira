defmodule Safira.Inventory do
  @moduledoc """
  The Inventory context.
  """
  use Safira.Context

  import Ecto.Query, warn: false
  alias Safira.Repo

  alias Safira.Inventory.Item

  @doc """
  Returns the list of items.

  ## Examples

      iex> list_items()
      [%Item{}, ...]

  """
  def list_items do
    Repo.all(Item)
  end

  def list_items(opts) when is_list(opts) do
    Item
    |> apply_filters(opts)
    |> Repo.all()
  end

  @doc """
  Lists the minigame prizes attendees have won, paginated and filtered with Flop params.

  ## Examples

      iex> list_prize_items(%{"page" => 1})
      {:ok, {[%Item{}, ...], %Flop.Meta{}}}

  """
  def list_prize_items(params) do
    # The product join is always empty for prizes, but Item lets product_name be
    # sorted and filtered on, and Flop raises when the binding for a field is missing.
    Item
    |> join(:inner, [i], p in assoc(i, :prize), as: :prize)
    |> join(:inner, [i], a in assoc(i, :attendee), as: :attendee)
    |> join(:inner, [attendee: a], u in assoc(a, :user), as: :user)
    |> join(:left, [i], pr in assoc(i, :product), as: :product)
    |> where([i], i.type == :prize)
    |> preload([prize: p, attendee: a, user: u], prize: p, attendee: {a, user: u})
    |> Flop.validate_and_run(params, for: Item)
  end

  @doc """
  Gets a single item.

  Raises `Ecto.NoResultsError` if the Item does not exist.

  ## Examples

      iex> get_item!(123)
      %Item{}

      iex> get_item!(456)
      ** (Ecto.NoResultsError)

  """
  def get_item!(id) do
    Item
    |> preload([:product, :prize, :attendee])
    |> Repo.get!(id)
  end

  @doc """
  Creates a item.

  ## Examples

      iex> create_item(%{field: value})
      {:ok, %Item{}}

      iex> create_item(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_item(attrs \\ %{}) do
    %Item{}
    |> Item.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a item.

  ## Examples

      iex> update_item(item, %{field: new_value})
      {:ok, %Item{}}

      iex> update_item(item, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_item(%Item{} = item, attrs) do
    item
    |> Item.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a item.

  ## Examples

      iex> delete_item(item)
      {:ok, %Item{}}

      iex> delete_item(item)
      {:error, %Ecto.Changeset{}}

  """
  def delete_item(%Item{} = item) do
    Repo.delete(item)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking item changes.

  ## Examples

      iex> change_item(item)
      %Ecto.Changeset{data: %Item{}}

  """
  def change_item(%Item{} = item, attrs \\ %{}) do
    Item.changeset(item, attrs)
  end

  @doc """
  List all items for a given attendee.

  ## Examples

      iex> list_attendee_items(attendee_id)
      [%Item{}, ...]

  """
  def list_attendee_items(attendee_id) do
    Repo.all(from i in Item, where: i.attendee_id == ^attendee_id, preload: [:product, :prize])
  end
end
