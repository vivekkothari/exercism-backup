=begin
Write your code for the 'D&D Character' exercise in this file. Make the tests in
`dnd_character_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/dnd-character` directory.
=end

class DndCharacter
  ABILITIES = %i[strength dexterity constitution intelligence wisdom charisma]
  attr_reader(*ABILITIES, :hitpoints)

  def self.modifier(constitution)
    ((constitution - 10) / 2.0).floor
  end

  def self.roll_ability
    Array.new(4) { rand(1..6) }.sort.last(3).sum
  end

  def initialize
    ABILITIES.each do |ability|
      instance_variable_set("@#{ability}", DndCharacter.roll_ability)
    end
    @hitpoints = 10 + DndCharacter.modifier(constitution)
  end
end
