# ============================================================================
# gadgets/market_buy.mcfunction — Чёрный рынок (/trigger market)
# 1 = каталог | 11..16 = покупка гаджетов 1..6 за Жетоны ЧР
# ============================================================================

scoreboard players operation #mv pc_sys = @s market
scoreboard players set @s market 0

execute if score #mv pc_sys matches 1 run function purge_cycle:gadgets/market_menu
execute if score #mv pc_sys matches 11 run function purge_cycle:gadgets/buy_fake_tnt
execute if score #mv pc_sys matches 12 run function purge_cycle:gadgets/buy_panic_scroll
execute if score #mv pc_sys matches 13 run function purge_cycle:gadgets/buy_smoke_grenade
execute if score #mv pc_sys matches 14 run function purge_cycle:gadgets/buy_decoy_flare
execute if score #mv pc_sys matches 15 run function purge_cycle:gadgets/buy_hunter_compass
execute if score #mv pc_sys matches 16 run function purge_cycle:gadgets/buy_intel_dossier
