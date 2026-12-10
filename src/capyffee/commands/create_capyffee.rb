module CapyffeeShop
  module Catalog
    foobara_domain!

    class CreateCapyffee < Foobara::Command
      inputs Capyffee.attributes_for_create

      result Capyffee

      def execute
        create_capyffee

        capyffee
      end

      private

      attr_accessor :capyffee

      def create_capyffee
        self.capyffee = Capyffee.create(inputs)
      end
    end
  end
end
