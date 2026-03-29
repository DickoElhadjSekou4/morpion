require_relative "board"
require_relative "player"
require_relative "show"

class Game
  def initialize(show)
    @show = show
    @board = Board.new
    @players = create_players
    @current_player = @players[0]
    @game_over = false
  end

  def play
    while !@game_over
      @show.board(@board)
      @show.current_player(@current_player)
      play_turn
    end
  end

  private

  def create_players
    puts "Joueur 1, quel est ton prénom ?".colorize(:cyan)
    name1 = gets.chomp
    puts "Joueur 2, quel est ton prénom ?".colorize(:cyan)
    name2 = gets.chomp
    [Player.new(name1, "X"), Player.new(name2, "O")]
  end

  def play_turn
    position = gets.chomp.upcase

    if !@board.valid_position?(position)
      @show.invalid_position
    elsif !@board.case_empty?(position)
      @show.case_taken
    else
      @board.fill_case(position, @current_player.symbol)
      check_game_over
      switch_player unless @game_over
    end
  end

  def check_game_over
    if @board.winner?(@current_player.symbol)
      @show.board(@board)
      @show.winner(@current_player)
      @game_over = true
    elsif @board.full?
      @show.board(@board)
      @show.draw
      @game_over = true
    end
  end

  def switch_player
    if @current_player == @players[0]
      @current_player = @players[1]
    else
      @current_player = @players[0]
    end
  end
end