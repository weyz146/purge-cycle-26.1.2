# ============================================================================
# bounty/handle_trigger.mcfunction — Доска заказов и оформление Bounty
# 1 = меню | 101..132 = выбрать цель (pc_id = val - 100)
# 204/208/216 = обычный заказ 4/8/16 алм. | 304/308/316 = анонимный (+2 налог)
# ============================================================================

scoreboard players operation #bv pc_sys = @s bounty
scoreboard players set @s bounty 0

execute if score #bv pc_sys matches 1 run function purge_cycle:bounty/menu
execute if score #bv pc_sys matches 101..199 run function purge_cycle:bounty/select_target
execute if score #bv pc_sys matches 204..216 run function purge_cycle:bounty/place_public
execute if score #bv pc_sys matches 304..316 run function purge_cycle:bounty/place_anon
