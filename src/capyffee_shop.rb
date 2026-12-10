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

    class ListCapyffees < Foobara::Command
      result [Capyffee]

      def execute
        list_capyffees

        capyffees
      end

      private

      attr_accessor :capyffees

      def list_capyffees
        self.capyffees = Capyffee.all
      end
    end

    class DestroyCapyffee < Foobara::Command
      inputs do
        id Capyffee.primary_key_type, :required
      end

      result Capyffee

      # rubocop:disable-next Naming/PredicateMethod
      def execute
        destroy_capyffee

        true
      end

      attr_accessor :capyffee

      def destroy_capyffee
        self.capyffee = Capyffee.load(id).hard_delete!
      end
    end
  end
end

require "irb"
IRB.start(__FILE__)
