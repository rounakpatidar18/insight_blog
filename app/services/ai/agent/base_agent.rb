module Ai
  module Agent
    class BaseAgent
      def analyze(_text)
        raise NotImplementedError
      end
    end
  end
end
