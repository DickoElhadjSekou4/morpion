require_relative "lib/board"
require_relative "lib/show"

plateau = Board.new
affichage = Show.new

affichage.welcome
affichage.board(plateau)

plateau.fill_case("A1", "X")
plateau.fill_case("B2", "O")
plateau.fill_case("C3", "X")

affichage.board(plateau)