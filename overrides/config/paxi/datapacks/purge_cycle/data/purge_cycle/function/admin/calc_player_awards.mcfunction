# Расчёт личного индекса хаоса = kills + airdrops*2 + hearts*3 и максимумов номинаций
scoreboard players operation @s pc_chaos_idx = @s pc_kills
scoreboard players operation #t1 pc_sys = @s pc_drops
scoreboard players operation #t1 pc_sys *= #c2 pc_sys
scoreboard players operation @s pc_chaos_idx += #t1 pc_sys
scoreboard players operation #t2 pc_sys = @s pc_hearts
scoreboard players operation #t2 pc_sys *= #c3 pc_sys
scoreboard players operation @s pc_chaos_idx += #t2 pc_sys

execute if score @s pc_points > #aw_auth pc_sys run scoreboard players operation #aw_auth pc_sys = @s pc_points
execute if score @s pc_bounties > #aw_merc pc_sys run scoreboard players operation #aw_merc pc_sys = @s pc_bounties
execute if score @s pc_sabotages > #aw_shad pc_sys run scoreboard players operation #aw_shad pc_sys = @s pc_sabotages
execute if score @s pc_chaos_idx > #aw_chaos pc_sys run scoreboard players operation #aw_chaos pc_sys = @s pc_chaos_idx
