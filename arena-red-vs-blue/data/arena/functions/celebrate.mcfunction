# ================================================
# CELEBRATE - fireworks at both locations
# ================================================

# First location: 2437 95 2461 - 3 fireworks
summon firework_rocket 2437 95 2461 {LifeTime:30,FireworksItem:{id:"minecraft:firework_rocket",Count:1b,tag:{Fireworks:{Flight:2b,Explosions:[{Type:1b,Flicker:1b,Trail:1b,Colors:[I;16711680],FadeColors:[I;16776960]}]}}}}
summon firework_rocket 2437 95 2461 {LifeTime:30,FireworksItem:{id:"minecraft:firework_rocket",Count:1b,tag:{Fireworks:{Flight:2b,Explosions:[{Type:2b,Flicker:1b,Colors:[I;255],FadeColors:[I;16777215]}]}}}}
summon firework_rocket 2437 95 2461 {LifeTime:30,FireworksItem:{id:"minecraft:firework_rocket",Count:1b,tag:{Fireworks:{Flight:2b,Explosions:[{Type:4b,Flicker:1b,Trail:1b,Colors:[I;16776960],FadeColors:[I;16711680]}]}}}}

# Second location: 2525 95 2500 - 3 fireworks
summon firework_rocket 2525 95 2500 {LifeTime:30,FireworksItem:{id:"minecraft:firework_rocket",Count:1b,tag:{Fireworks:{Flight:2b,Explosions:[{Type:1b,Flicker:1b,Trail:1b,Colors:[I;16711680],FadeColors:[I;16776960]}]}}}}
summon firework_rocket 2525 95 2500 {LifeTime:30,FireworksItem:{id:"minecraft:firework_rocket",Count:1b,tag:{Fireworks:{Flight:2b,Explosions:[{Type:2b,Flicker:1b,Colors:[I;255],FadeColors:[I;16777215]}]}}}}
summon firework_rocket 2525 95 2500 {LifeTime:30,FireworksItem:{id:"minecraft:firework_rocket",Count:1b,tag:{Fireworks:{Flight:2b,Explosions:[{Type:4b,Flicker:1b,Trail:1b,Colors:[I;16776960],FadeColors:[I;16711680]}]}}}}

# More fireworks after a delay
schedule function arena:celebrate2 2s
