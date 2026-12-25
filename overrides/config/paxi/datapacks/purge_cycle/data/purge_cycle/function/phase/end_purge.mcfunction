# ============================================================================
# phase/end_purge.mcfunction — Завершение Судной ночи и возврат в Перемирие
# ============================================================================

# Награда за активное выживание на поверхности (Y >= 45 не менее 70% ночи)
execute as @a if score @s pc_night_sec matches 120.. run function purge_cycle:phase/award_surface

# Снятие гос-наград «Враг народа» и старых маркеров аирдропов
scoreboard players set @a pc_pub_bounty 0
kill @e[type=minecraft:marker,tag=pc_airdrop_unclaimed]

# Возврат в Перемирие
scoreboard players set #phase pc_sys 0
scoreboard players operation #timer pc_sys = #peace_sec pc_sys
scoreboard players set #paused pc_sys 0
scoreboard players set #waiting pc_sys 0
scoreboard players set #warned pc_sys 0
scoreboard players set #armageddon pc_sys 0

# Восстановление мирных правил 26.1
gamerule pvp false
gamerule tnt_explodes false
gamerule advance_time true
gamerule players_sleeping_percentage 100
gamerule show_death_messages true
gamerule advance_weather true
weather clear
time set day

function purge_cycle:coalition/refresh_teams

execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.9 1.0
title @a times 10 70 20
title @a title {text:"☀ НАСТУПИЛО ПЕРЕМИРИЕ",color:"green",bold:true}
title @a subtitle {text:"PvP и TNT отключены — время отстроиться и готовить месть!",color:"gray"}

tellraw @a {text:"================================================",color:"green"}
tellraw @a ["",{text:"☀ ИТОГИ СУДНОЙ НОЧИ #",color:"green",bold:true},{score:{name:"#cycle",objective:"pc_sys"},color:"gold",bold:true}]
tellraw @a ["",{text:"• Убийств PvP: ",color:"gray"},{score:{name:"#night_kills",objective:"pc_sys"},color:"red"},{text:" | Bounty: ",color:"gray"},{score:{name:"#night_bounties",objective:"pc_sys"},color:"gold"},{text:" | Аирдропов: ",color:"gray"},{score:{name:"#night_drops",objective:"pc_sys"},color:"yellow"},{text:" | Сердец сломано: ",color:"gray"},{score:{name:"#night_hearts",objective:"pc_sys"},color:"light_purple"}]
tellraw @a ["",{text:"Посмотреть обновлённый рейтинг: ",color:"gray"},{text:"[👑 Открыть Топ]",color:"gold",bold:true,click_event:{action:"run_command",command:"/trigger top"}}]
tellraw @a {text:"================================================",color:"green"}

function purge_cycle:ui/update_bossbar
