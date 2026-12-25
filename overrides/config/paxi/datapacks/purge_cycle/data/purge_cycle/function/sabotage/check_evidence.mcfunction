# Диверсия #5: «Гнилой сюрприз» — проверка выброшенной Улики саботажа рядом с целью/Сердцем
execute as @e[type=minecraft:item,tag=!pc_ev_done,nbt={Item:{components:{"minecraft:custom_data":{purge_item:"sabotage_evidence"}}}}] at @s run function purge_cycle:sabotage/eval_evidence_item
