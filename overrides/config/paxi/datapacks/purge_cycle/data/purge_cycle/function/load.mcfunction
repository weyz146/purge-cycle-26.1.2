# ============================================================================
# СУДНЫЙ ЦИКЛ (PURGE CYCLE SMP v1.0 — Minecraft 26.1.2 / Fabric Datapack)
# load.mcfunction — Инициализация скорбордов, команд, боссбара и настроек
# ============================================================================

# --- Системные скорборды ---
scoreboard objectives add pc_sys dummy
scoreboard objectives add pc_id dummy
scoreboard objectives add pc_points dummy {text:"Очки Влияния (ОВ)",color:"gold",bold:true}
scoreboard objectives add pc_tokens dummy
scoreboard objectives add pc_col dummy
scoreboard objectives add pc_traitor dummy
scoreboard objectives add pc_bounty dummy
scoreboard objectives add pc_pub_bounty dummy
scoreboard objectives add pc_bounty_sel dummy
scoreboard objectives add pc_kills dummy
scoreboard objectives add pc_deaths_pvp dummy
scoreboard objectives add pc_bounties dummy
scoreboard objectives add pc_sabotages dummy
scoreboard objectives add pc_drops dummy
scoreboard objectives add pc_hearts dummy
scoreboard objectives add pc_deaths deathCount
scoreboard objectives add pc_vendetta dummy
scoreboard objectives add pc_vendetta_cyc dummy
scoreboard objectives add pc_last_victim dummy
scoreboard objectives add pc_surf_sec dummy
scoreboard objectives add pc_night_sec dummy
scoreboard objectives add pc_respawn_prot dummy
scoreboard objectives add pc_hunter_sec dummy
scoreboard objectives add pc_contract dummy
scoreboard objectives add pc_ctarget dummy
scoreboard objectives add pc_clast_target dummy
scoreboard objectives add pc_cprog dummy
scoreboard objectives add pc_cskip_cd dummy
scoreboard objectives add pc_chour_cnt dummy
scoreboard objectives add pc_chour_reset dummy
scoreboard objectives add pc_auto_offer dummy
scoreboard objectives add pc_pos_x dummy
scoreboard objectives add pc_pos_y dummy
scoreboard objectives add pc_pos_z dummy
scoreboard objectives add pc_noteblock minecraft.custom:minecraft.tune_note_block
scoreboard objectives add pc_open_chest minecraft.custom:minecraft.open_chest
scoreboard objectives add pc_chaos_idx dummy

# --- Публичные /trigger команды (работают у всех игроков БЕЗ прав OP!) ---
scoreboard objectives add menu trigger
scoreboard objectives add col trigger
scoreboard objectives add bounty trigger
scoreboard objectives add contract trigger
scoreboard objectives add market trigger
scoreboard objectives add top trigger
scoreboard objectives add stats trigger
scoreboard objectives add vote trigger
scoreboard objectives add rules trigger
scoreboard objectives add status trigger

# --- Отображение Очков Влияния в Табе ---
scoreboard objectives setdisplay list pc_points

# --- Значения по умолчанию (инициализируются только при первом запуске мира!) ---
execute unless score #init pc_sys matches 1 run scoreboard players set #phase pc_sys 0
execute unless score #init pc_sys matches 1 run scoreboard players set #cycle pc_sys 0
execute unless score #init pc_sys matches 1 run scoreboard players set #peace_sec pc_sys 7200
execute unless score #init pc_sys matches 1 run scoreboard players set #purge_sec pc_sys 2100
execute unless score #init pc_sys matches 1 run scoreboard players set #warn_sec pc_sys 600
execute unless score #init pc_sys matches 1 run scoreboard players set #min_players pc_sys 5
execute unless score #init pc_sys matches 1 run scoreboard players set #timer pc_sys 7200
execute unless score #init pc_sys matches 1 run scoreboard players set #paused pc_sys 0
execute unless score #init pc_sys matches 1 run scoreboard players set #waiting pc_sys 0
execute unless score #init pc_sys matches 1 run scoreboard players set #warned pc_sys 0
execute unless score #init pc_sys matches 1 run scoreboard players set #modifier pc_sys 1
execute unless score #init pc_sys matches 1 run scoreboard players set #voted_mod pc_sys 0
execute unless score #init pc_sys matches 1 run scoreboard players set #armageddon pc_sys 0
execute unless score #init pc_sys matches 1 run scoreboard players set #next_pid pc_sys 1
execute unless score #init pc_sys matches 1 run scoreboard players set #c1_broken pc_sys -1
execute unless score #init pc_sys matches 1 run scoreboard players set #c2_broken pc_sys -1
execute unless score #init pc_sys matches 1 run scoreboard players set #c3_broken pc_sys -1
execute unless score #init pc_sys matches 1 run scoreboard players set #c4_broken pc_sys -1
execute unless score #init pc_sys matches 1 run scoreboard players set #init pc_sys 1

