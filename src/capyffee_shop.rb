#!/usr/bin/env ruby

require "foobara"

Foobara::Persistence.default_crud_driver = Foobara::Persistence::CrudDrivers::InMemory.new

module CapyffeeShop
  foobara_organization!

  module Catalog
    foobara_domain!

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

    class ListCapyffees < Foobara::Command
      
      result Capyffee

      def execute
        list_capyffees

        capyffee
      end

      private

      attr_accessor :capyffee

      def list_capyffees
        self.capyffee = Capyffee.load_many
      end
    end
  end
end

require "irb"
IRB.start(__FILE__)
