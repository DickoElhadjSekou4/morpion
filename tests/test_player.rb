require_relative "lib/player"

joueur1 = Player.new("Alice", "X")
joueur2 = Player.new("Bob", "O")

puts joueur1.name    # Alice
puts joueur1.symbol  # X
puts joueur1         # Alice (X)

puts joueur2.name    # Bob
puts joueur2.symbol  # O
puts joueur2         # Bob (O)