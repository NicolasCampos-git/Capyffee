#!/usr/bin/env ruby

require "foobara"

Foobara::Persistence.default_crud_driver = Foobara::Persistence::CrudDrivers::InMemory.new

module CapyffeeShop
  foobara_organization!

  class ListCapyffees < Foobara::Command
    result [Type::Capyffee]

    def execute
      list_capyffees

      capyffees
    end

    private

    attr_accessor :capyffees

    def list_capyffees
      self.capyffees = Type::Capyffee.all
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

require "irb"
IRB.start(__FILE__)
