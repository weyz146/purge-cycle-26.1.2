# ============================================================================
# ui/stats.mcfunction — Личная статистика игрока (/trigger stats)
# ============================================================================

scoreboard players set @s stats 0

tellraw @s ["",{text:"========== 📊 СТАТИСТИКА: ",color:"gold",bold:true},{selector:"@s",color:"white",bold:true},{text:" ==========",color:"gold",bold:true}]
execute if score @s pc_col matches 0 run tellraw @s {text:"Роль: Вольный [Наёмник] (+25% к диверсиям и Bounty, ±150 бл. слив)",color:"aqua"}
execute if score @s pc_col matches 1 run tellraw @s {text:"Коалиция: [АЛЫЕ]",color:"red",bold:true}
execute if score @s pc_col matches 2 run tellraw @s {text:"Коалиция: [ШТОРМ]",color:"aqua",bold:true}
execute if score @s pc_col matches 3 run tellraw @s {text:"Коалиция: [ОРДЕН]",color:"gold",bold:true}
execute if score @s pc_col matches 4 run tellraw @s {text:"Коалиция: [ТЕНЬ]",color:"dark_purple",bold:true}
tellraw @s ["",{text:"Очки Влияния: ",color:"gray"},{score:{name:"@s",objective:"pc_points"},color:"green",bold:true},{text:" ОВ  |  Жетоны ЧР: ",color:"gray"},{score:{name:"@s",objective:"pc_tokens"},color:"light_purple",bold:true},{text:" ЧР",color:"light_purple"}]
tellraw @s ["",{text:"Убийства/Смерти (PvP): ",color:"gray"},{score:{name:"@s",objective:"pc_kills"},color:"red"},{text:"/",color:"gray"},{score:{name:"@s",objective:"pc_deaths_pvp"},color:"dark_red"},{text:"  |  Закрыто Bounty: ",color:"gray"},{score:{name:"@s",objective:"pc_bounties"},color:"gold"}]
tellraw @s ["",{text:"Диверсий: ",color:"gray"},{score:{name:"@s",objective:"pc_sabotages"},color:"yellow"},{text:"  |  Аирдропов: ",color:"gray"},{score:{name:"@s",objective:"pc_drops"},color:"gold"},{text:"  |  Сердец сломано: ",color:"gray"},{score:{name:"@s",objective:"pc_hearts"},color:"light_purple"}]
execute if score @s pc_vendetta matches 1.. if score @s pc_vendetta_cyc < #cycle pc_sys run tellraw @s {text:"🔥 У вас активна ВЕНДЕТТА (×2 ОВ за месть обидчику из прошлой ночи)!",color:"dark_red",bold:true}
tellraw @s ["",{text:"[← Назад в меню]",color:"yellow",click_event:{action:"run_command",command:"/trigger menu"}}]
