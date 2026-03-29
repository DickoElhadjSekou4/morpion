require_relative "lib/game"
require "colorize"

show = Show.new
show.welcome
game = Game.new(show)
game.play