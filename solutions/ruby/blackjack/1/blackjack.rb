module Blackjack
  def self.parse_card(card)
    case card
    when "ace" then 11
    when "two" then 2
    when "three" then 3
    when "four" then 4
    when "five" then 5
    when "six" then 6
    when "seven" then 7
    when "eight" then 8
    when "nine" then 9
    when "ten", "jack", "queen", "king" then 10
    else 0
    end
  end

  def self.card_range(card1, card2)
    total = parse_card(card1) + parse_card(card2)
    case total
    when 21 then "blackjack"
    when 17..20 then "high"
    when 12..16 then "mid"
    when 4..11 then "low"
    else ""
    end
  end

  def self.first_turn(card1, card2, dealer_card)
    return "P" if card1 == "ace" && card2 == "ace"

    range = card_range(card1, card2)
    dealer_value = parse_card(dealer_card)

    case range
    when "blackjack"
      dealer_value >= 10 ? "S" : "W"
    when "high"
      "S"
    when "mid"
      dealer_value >= 7 ? "H" : "S"
    when "low"
      "H"
    end
  end
end
