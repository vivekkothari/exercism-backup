=begin
Write your code for the 'Series' exercise in this file. Make the tests in
`series_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/series` directory.
=end

class Series

  def initialize(str)
    raise ArgumentError if str.empty?
    @str = str
  end

  def slices(num)
    raise ArgumentError if num <= 0 || num > @str.length
    res = []
    (0..@str.length - num).each do |i|
      res << @str[i, num]
    end
    res
  end
  
end