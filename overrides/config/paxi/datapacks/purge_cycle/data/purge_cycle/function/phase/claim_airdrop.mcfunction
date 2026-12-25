kill @e[type=minecraft:marker,tag=pc_airdrop_unclaimed,distance=..6,limit=1,sort=nearest]
scoreboard players add @s pc_points 60
scoreboard players add @s pc_tokens 4
scoreboard players add @s pc_drops 1
scoreboard players add #night_drops pc_sys 1
advancement grant @s only purge_cycle:loot_airdrop
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.8 1.15
tellraw @s {text:"[РЕЙТИНГ] Захват Сундука раздора: +60 ОВ | +4 ЧР!",color:"gold",bold:true}
execute unless score #modifier pc_sys matches 2 run tellraw @a ["",{text:"📦 [СУНДУК РАЗДОРА] ",color:"gold",bold:true},{selector:"@s",color:"yellow"},{text:" первым захватил аирдроп!",color:"white"}]
execute if score #modifier pc_sys matches 2 run tellraw @a {text:"📦 [СУНДУК РАЗДОРА] Таинственный игрок в маске первым захватил аирдроп!",color:"gold"}
