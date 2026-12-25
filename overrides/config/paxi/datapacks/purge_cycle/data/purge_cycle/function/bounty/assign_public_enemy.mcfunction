# Авто-награда «Враг народа» (12 алм. от сервера) на Топ-1 (или Топ-3 в Сезоне Охоты!)
scoreboard players set @a pc_pub_bounty 0
execute if score #boss_pts pc_sys matches ..0 run return 0

# Топ-1 всегда «Враг народа»
execute as @a if score @s pc_id = #boss_id pc_sys run scoreboard players set @s pc_pub_bounty 12
execute as @a if score @s pc_id = #boss_id pc_sys run tellraw @a ["",{text:"🎯 [ВРАГ НАРОДА] ",color:"gold",bold:true},{text:"Гос-награда (12 алм. + 80 ОВ) назначена за Топ-1: ",color:"white"},{selector:"@s",color:"red",bold:true},{text:"!",color:"white"}]

# В модификаторе #3 «Сезон Охоты» добавляем ещё до 2 игроков с очками > 0!
execute unless score #modifier pc_sys matches 3 run return 0
execute as @a[scores={pc_pub_bounty=0,pc_points=1..},limit=2,sort=random] run function purge_cycle:bounty/mark_extra_enemy
