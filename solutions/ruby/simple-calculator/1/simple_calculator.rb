class SimpleCalculator
  class UnsupportedOperation < StandardError; end

  ALLOWED_OPERATIONS = ["+", "/", "*"].freeze

  def self.calculate(first_operand, second_operand, operation)
    unless ALLOWED_OPERATIONS.include?(operation)
      raise UnsupportedOperation
    end

    unless Integer === first_operand && Integer === second_operand
      raise ArgumentError
    end

    result = case operation
      when "+" then first_operand + second_operand
      when "*" then first_operand * second_operand
      when "/" then first_operand / second_operand
      end
    "#{first_operand} #{operation} #{second_operand} = #{result}"
  rescue ZeroDivisionError
    "Division by zero is not allowed."
  end
end
