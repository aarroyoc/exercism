# Turn color-coded bands of resistors into resistance value
# Value ? Colors
Colors    ← {"black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white"}
ColorCode ← ⊗Colors□
ResistorsValue ← +⊃(×10ColorCode°□⊡0|ColorCode°□⊡1)

