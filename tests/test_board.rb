require_relative "lib/board"

plateau = Board.new

puts plateau.cases.length
puts plateau.case_empty?("A1")

plateau.fill_case("A1", "X")
puts plateau.case_empty?("A1")
puts plateau.cases["A1"].content

plateau.fill_case("A2", "X")
plateau.fill_case("A3", "X")
puts plateau.winner?("X")
puts plateau.winner?("O")

puts plateau.valid_position?("B2")
puts plateau.valid_position?("Z9")