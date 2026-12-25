# ============================================================================
# gadgets/use_panic_scroll.mcfunction — Свиток паники (крипер/Варден за спиной)
# ============================================================================

advancement revoke @s only purge_cycle:internal/use_panic_scroll

scoreboard players operation #u_id pc_sys = @s pc_id
scoreboard players operation #u_col pc_sys = @s pc_col
scoreboard players set #p_hit pc_sys 0
tag @s add pc_panic_user

execute at @s as @a[distance=0.1..28,sort=nearest] run function purge_cycle:gadgets/try_panic_target
tag @s remove pc_panic_user

# Если рядом нет врагов — возвращаем свиток обратно!
execute if score #p_hit pc_sys matches 0 run tellraw @s {text:"В радиусе 28 блоков нет чужих игроков для Свитка паники (предмет возвращён).",color:"gray"}
execute if score #p_hit pc_sys matches 0 run give @s minecraft:paper[custom_name={text:"Свиток паники",color:"yellow",bold:true,italic:false},lore=[{text:"ПКМ: пугает ближайшего врага (до 28 бл.)",color:"gray",italic:false},{text:"звуком крипера или Вардена за спиной!",color:"gray",italic:false},{text:"Работает даже в Перемирие!",color:"dark_gray",italic:false}],enchantment_glint_override=true,consumable={consume_seconds:0.05,animation:"none",sound:"minecraft:ui.button.click",has_consume_particles:false},use_cooldown={seconds:2.0},custom_data={purge_item:"panic_scroll"}] 1
