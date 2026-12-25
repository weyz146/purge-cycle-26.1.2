# ============================================================================
# player_init.mcfunction — Первичный вход игрока и приветственный брифинг
# ============================================================================

scoreboard players operation @s pc_id = #next_pid pc_sys
scoreboard players add #next_pid pc_sys 1

scoreboard players set @s pc_points 0
scoreboard players set @s pc_tokens 0
scoreboard players set @s pc_col 0
scoreboard players set @s pc_traitor -1
scoreboard players set @s pc_bounty 0
scoreboard players set @s pc_pub_bounty 0
scoreboard players set @s pc_bounty_sel 0
scoreboard players set @s pc_kills 0
scoreboard players set @s pc_deaths_pvp 0
scoreboard players set @s pc_bounties 0
scoreboard players set @s pc_sabotages 0
scoreboard players set @s pc_drops 0
scoreboard players set @s pc_hearts 0
scoreboard players set @s pc_deaths 0
scoreboard players set @s pc_vendetta 0
scoreboard players set @s pc_vendetta_cyc 0
scoreboard players set @s pc_last_victim 0
scoreboard players set @s pc_surf_sec 0
scoreboard players set @s pc_night_sec 0
scoreboard players set @s pc_respawn_prot 0
scoreboard players set @s pc_hunter_sec 0
scoreboard players set @s pc_contract 0
scoreboard players set @s pc_ctarget 0
scoreboard players set @s pc_clast_target 0
scoreboard players set @s pc_cprog 0
scoreboard players set @s pc_cskip_cd 0
scoreboard players set @s pc_chour_cnt 0
scoreboard players set @s pc_chour_reset 3600
scoreboard players set @s pc_auto_offer 900
scoreboard players set @s pc_noteblock 0
scoreboard players set @s pc_open_chest 0

scoreboard players enable @s menu
scoreboard players enable @s col
scoreboard players enable @s bounty
scoreboard players enable @s contract
scoreboard players enable @s market
scoreboard players enable @s top
scoreboard players enable @s stats
scoreboard players enable @s vote
scoreboard players enable @s rules
scoreboard players enable @s status

team join pc_merc @s
bossbar set purge_cycle:phase_bar players @a

tellraw @s {text:"================================================",color:"dark_gray"}
tellraw @s ["",{text:"⚔ Добро пожаловать в ",color:"gold"},{text:"СУДНЫЙ ЦИКЛ",color:"gold",bold:true},{text:" v1.0 (Fabric 26.1.2)",color:"gray"}]
tellraw @s {text:"Мир живёт циклами: Перемирие (коалиции, диверсии, Bounty) ↔ Судная ночь (PvP, аирдропы, рейды Сердец).",color:"gray"}
tellraw @s ["",{text:"Нажми ",color:"white"},{text:"[📋 ОТКРЫТЬ МЕНЮ]",color:"yellow",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger menu"}},{text:" или напиши в чат ",color:"white"},{text:"/trigger menu",color:"aqua"}]
tellraw @s {text:"Приватный чат коалиции: /tm <сообщение> (встроен в игру!)",color:"dark_gray"}
tellraw @s {text:"================================================",color:"dark_gray"}
