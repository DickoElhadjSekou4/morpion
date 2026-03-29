require_relative "lib/board_case"

# On crée une case en position A1
ma_case = BoardCase.new("A1")

puts ma_case.position   # doit afficher : A1
puts ma_case.content    # doit afficher : (un espace vide)
puts ma_case.empty?     # doit afficher : true

# On met un X dedans
ma_case.content = "X"

puts ma_case.content    # doit afficher : X
puts ma_case.empty?     # doit afficher : false