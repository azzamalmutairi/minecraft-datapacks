# ================================================
# UPDATE SIDEBAR - show scores
# ================================================

# Show sidebar
scoreboard objectives setdisplay sidebar arena_score

# Clear old entries
scoreboard players reset * arena_score

# Set fake players for sidebar display
# Higher value = higher position in sidebar
scoreboard players operation §6🔴 Red arena_score = #red red_wins
scoreboard players operation §9🔵 Blue arena_score = #blue blue_wins
scoreboard players operation §e📍 Round arena_score = #round round_num
