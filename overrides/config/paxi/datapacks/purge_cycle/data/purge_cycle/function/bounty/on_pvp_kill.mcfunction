# ============================================================================
# bounty/on_pvp_kill.mcfunction — PvP-убийство в Судную ночь
# Вызывается advancement internal/on_pvp_kill от имени УБИЙЦЫ (@s)
# ============================================================================

advancement revoke @s only purge_cycle:internal/on_pvp_kill

execute unless score #phase pc_sys matches 1 run return 0

# Находим жертву (игрока, у которого только что сработал deathCount)
tag @s add pc_killer_now
scoreboard players operation #kcol pc_sys = @s pc_col
scoreboard players operation #kid pc_sys = @s pc_id
execute as @a[scores={pc_deaths=1..},limit=1,sort=nearest] unless score @s pc_id = #kid pc_sys run tag @s add pc_victim_now

execute unless entity @a[tag=pc_victim_now] run tag @s remove pc_killer_now
execute unless entity @a[tag=pc_victim_now] run return 0

# Проверяем: не союзник ли по коалиции
scoreboard players set #is_ally pc_sys 0
execute as @a[tag=pc_victim_now,limit=1] if score #kcol pc_sys matches 1.. if score @s pc_col = #kcol pc_sys run scoreboard players set #is_ally pc_sys 1
execute if score #is_ally pc_sys matches 1 run tag @a remove pc_victim_now
execute if score #is_ally pc_sys matches 1 run tag @s remove pc_killer_now
execute if score #is_ally pc_sys matches 1 run return 0

# Статистика и бафф «Кровавый Раж» (#modifier=6)
scoreboard players add @s pc_kills 1
scoreboard players add #night_kills pc_sys 1
execute as @a[tag=pc_victim_now,limit=1] run scoreboard players add @s pc_deaths_pvp 1

execute if score #modifier pc_sys matches 6 run effect give @s minecraft:speed 20 0 false
execute if score #modifier pc_sys matches 6 run effect give @s minecraft:absorption 20 1 false
execute if score #modifier pc_sys matches 6 run effect give @s minecraft:regeneration 10 0 false
execute if score #modifier pc_sys matches 6 run title @s actionbar {text:"🩸 [КРОВАВЫЙ РАЖ] Боевой кураж!",color:"dark_red",bold:true}

# Записываем Вендетту жертве против убийцы (на следующую Судную ночь!)
execute as @a[tag=pc_victim_now,limit=1] run scoreboard players operation @s pc_vendetta = #kid pc_sys
execute as @a[tag=pc_victim_now,limit=1] run scoreboard players operation @s pc_vendetta_cyc = #cycle pc_sys

# Анти-фарм: нельзя фармить одного и того же игрока подряд за одну ночь
scoreboard players operation #vid pc_sys = @a[tag=pc_victim_now,limit=1] pc_id
execute if score @s pc_last_victim = #vid pc_sys run tellraw @s {text:"[АНТИ-ФАРМ] Повторное убийство той же цели за одну ночь — ОВ не начисляются.",color:"gray"}
execute if score @s pc_last_victim = #vid pc_sys run tag @a remove pc_victim_now
execute if score @s pc_last_victim = #vid pc_sys run tag @s remove pc_killer_now
execute if score @s pc_last_victim = #vid pc_sys run return 0
scoreboard players operation @s pc_last_victim = #vid pc_sys

# --- 1. Базовые очки (40 ОВ, ×1.5 в Кровавом Раже) + Вендетта (×2 + 3 ЧР) ---
scoreboard players set #kpts pc_sys 40
scoreboard players set #ktok pc_sys 2
execute if score #modifier pc_sys matches 6 run scoreboard players set #kpts pc_sys 60

scoreboard players set #is_vendetta pc_sys 0
execute if score @s pc_vendetta = #vid pc_sys if score @s pc_vendetta_cyc < #cycle pc_sys run scoreboard players set #is_vendetta pc_sys 1
execute if score #is_vendetta pc_sys matches 1 run scoreboard players operation #kpts pc_sys *= #c2 pc_sys
execute if score #is_vendetta pc_sys matches 1 run scoreboard players add #ktok pc_sys 3
execute if score #is_vendetta pc_sys matches 1 run scoreboard players set @s pc_vendetta 0
execute if score #is_vendetta pc_sys matches 1 unless score #modifier pc_sys matches 2 run tellraw @a ["",{text:"🔥 [ВЕНДЕТТА] ",color:"dark_red",bold:true},{selector:"@s",color:"yellow"},{text:" отомстил обидчику ",color:"white"},{selector:"@a[tag=pc_victim_now,limit=1]",color:"red"},{text:" (×2 ОВ)!",color:"green"}]

