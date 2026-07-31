=begin
Write your code for the 'Resistor Color Duo' exercise in this file. Make the tests in
`resistor_color_duo_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/resistor-color-duo` directory.
=end

class ResistorColorDuo
  def self.value(colours)
    self.value?(colours[0]) * 10 + self.value?(colours[1])
  end

  def self.value?(color)
    case color
    when "black" then 0
    when "brown" then 1
    when "red" then 2
    when "orange" then 3
    when "yellow" then 4
    when "green" then 5
    when "blue" then 6
    when "violet" then 7
    when "grey" then 8
    when "white" then 9
    else
      0
    end
  end
end