# Константы для арифметики
scoreboard players set #c60 pc_sys 60
scoreboard players set #c100 pc_sys 100
scoreboard players set #c15 pc_sys 15
scoreboard players set #c10 pc_sys 10
scoreboard players set #c125 pc_sys 125
scoreboard players set #c150 pc_sys 150
scoreboard players set #c200 pc_sys 200
scoreboard players set #c25 pc_sys 25
scoreboard players set #c2 pc_sys 2
scoreboard players set #c3 pc_sys 3
scoreboard players set #c70 pc_sys 70

# --- Команды (4 коалиции до 3 чел. + Наёмник + БОСС + Предатель) ---
team add pc_c1 {text:"Алые",color:"red"}
team modify pc_c1 color red
team modify pc_c1 friendlyFire false
team modify pc_c1 prefix {text:"[АЛЫЕ] ",color:"red",bold:true}

team add pc_c2 {text:"Шторм",color:"aqua"}
team modify pc_c2 color aqua
team modify pc_c2 friendlyFire false
team modify pc_c2 prefix {text:"[ШТОРМ] ",color:"aqua",bold:true}

team add pc_c3 {text:"Орден",color:"gold"}
team modify pc_c3 color gold
team modify pc_c3 friendlyFire false
team modify pc_c3 prefix {text:"[ОРДЕН] ",color:"gold",bold:true}

team add pc_c4 {text:"Тень",color:"dark_purple"}
team modify pc_c4 color dark_purple
team modify pc_c4 friendlyFire false
team modify pc_c4 prefix {text:"[ТЕНЬ] ",color:"dark_purple",bold:true}

team add pc_merc {text:"Наёмник",color:"gray"}
team modify pc_merc color gray
team modify pc_merc friendlyFire true
team modify pc_merc prefix {text:"[Наёмник] ",color:"gray"}

team add pc_boss {text:"БОСС",color:"gold"}
team modify pc_boss color gold
team modify pc_boss friendlyFire true
team modify pc_boss prefix {text:"[БОСС] ",color:"gold",bold:true}

team add pc_traitor {text:"Предатель",color:"dark_red"}
team modify pc_traitor color dark_red
team modify pc_traitor friendlyFire true
team modify pc_traitor prefix {text:"[Предатель] ",color:"dark_red",bold:true}

# --- Боссбар ---
bossbar add purge_cycle:phase_bar {text:"Судный Цикл",color:"gold",bold:true}
bossbar set purge_cycle:phase_bar players @a
bossbar set purge_cycle:phase_bar visible true

# --- Игровые правила 26.1 (snake_case) для начального Перемирия ---
execute if score #phase pc_sys matches 0 run gamerule pvp false
execute if score #phase pc_sys matches 0 run gamerule tnt_explodes false
execute if score #phase pc_sys matches 0 run gamerule show_death_messages true
execute if score #phase pc_sys matches 0 run gamerule advance_time true
execute if score #phase pc_sys matches 0 run gamerule players_sleeping_percentage 100

function purge_cycle:coalition/refresh_teams
function purge_cycle:ui/update_bossbar

tellraw @a ["",{text:"[СУДНЫЙ ЦИКЛ] ",color:"gold",bold:true},{text:"Датапак v1.0 (MC 26.1.2) загружен! ",color:"green"},{text:"[Открыть меню]",color:"yellow",bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger menu"},hover_event:{action:"show_text",value:{text:"Нажми, чтобы открыть главное меню сезона",color:"gold"}}}]
