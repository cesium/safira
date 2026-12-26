defmodule Safira.Inventory.Item do
  @moduledoc """
  Item present in an attendee's inventory.
  """
  use Safira.Schema

  @derive {
    Flop.Schema,
    filterable: [:product_name, :prize_name, :attendee_name, :prize_or_attendee_name],
    sortable: [:redeemed_at, :inserted_at, :product_name, :attendee_name, :id],
    default_limit: 11,
    compound_fields: [
      prize_or_attendee_name: [:prize_name, :attendee_name]
    ],
    join_fields: [
      attendee_name: [
        binding: :user,
        field: :name,
        path: [:attendee, :user, :name],
        ecto_type: :string
      ],
      product_name: [
        binding: :product,
        field: :name,
        path: [:product, :name],
        ecto_type: :string
      ],
      prize_name: [
        binding: :prize,
        field: :name,
        path: [:prize, :name],
        ecto_type: :string
      ]
    ]
  }

  @required_fields ~w(type attendee_id)a
  @optional_fields ~w(redeemed_at product_id prize_id staff_id)a

  schema "items" do
    field :redeemed_at, :naive_datetime
    field :type, Ecto.Enum, values: [:product, :prize]

    belongs_to :attendee, Safira.Accounts.Attendee
    belongs_to :product, Safira.Store.Product
    belongs_to :prize, Safira.Minigames.Prize
    belongs_to :staff, Safira.Accounts.Staff

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(item, attrs) do
    item
    |> cast(attrs, @required_fields ++ @optional_fields)
    |> cast_assoc(:attendee)
    |> cast_assoc(:product)
    |> cast_assoc(:prize)
    |> cast_assoc(:staff)
    |> foreign_key_constraint(:attendee_id)
    |> foreign_key_constraint(:product_id)
    |> foreign_key_constraint(:prize_id)
    |> foreign_key_constraint(:staff_id)
    |> validate_required(@required_fields)
  end
end
