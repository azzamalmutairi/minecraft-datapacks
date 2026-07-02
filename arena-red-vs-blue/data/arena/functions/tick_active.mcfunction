# ================================================
# TICK ACTIVE - runs during fighting phase
# ================================================

# Handle deaths for red team
execute as @a[team=red,scores={deaths=1..}] run function arena:handle_death

# Handle deaths for blue team
execute as @a[team=blue,scores={deaths=1..}] run function arena:handle_death

# Check if round should end
function arena:check_round_end
