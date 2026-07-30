module Port
  IDENTIFIER = :PALE

  def self.get_identifier(city)
    city[0..3].upcase.to_sym
  end

  def self.get_terminal(ship_identifier)
    first_3 = ship_identifier.to_s[0..2]
    if first_3 == "OIL" || first_3 == "GAS"
      :A
    else
      :B
    end
  end
end
