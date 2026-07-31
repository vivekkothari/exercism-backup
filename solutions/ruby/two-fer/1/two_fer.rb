=begin
Write your code for the 'Two Fer' exercise in this file. Make the tests in
`two_fer_test.rb` pass.
=end

class TwoFer

  def self.two_fer(name = nil)
    greet = name || 'you'
    "One for #{greet}, one for me."
  end
  
end