# ================================================
# TICK - runs every tick
# ================================================

# Only run game logic if arena is in fighting phase
execute if score #phase phase matches 2 run function arena:tick_active
