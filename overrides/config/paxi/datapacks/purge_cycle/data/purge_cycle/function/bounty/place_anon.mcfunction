# Анонимный заказ (#bv = 304/308/316 -> amount = 4/8/16, cost = amount + 2)
scoreboard players operation #bamt pc_sys = #bv pc_sys
scoreboard players remove #bamt pc_sys 300
scoreboard players operation #bcost pc_sys = #bamt pc_sys
scoreboard players add #bcost pc_sys 2
scoreboard players set #banon pc_sys 1
function purge_cycle:bounty/commit_order
