module CapyffeeShop
  module Catalog
    foobara_domain!

    class FindCapyffee < Foobara::Command
      inputs do
        id Capyffee.primary_key_type, :required
      end

      result Capyffee

      def execute
        find_capyffee

        capyffee
      end

      private

      attr_accessor :capyffee

      def find_capyffee
        self.capyffee = Capyffee.load(id)
      end
    end
  end
end
