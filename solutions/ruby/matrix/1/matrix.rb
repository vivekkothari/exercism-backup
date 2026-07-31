=begin
Write your code for the 'Matrix' exercise in this file. Make the tests in
`matrix_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/matrix` directory.
=end

class Matrix

  def self.parse(mat)
    mat.split("\n").map {|row| row.split(' ').map(&:to_i) }
  end
  
  def initialize(mat)
    @mat = Matrix.parse(mat)
    debug "@mat is #{@mat}"
  end

  def row(row_num)
    @mat[row_num - 1]
  end

  def column(col_num)
    @mat.map {|row| row[col_num - 1]}
  end
  
end