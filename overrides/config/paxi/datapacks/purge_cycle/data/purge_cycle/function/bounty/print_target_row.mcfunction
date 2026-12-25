# Проверка, что игрок не сам зритель и не союзник, и вывод кнопки через макрос
scoreboard players operation #tb pc_sys = @s pc_bounty
scoreboard players operation #tb pc_sys += @s pc_pub_bounty

scoreboard players set #can_order pc_sys 1
execute if score @s pc_id = #viewer_id pc_sys run scoreboard players set #can_order pc_sys 0
execute if score #viewer_col pc_sys matches 1.. if score @s pc_col = #viewer_col pc_sys run scoreboard players set #can_order pc_sys 0

# Если нельзя заказать (сам/союзник), но на нём висит награда — просто показываем
execute if score #can_order pc_sys matches 0 if score #tb pc_sys matches 1.. run tellraw @a[tag=pc_bviewer] ["",{text:"  [Разыскивается] ",color:"gold"},{selector:"@s",color:"white"},{text:" — ",color:"gray"},{score:{name:"#tb",objective:"pc_sys"},color:"aqua",bold:true},{text:" алм.",color:"aqua"}]
execute if score #can_order pc_sys matches 0 run return 0

scoreboard players operation #btn_val pc_sys = @s pc_id
scoreboard players add #btn_val pc_sys 100
execute store result storage purge_cycle:tmp btn_val int 1 run scoreboard players get #btn_val pc_sys
function purge_cycle:bounty/print_target_btn_macro with storage purge_cycle:tmp
