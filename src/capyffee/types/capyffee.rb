module CapyffeeShop
  module Type
    class Capyffee < Foobara::Entity
      attributes do
        id :integer
        name :string, :required
        description :string, :required
        unit_price :integer, :required
        stock :integer, :required
      end

      primary_key :id
    end
  end
end
