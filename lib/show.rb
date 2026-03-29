require "colorize"

class Show

  def welcome
    system "clear"
    puts "╔══════════════════════════╗".colorize(:cyan)
    puts "║   Bienvenue au Morpion ! ║".colorize(:cyan)
    puts "╚══════════════════════════╝".colorize(:cyan)
    puts ""
  end

  def board(board)
    puts ""
    puts "     1      2      3  "
    puts "  ┌──────┬──────┬──────┐"
    puts "A │  #{cell(board, 'A1')}   │  #{cell(board, 'A2')}   │  #{cell(board, 'A3')}   │"
    puts "  ├──────┼──────┼──────┤"
    puts "B │  #{cell(board, 'B1')}   │  #{cell(board, 'B2')}   │  #{cell(board, 'B3')}   │"
    puts "  ├──────┼──────┼──────┤"
    puts "C │  #{cell(board, 'C1')}   │  #{cell(board, 'C2')}   │  #{cell(board, 'C3')}   │"
    puts "  └──────┴──────┴──────┘"
    puts ""
  end

  def current_player(player)
    puts "C'est ton tour, #{player.name} ! Tu joues avec #{player.symbol}".colorize(:yellow)
    puts "Où veux-tu jouer ? (ex: A1, B2, C3...)".colorize(:yellow)
  end

  def invalid_position
    puts "❌ Position invalide ! Utilise le format A1, B2, C3...".colorize(:red)
  end

  def case_taken
    puts "❌ Cette case est déjà prise ! Choisis une autre.".colorize(:red)
  end

  def winner(player)
    puts ""
    puts "🎉 Bravo #{player.name} ! Tu as gagné !".colorize(:green)
    puts ""
  end

  def draw
    puts ""
    puts "🤝 Match nul ! Bien joué à tous les deux.".colorize(:cyan)
    puts ""
  end

  def play_again?
    puts "Voulez-vous rejouer ? (oui/non)".colorize(:magenta)
    answer = gets.chomp.downcase
    answer == "oui"
  end

  private

  def cell(board, position)
    content = board.cases[position].content
    if content == "X"
      "X".colorize(:red)
    elsif content == "O"
      "O".colorize(:blue)
    else
      " "
    end
  end
end