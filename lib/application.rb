require_relative "game"
require_relative "show"
require "colorize"

class Application
  def initialize
    @show = Show.new
  end

  def start
    @show.welcome
    loop do
      game = Game.new(@show)
      game.play
      break unless @show.play_again?
      @show.welcome
    end
    goodbye
  end

  private

  def goodbye
    puts ""
    puts "╔══════════════════════════════╗".colorize(:cyan)
    puts "║  Merci d'avoir joué !  👋    ║".colorize(:cyan)
    puts "╚══════════════════════════════╝".colorize(:cyan)
    puts ""
  end
end