# --- 2. Кража 15% ОВ у жертвы (мин. 15 ОВ) + Цареубийство (если жертва Топ-1) ---
scoreboard players operation #vpts pc_sys = @a[tag=pc_victim_now,limit=1] pc_points
scoreboard players set #stolen pc_sys 0
execute if score #vpts pc_sys matches 1.. run scoreboard players operation #stolen pc_sys = #vpts pc_sys
execute if score #vpts pc_sys matches 1.. run scoreboard players operation #stolen pc_sys *= #c15 pc_sys
execute if score #vpts pc_sys matches 1.. run scoreboard players operation #stolen pc_sys /= #c100 pc_sys
execute if score #vpts pc_sys matches 15.. if score #stolen pc_sys matches ..14 run scoreboard players set #stolen pc_sys 15
execute if score #vpts pc_sys matches 1..14 run scoreboard players operation #stolen pc_sys = #vpts pc_sys

execute if score #stolen pc_sys matches 1.. as @a[tag=pc_victim_now,limit=1] run scoreboard players operation @s pc_points -= #stolen pc_sys
execute if score #stolen pc_sys matches 1.. as @a[tag=pc_victim_now,limit=1] run tellraw @s ["",{text:"☠ При гибели вы потеряли -",color:"red"},{score:{name:"#stolen",objective:"pc_sys"},color:"dark_red",bold:true},{text:" ОВ (перешли убийце).",color:"red"}]
scoreboard players operation #kpts pc_sys += #stolen pc_sys

# Проверка Цареубийства (жертва была #boss_id)
execute if score #vid pc_sys = #boss_id pc_sys if score #boss_pts pc_sys matches 1.. run advancement grant @s only purge_cycle:crown_slayer
execute if score #vid pc_sys = #boss_id pc_sys if score #boss_pts pc_sys matches 1.. as @a at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 0.8 1.0
execute if score #vid pc_sys = #boss_id pc_sys if score #boss_pts pc_sys matches 1.. unless score #modifier pc_sys matches 2 run tellraw @a ["",{text:"👑 ЦАРЕУБИЙСТВО! ",color:"gold",bold:true},{selector:"@s",color:"yellow"},{text:" сверг лидера [БОСС] ",color:"white"},{selector:"@a[tag=pc_victim_now,limit=1]",color:"red"},{text:" и забрал +",color:"white"},{score:{name:"#stolen",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ!",color:"green"}]

# Начисляем очки и жетоны убийце
scoreboard players operation @s pc_points += #kpts pc_sys
scoreboard players operation @s pc_tokens += #ktok pc_sys
tellraw @s ["",{text:"[РЕЙТИНГ] PvP-ликвидация: +",color:"gold",bold:true},{score:{name:"#kpts",objective:"pc_sys"},color:"green",bold:true},{text:" ОВ | +",color:"gray"},{score:{name:"#ktok",objective:"pc_sys"},color:"light_purple",bold:true},{text:" ЧР",color:"light_purple"}]

# --- 3. Выплата Bounty (если на жертве висел заказ) ---
scoreboard players operation #bdia pc_sys = @a[tag=pc_victim_now,limit=1] pc_bounty
scoreboard players operation #bpub pc_sys = @a[tag=pc_victim_now,limit=1] pc_pub_bounty
scoreboard players operation #btot pc_sys = #bdia pc_sys
scoreboard players operation #btot pc_sys += #bpub pc_sys
execute if score #btot pc_sys matches 1.. run function purge_cycle:bounty/payout_bounty

# --- 4. Гарантированная именная голова-трофей с реальным скином жертвы! ---
execute as @a[tag=pc_victim_now,limit=1] at @a[tag=pc_killer_now,limit=1] run loot spawn ~ ~0.5 ~ loot purge_cycle:player_trophy_head

tag @a remove pc_victim_now
tag @s remove pc_killer_now
function purge_cycle:coalition/refresh_teams
