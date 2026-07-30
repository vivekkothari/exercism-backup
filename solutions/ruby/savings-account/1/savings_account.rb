module SavingsAccount
  def self.interest_rate(balance)
    if balance < 0
      3.213
    elsif balance < 1000
      0.5
    elsif balance < 5000
      1.621
    else
      2.475
    end
  end

  def self.annual_balance_update(balance)
    rate = SavingsAccount.interest_rate(balance)
    balance * (1 + rate/100)
  end

  def self.years_before_desired_balance(current_balance, desired_balance)
    bal = current_balance
    year = 0
    until bal >= desired_balance
      bal = SavingsAccount.annual_balance_update(bal)
      year += 1
    end
    year
  end
end
