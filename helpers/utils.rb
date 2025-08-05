module Helpers
  module Utils
    def self.positive_number?(str)
      Float(str) > 0 rescue false
    end
  end
end
