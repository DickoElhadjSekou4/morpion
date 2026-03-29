require_relative "board_case"

class Board
  attr_accessor :cases, :turns_played

  POSITIONS = ["A1", "A2", "A3",
               "B1", "B2", "B3",
               "C1", "C2", "C3"].freeze

  WINNING_COMBINATIONS = [
    ["A1", "A2", "A3"],  # ligne du haut
    ["B1", "B2", "B3"],  # ligne du milieu
    ["C1", "C2", "C3"],  # ligne du bas
    ["A1", "B1", "C1"],  # colonne gauche
    ["A2", "B2", "C2"],  # colonne milieu
    ["A3", "B3", "C3"],  # colonne droite
    ["A1", "B2", "C3"],  # diagonale
    ["A3", "B2", "C1"]   # diagonale inverse
  ].freeze

  def initialize
    @cases = {}
    @turns_played = 0
    create_cases
  end

  def create_cases
    POSITIONS.each do |position|
      @cases[position] = BoardCase.new(position)
    end
  end

  def fill_case(position, symbol)
    @cases[position].content = symbol
    @turns_played += 1
  end

  def case_empty?(position)
    @cases[position].empty?
  end

  def valid_position?(position)
    POSITIONS.include?(position)
  end

  def winner?(symbol)
    WINNING_COMBINATIONS.any? do |combo|
      combo.all? do |position|
        @cases[position].content == symbol
      end
    end
  end

  def full?
    @turns_played == 9
  end
end