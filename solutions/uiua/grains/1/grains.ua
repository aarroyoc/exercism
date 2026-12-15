# The number of grains on a square
# Grains ? Square
Check  ← ⍤ "square must be between 1 and 64" ×⊃(≥1|≤64)
Square ← ˜ⁿ2-1⟜Check

# The total number of grains on the board
# Total ?
Total ← /+≡Square+1⇡64
