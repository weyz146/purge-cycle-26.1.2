# Обычный заказ (#bv = 204/208/216 -> amount = 4/8/16)
scoreboard players operation #bamt pc_sys = #bv pc_sys
scoreboard players remove #bamt pc_sys 200
scoreboard players operation #bcost pc_sys = #bamt pc_sys
scoreboard players set #banon pc_sys 0
function purge_cycle:bounty/commit_order
