# ============================================================================
# coalition/handle_trigger.mcfunction — Меню и действия Коалиций (/trigger col)
# 1 = меню | 11..14 = вступить в 1..4 | 20 = выйти/предать | 30 = взять Сердце
# ============================================================================

scoreboard players operation #cv pc_sys = @s col
scoreboard players set @s col 0

execute if score #cv pc_sys matches 1 run function purge_cycle:coalition/menu
execute if score #cv pc_sys matches 11..14 run function purge_cycle:coalition/join
execute if score #cv pc_sys matches 20 run function purge_cycle:coalition/leave
execute if score #cv pc_sys matches 30 run function purge_cycle:coalition/request_heart
