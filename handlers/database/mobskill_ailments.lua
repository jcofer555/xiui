-- Mob skill ailments, keyed by mob skill id: { [status id] = duration in seconds }.
-- Generated from LandSandBoat scripts/actions/mobskills (github.com/LandSandBoat/server).
-- Damaging mob skills (Poison Sting, Venom, ...) land their ailment without any
-- message, so petbuffhandler uses this to infer it when the hit connects.
-- Durations are unresisted maximums and only bound how long an icon is kept.

return {
    [2] = { [10] = 10 }, -- shoulder_tackle
    [15] = { [31] = 30 }, -- shijin_spiral
    [16] = { [3] = 90 }, -- wasp_sting
    [17] = { [3] = 90 }, -- viper_bite
    [18] = { [11] = 30 }, -- shadowstitch
    [28] = { [12] = 60 }, -- mordant_rime
    [29] = { [148] = 60 }, -- pyrrhic_kleos
    [31] = { [12] = 60 }, -- rudras_storm
    [35] = { [10] = 4 }, -- flat_blade
    [44] = { [404] = 60 }, -- death_blossom
    [52] = { [2] = 300 }, -- shockwave
    [58] = { [4] = 300 }, -- herculean_slash
    [65] = { [10] = 4 }, -- smash_axe
    [66] = { [130] = 60 }, -- gale_axe
    [73] = { [146] = 60 }, -- onslaught
    [75] = { [11] = 20 }, -- bora_axe
    [80] = { [148] = 60 }, -- shield_break
    [83] = { [149] = 60 }, -- armor_break
    [85] = { [147] = 60 }, -- weapon_break
    [87] = { [146] = 60, [147] = 60, [148] = 60, [149] = 60 }, -- full_break
    [89] = { [149] = 120 }, -- metatron_torment
    [92] = { [13] = 60 }, -- ukkos_fury
    [99] = { [5] = 180 }, -- nightmare_scythe
    [102] = { [6] = 120 }, -- guillotine
    [107] = { [147] = 60 }, -- infernal_scythe
    [115] = { [10] = 4 }, -- leg_sweep
    [125] = { [298] = 60 }, -- stardiver
    [129] = { [4] = 210 }, -- blade_retsu
    [137] = { [4] = 60 }, -- blade_metsu
    [138] = { [146] = 60 }, -- blade_kamu
    [139] = { [3] = 90 }, -- blade_yu
    [145] = { [10] = 3 }, -- tachi_hobaku
    [150] = { [5] = 60 }, -- tachi_yukikaze
    [151] = { [6] = 45 }, -- tachi_gekko
    [152] = { [4] = 60 }, -- tachi_kasha
    [155] = { [149] = 60 }, -- tachi_ageha
    [162] = { [10] = 3 }, -- brainshaker
    [165] = { [140] = 120 }, -- skullbreaker
    [170] = { [148] = 120 }, -- randgrith
    [172] = { [156] = 15 }, -- flash_nova
    [181] = { [149] = 60 }, -- shell_crusher
    [185] = { [147] = 120 }, -- gate_of_tartarus
    [186] = { [167] = 60 }, -- vidohunir
    [187] = { [149] = 60 }, -- garland_of_bliss
    [188] = { [175] = 60 }, -- omniscience
    [191] = { [167] = 120 }, -- shattersoul
    [194] = { [140] = 120 }, -- dulling_arrow
    [210] = { [140] = 140 }, -- sniper_shot
    [219] = { [4] = 300 }, -- numbing_shot
    [224] = { [146] = 60 }, -- exenterator
    [238] = { [156] = 15 }, -- uriel_blade
    [239] = { [10] = 4 }, -- glory_slash
    [240] = { [2] = 300, [167] = 300, [404] = 300 }, -- tartarus_torpor
    [241] = { [11] = 30 }, -- netherspikes
    [243] = { [149] = 120 }, -- aegis_schism
    [244] = { [133] = 60 }, -- dancing_chains
    [245] = { [146] = 180 }, -- barbed_crescent
    [247] = { [10] = 15 }, -- foxfire
    [249] = { [11] = 30 }, -- netherspikes
    [251] = { [149] = 120 }, -- aegis_schism
    [252] = { [133] = 60 }, -- dancing_chains
    [253] = { [146] = 180 }, -- barbed_crescent
    [254] = { [149] = 80 }, -- vulcan_shot
    [258] = { [5] = 120 }, -- dust_cloud
    [263] = { [13] = 180 }, -- sheep_bleat
    [264] = { [2] = 45 }, -- sheep_song
    [267] = { [148] = 60 }, -- rumble
    [268] = { [144] = 120 }, -- great_bleat
    [269] = { [7] = 120 }, -- petribreath
    [270] = { [4] = 120 }, -- roar
    [275] = { [5] = 90 }, -- sand_blast
    [276] = { [11] = 60 }, -- sand_pit
    [277] = { [3] = 120 }, -- venom_spray
    [284] = { [6] = 70 }, -- cold_stare
    [289] = { [4] = 60 }, -- stone_throw
    [291] = { [3] = 60 }, -- claw_storm
    [294] = { [5] = 60 }, -- eye_scratch
    [296] = { [5] = 45 }, -- drill_branch
    [297] = { [2] = 60 }, -- pinecone_bomb
    [299] = { [11] = 60 }, -- entangle_drain
    [301] = { [2] = 60 }, -- dream_flower
    [302] = { [138] = 120 }, -- wild_oats
    [305] = { [3] = 90 }, -- leaf_dagger
    [306] = { [141] = 180 }, -- scream
    [309] = { [4] = 180 }, -- spore
    [310] = { [3] = 60 }, -- queasyshroom
    [311] = { [4] = 180 }, -- numbshroom
    [312] = { [8] = 720 }, -- shakeshroom
    [314] = { [6] = 60 }, -- silence_gas
    [315] = { [5] = 90 }, -- dark_spore
    [316] = { [11] = 15 }, -- impale_bind
    [319] = { [3] = 60, [4] = 60, [5] = 60, [6] = 60, [11] = 60, [12] = 60, [13] = 60 }, -- bad_breath
    [320] = { [2] = 60 }, -- sweet_breath
    [328] = { [5] = 45 }, -- drill_branch
    [329] = { [2] = 60 }, -- pinecone_bomb
    [332] = { [11] = 60 }, -- entangle
    [343] = { [136] = 540 }, -- spoil
    [345] = { [3] = 60 }, -- poison_breath_crawler
    [348] = { [4] = 180 }, -- numbing_breath
    [349] = { [11] = 60 }, -- cold_breath
    [351] = { [3] = 60 }, -- poison_sting
    [354] = { [3] = 60 }, -- wild_rage
    [355] = { [137] = 180 }, -- earth_pounder
    [361] = { [10] = 4 }, -- earth_shock
    [366] = { [10] = 4 }, -- tail_blow
    [369] = { [6] = 30 }, -- brain_crush
    [370] = { [7] = 60 }, -- baleful_gaze_lizard
    [371] = { [3] = 60 }, -- plague_breath
    [372] = { [148] = 180 }, -- infrasonics
    [376] = { [8] = 180 }, -- foul_breath
    [377] = { [4] = 180 }, -- frost_breath
    [378] = { [10] = 7 }, -- thunderbolt_raptor
    [380] = { [10] = 4 }, -- scythe_tail
    [385] = { [31] = 60 }, -- bone_crunch
    [386] = { [136] = 180 }, -- awful_eye
    [387] = { [10] = 6 }, -- heavy_bellow
    [392] = { [148] = 180 }, -- ultrasonics
    [393] = { [147] = 540 }, -- sonic_boom
    [399] = { [5] = 120 }, -- blind_vortex
    [401] = { [10] = 4 }, -- dread_dive
    [407] = { [3] = 60 }, -- poison_pick
    [408] = { [6] = 120 }, -- sound_vacuum_cockatrice
    [410] = { [140] = 180 }, -- sound_blast
    [411] = { [7] = 120 }, -- baleful_gaze_cockatrice
    [414] = { [10] = 4 }, -- suction
    [415] = { [147] = 120 }, -- acid_mist
    [416] = { [5] = 120 }, -- sand_breath
    [423] = { [140] = 120 }, -- brain_drain
    [425] = { [147] = 180 }, -- gastric_bomb
    [426] = { [146] = 180 }, -- sandspin
    [427] = { [137] = 180 }, -- tremors
    [429] = { [6] = 90 }, -- sound_vacuum_worm
    [434] = { [2] = 30 }, -- soporific
    [435] = { [4] = 60 }, -- palsy_pollen
    [438] = { [4] = 120 }, -- hex_eye
    [439] = { [7] = 25 }, -- petro_gaze
    [442] = { [136] = 180 }, -- bubble_shower
    [449] = { [13] = 120 }, -- intimidate
    [450] = { [136] = 180 }, -- aqua_ball
    [457] = { [12] = 120 }, -- gravity_wheel
    [458] = { [5] = 120 }, -- ink_jet
    [462] = { [136] = 180 }, -- maelstrom
    [463] = { [138] = 120 }, -- whirlwind
    [465] = { [4] = 60 }, -- howling
    [466] = { [3] = 300 }, -- poison_breath_hound
    [467] = { [8] = 360 }, -- rot_gas
    [469] = { [5] = 30 }, -- shadow_claw
    [475] = { [147] = 90 }, -- terror_touch
    [476] = { [9] = 2280 }, -- curse
    [477] = { [5] = 300 }, -- dark_sphere
    [480] = { [7] = 60 }, -- petrifactive_breath
    [484] = { [5] = 480 }, -- black_cloud
    [486] = { [10] = 4 }, -- whip_tongue
    [488] = { [136] = 180 }, -- acid_breath
    [489] = { [138] = 180 }, -- stinking_gas
    [490] = { [8] = 660 }, -- undead_mold
    [491] = { [140] = 120 }, -- call_of_the_grave
    [492] = { [5] = 120 }, -- abyss_blast
    [493] = { [4] = 120 }, -- rampant_gnaw
    [497] = { [31] = 60 }, -- lowing
    [498] = { [137] = 90 }, -- triclip
    [500] = { [3] = 30 }, -- mow
    [501] = { [149] = 180 }, -- frightful_roar
    [502] = { [15] = 33 }, -- mortal_ray
    [504] = { [3] = 90 }, -- gas_shell
    [506] = { [4] = 120 }, -- palsynyxis
    [508] = { [11] = 90 }, -- suctorial_tentacle
    [514] = { [10] = 10 }, -- whirl_of_rage
    [515] = { [3] = 180 }, -- toxic_spit
    [517] = { [10] = 10 }, -- numbing_noise
    [523] = { [12] = 120 }, -- mysterious_light
    [524] = { [141] = 300 }, -- mind_drain
    [531] = { [6] = 60 }, -- silence_seal
    [532] = { [9] = 180 }, -- envoutement
    [533] = { [14] = 60 }, -- danse_macabre
    [534] = { [2] = 90 }, -- kartstrahl
    [535] = { [10] = 15 }, -- blitzstrahl
    [540] = { [10] = 3 }, -- tremorous_tread
    [545] = { [12] = 180 }, -- somnolence
    [548] = { [5] = 30 }, -- blindeye
    [550] = { [2] = 135 }, -- hypnosis
    [551] = { [145] = 10 }, -- mind_break
    [552] = { [11] = 90 }, -- binding_wave
    [557] = { [7] = 105 }, -- level_5_petrify
    [558] = { [2] = 90 }, -- nightmare
    [560] = { [5] = 120 }, -- hecatomb_wave
    [570] = { [12] = 120 }, -- circle_of_flames
    [577] = { [28] = 15 }, -- jettatura
    [579] = { [4] = 30, [6] = 30 }, -- choke_breath
    [581] = { [10] = 4 }, -- blow
    [582] = { [9] = 60 }, -- cacodemonia
    [583] = { [11] = 60 }, -- beatdown
    [586] = { [4] = 180 }, -- blank_gaze
    [587] = { [6] = 90 }, -- antiphase
    [588] = { [3] = 300, [10] = 15 }, -- death_trap
    [589] = { [15] = 33 }, -- mortal_ray_minotaur
    [605] = { [10] = 10 }, -- aerial_wheel
    [607] = { [11] = 60 }, -- slam_dunk
    [609] = { [137] = 180 }, -- battle_dance
    [612] = { [10] = 10 }, -- head_butt_quadav
    [613] = { [10] = 10 }, -- shell_bash
    [617] = { [3] = 45 }, -- feather_storm
    [618] = { [10] = 10 }, -- double_kick
    [620] = { [10] = 10 }, -- sweep
    [629] = { [10] = 14 }, -- thunderbolt_behemoth
    [630] = { [5] = 120 }, -- kick_out
    [638] = { [11] = 90 }, -- blastbomb
    [643] = { [3] = 180 }, -- poison_breath_dragon_1
    [646] = { [4] = 960 }, -- heavy_stomp
    [647] = { [9] = 420 }, -- chaos_blade
    [648] = { [7] = 420 }, -- petro_eyes
    [651] = { [12] = 30 }, -- lodesong
    [652] = { [4] = 60 }, -- blaster
    [653] = { [6] = 60 }, -- chaotic_eye
    [656] = { [2] = 30 }, -- gilded_torpor
    [660] = { [3] = 60 }, -- venom
    [661] = { [4] = 120 }, -- snow_cloud
    [676] = { [11] = 240 }, -- ice_break
    [677] = { [10] = 20 }, -- thunder_break
    [686] = { [2] = 30 }, -- slumber_powder
    [687] = { [13] = 90 }, -- sprout_smack
    [710] = { [14] = 180 }, -- charm
    [717] = { [3] = 60 }, -- venom_breath
    [720] = { [3] = 30 }, -- venom_sting
    [721] = { [4] = 20 }, -- stasis
    [722] = { [3] = 60 }, -- venom_storm
    [723] = { [10] = 15 }, -- earthbreaker
    [727] = { [3] = 60, [4] = 60, [5] = 60, [6] = 60, [11] = 60, [12] = 60, [13] = 60 }, -- bad_breath
    [728] = { [2] = 60 }, -- sweet_breath
    [729] = { [3] = 300, [10] = 15 }, -- death_trap
    [750] = { [4] = 90 }, -- stygian_flatus
    [771] = { [136] = 120 }, -- hydro_ball
    [780] = { [10] = 10 }, -- spinning_fin
    [783] = { [9] = 45 }, -- words_of_bane
    [785] = { [5] = 60, [11] = 60 }, -- light_of_penance
    [786] = { [149] = 30 }, -- lateral_slash
    [787] = { [146] = 30 }, -- vertical_slash
    [789] = { [3] = 60 }, -- spikeball
    [791] = { [12] = 60 }, -- magnetite_cloud
    [792] = { [5] = 90 }, -- sandstorm
    [795] = { [7] = 15 }, -- sand_trap
    [796] = { [6] = 120 }, -- jamming_wave
    [798] = { [11] = 60 }, -- tail_swing
    [799] = { [11] = 60 }, -- tail_smash
    [801] = { [145] = 60 }, -- riddle
    [802] = { [5] = 180 }, -- great_sandstorm
    [803] = { [130] = 90 }, -- great_whirlwind
    [805] = { [146] = 180 }, -- head_butt_turtle
    [806] = { [149] = 180 }, -- tortoise_stomp
    [811] = { [3] = 60 }, -- acid_spray
    [817] = { [4] = 60 }, -- dread_shriek
    [818] = { [3] = 90 }, -- tail_crush
    [831] = { [5] = 120 }, -- moonlit_charge
    [832] = { [4] = 90 }, -- crescent_fang
    [833] = { [146] = 180, [148] = 180 }, -- lunar_cry
    [849] = { [13] = 120 }, -- rock_throw
    [852] = { [13] = 120 }, -- megalith_throw
    [855] = { [11] = 60 }, -- mountain_buster
    [856] = { [10] = 6 }, -- geocrush
    [860] = { [12] = 120 }, -- tail_whip
    [879] = { [2] = 90 }, -- sleepga
    [885] = { [10] = 12 }, -- shock_strike
    [888] = { [4] = 60 }, -- thunderspark
    [891] = { [10] = 10 }, -- chaotic_strike
    [907] = { [3] = 60 }, -- poison_nails
    [922] = { [5] = 120 }, -- blind_vortex
    [924] = { [10] = 4 }, -- dread_dive
    [927] = { [5] = 45 }, -- drill_branch_nm
    [929] = { [13] = 120 }, -- leafstorm_dispel
    [930] = { [3] = 180, [11] = 60 }, -- entangle_poison
    [931] = { [10] = 4 }, -- cross_reaver
    [932] = { [2] = 60 }, -- havoc_spiral
    [933] = { [6] = 60 }, -- dominion_slash
    [934] = { [10] = 6 }, -- shield_strike
    [935] = { [3] = 60, [4] = 60, [7] = 30 }, -- amon_drive
    [937] = { [11] = 30 }, -- dragonfall
    [945] = { [6] = 120 }, -- guillotine
    [946] = { [5] = 60 }, -- tachi_yukikaze
    [947] = { [6] = 45 }, -- tachi_gekko
    [948] = { [4] = 60 }, -- tachi_kasha
    [951] = { [5] = 30 }, -- hurricane_wing
    [956] = { [5] = 30 }, -- hurricane_wing_flying
    [957] = { [28] = 45 }, -- absolute_terror
    [960] = { [3] = 60 }, -- acid_spray
    [969] = { [10] = 4 }, -- flat_blade
    [971] = { [10] = 4 }, -- royal_bash
    [983] = { [10] = 15 }, -- abyssal_strike
    [985] = { [6] = 30 }, -- stellar_burst
    [986] = { [11] = 30, [28] = 9 }, -- vortex
    [987] = { [2] = 300 }, -- shockwave
    [991] = { [11] = 10 }, -- uranos_cascade_eta
    [995] = { [11] = 10 }, -- uranos_cascade_theta
    [997] = { [10] = 15 }, -- phase_shift_2
    [999] = { [11] = 10 }, -- uranos_cascade_lambda
    [1001] = { [10] = 15, [11] = 30 }, -- phase_shift_3
    [1006] = { [7] = 45 }, -- omega_javelin
    [1026] = { [12] = 60 }, -- arbor_storm
    [1028] = { [10] = 4 }, -- tackle
    [1036] = { [10] = 4 }, -- maats_bash
    [1039] = { [5] = 30 }, -- hurricane_wing
    [1045] = { [28] = 45 }, -- absolute_terror
    [1057] = { [10] = 10 }, -- aerial_wheel
    [1059] = { [11] = 60 }, -- slam_dunk
    [1061] = { [137] = 180 }, -- battle_dance
    [1066] = { [14] = 180 }, -- fanatic_dance
    [1067] = { [15] = 35 }, -- doom
    [1068] = { [3] = 45 }, -- feather_storm
    [1069] = { [10] = 10 }, -- double_kick
    [1071] = { [10] = 10 }, -- sweep
    [1073] = { [15] = 35 }, -- doom
    [1074] = { [12] = 60 }, -- the_wrath_of_gudha
    [1076] = { [10] = 10 }, -- head_butt_quadav
    [1077] = { [10] = 10 }, -- shell_bash
    [1080] = { [12] = 60 }, -- the_wrath_of_gudha
    [1081] = { [10] = 4 }, -- frypan
    [1082] = { [5] = 120 }, -- smokebomb
    [1083] = { [5] = 120 }, -- smokebomb
    [1086] = { [4] = 120 }, -- paralysis_shower
    [1087] = { [4] = 120 }, -- paralysis_shower
    [1092] = { [10] = 4 }, -- frypan
    [1093] = { [5] = 120 }, -- smokebomb
    [1097] = { [4] = 120 }, -- paralysis_shower
    [1100] = { [12] = 90 }, -- dice_gravity
    [1102] = { [10] = 15 }, -- dice_stun
    [1103] = { [3] = 90 }, -- dice_poison
    [1104] = { [8] = 90 }, -- dice_disease
    [1105] = { [2] = 90 }, -- dice_sleep
    [1106] = { [6] = 90, [13] = 90 }, -- dice_slow
    [1110] = { [10] = 10 }, -- seismostomp
    [1111] = { [4] = 180 }, -- numbing_glare
    [1112] = { [10] = 10 }, -- seismostomp
    [1113] = { [9] = 360 }, -- tormentful_glare
    [1114] = { [10] = 10 }, -- seismostomp
    [1115] = { [2] = 30 }, -- torpid_glare
    [1116] = { [10] = 10 }, -- seismostomp
    [1117] = { [12] = 300 }, -- lead_breath
    [1118] = { [12] = 300 }, -- lead_breath
    [1127] = { [28] = 30 }, -- dynamic_implosion
    [1131] = { [136] = 120 }, -- violent_rupture
    [1132] = { [5] = 120, [6] = 120, [11] = 120, [12] = 120 }, -- oblivion_smash
    [1133] = { [5] = 120, [6] = 120, [11] = 120, [12] = 120 }, -- oblivion_smash_2
    [1136] = { [5] = 30 }, -- blindeye
    [1138] = { [2] = 135 }, -- hypnosis
    [1139] = { [145] = 10 }, -- mind_break
    [1140] = { [11] = 90 }, -- binding_wave
    [1144] = { [7] = 105 }, -- level_5_petrify
    [1146] = { [5] = 120 }, -- hecatomb_wave
    [1148] = { [10] = 15 }, -- condemnation
    [1152] = { [5] = 120 }, -- hecatomb_wave_ra
    [1155] = { [149] = 180 }, -- subsonics
    [1157] = { [146] = 240 }, -- slipstream
    [1159] = { [136] = 120, [138] = 120 }, -- broadside_barrage
    [1160] = { [140] = 120, [141] = 120 }, -- blind_side_barrage
    [1161] = { [10] = 15 }, -- damnation_dive
    [1172] = { [4] = 960 }, -- heavy_stomp
    [1173] = { [9] = 420 }, -- chaos_blade
    [1174] = { [7] = 420 }, -- petro_eyes
    [1179] = { [3] = 180 }, -- poison_breath_dragon_2
    [1192] = { [146] = 60 }, -- onslaught
    [1193] = { [149] = 120 }, -- metatron_torment
    [1196] = { [4] = 60 }, -- blade_metsu
    [1198] = { [148] = 120 }, -- randgrith
    [1199] = { [147] = 120 }, -- gate_of_tartarus
    [1218] = { [3] = 60, [31] = 30 }, -- vacuous_osculation
    [1220] = { [5] = 90, [6] = 60 }, -- auroral_drape
    [1229] = { [4] = 90 }, -- brain_spike
    [1231] = { [3] = 180 }, -- promyvion_brume
    [1232] = { [12] = 120, [13] = 90 }, -- murk
    [1243] = { [13] = 60 }, -- negative_whirl
    [1244] = { [31] = 120 }, -- stygian_vapor
    [1253] = { [10] = 4 }, -- vanity_strike
    [1258] = { [134] = 30 }, -- lamentation
    [1262] = { [31] = 120 }, -- flame_thrower
    [1263] = { [4] = 120 }, -- cryo_jet
    [1264] = { [6] = 30 }, -- turbofan
    [1265] = { [7] = 45 }, -- smoke_discharger
    [1267] = { [3] = 120 }, -- hydro_cannon
    [1276] = { [3] = 180 }, -- promyvion_brume
    [1279] = { [31] = 120 }, -- tebbad_wing
    [1284] = { [31] = 120 }, -- tebbad_wing_air
    [1285] = { [28] = 45 }, -- absolute_terror
    [1289] = { [4] = 120 }, -- gregale_wing
    [1294] = { [4] = 120 }, -- gregale_wing_air
    [1295] = { [28] = 45 }, -- absolute_terror
    [1299] = { [5] = 30 }, -- typhoon_wing
    [1305] = { [28] = 45 }, -- absolute_terror
    [1309] = { [2] = 60 }, -- cyclone_wing
    [1315] = { [28] = 45 }, -- absolute_terror
    [1317] = { [13] = 90 }, -- mucus_spread
    [1319] = { [11] = 90 }, -- epoxy_spread
    [1322] = { [10] = 10 }, -- gerjis_grip
    [1326] = { [10] = 4 }, -- final_retribution
    [1328] = { [5] = 120 }, -- ink_jet_fee
    [1329] = { [14] = 60 }, -- gala_macabre
    [1335] = { [3] = 180, [12] = 120, [31] = 60 }, -- toxic_pick
    [1337] = { [14] = 180 }, -- charm
    [1338] = { [31] = 780 }, -- infernal_pestilence
    [1339] = { [30] = 600 }, -- bane
    [1341] = { [3] = 120, [10] = 15 }, -- knife_edge_circle
    [1347] = { [10] = 4 }, -- dual_strike
    [1349] = { [12] = 45 }, -- mantle_pierce
    [1350] = { [5] = 60 }, -- ink_cloud
    [1353] = { [149] = 75 }, -- aerial_collision
    [1355] = { [31] = 120 }, -- spine_lash
    [1356] = { [6] = 120 }, -- voiceless_storm
    [1357] = { [11] = 60, [12] = 120 }, -- tidal_dive
    [1359] = { [15] = 30 }, -- chthonian_ray
    [1360] = { [15] = 30 }, -- apocalyptic_ray
    [1365] = { [4] = 60 }, -- tail_thrust
    [1366] = { [10] = 10 }, -- temporal_shift
    [1369] = { [3] = 120 }, -- ichor_stream
    [1370] = { [3] = 180 }, -- vitriolic_barrage
    [1371] = { [11] = 90 }, -- primal_drill
    [1372] = { [12] = 120 }, -- concussive_oscillation
    [1373] = { [10] = 5 }, -- ion_shower
    [1375] = { [133] = 60 }, -- asthenic_fog
    [1376] = { [14] = 25 }, -- luminous_drape
    [1379] = { [6] = 120 }, -- auroral_wind
    [1380] = { [10] = 10, [149] = 60 }, -- impact_stream
    [1383] = { [4] = 60 }, -- glacier_splitter
    [1384] = { [3] = 180 }, -- disseverment
    [1385] = { [31] = 60 }, -- biotic_boomerang
    [1386] = { [7] = 60 }, -- medusa_javelin
    [1392] = { [5] = 60 }, -- amatsu_yukiarashi
    [1393] = { [6] = 60 }, -- amatsu_tsukioboro
    [1394] = { [4] = 60 }, -- amatsu_hanaikusa
    [1406] = { [5] = 30 }, -- typhoon_wing
    [1412] = { [28] = 45 }, -- absolute_terror
    [1431] = { [10] = 7 }, -- shield_bash_1
    [1432] = { [10] = 7 }, -- weapon_bash
    [1441] = { [156] = 15 }, -- actinic_burst
    [1445] = { [10] = 15 }, -- damnation_dive
    [1448] = { [5] = 30, [6] = 30 }, -- efflorescent_foetor
    [1449] = { [2] = 60 }, -- stupor_spores
    [1452] = { [11] = 60 }, -- axial_bloom
    [1465] = { [7] = 60 }, -- optic_induration
    [1466] = { [10] = 4 }, -- static_filament
    [1467] = { [3] = 180 }, -- decayed_filament
    [1468] = { [31] = 60 }, -- reactor_overheat
    [1469] = { [6] = 60 }, -- reactor_overload
    [1491] = { [28] = 30 }, -- chains_of_apathy
    [1492] = { [28] = 30 }, -- chains_of_arrogance
    [1493] = { [28] = 30 }, -- chains_of_cowardice
    [1494] = { [28] = 30 }, -- chains_of_rage
    [1495] = { [28] = 30 }, -- chains_of_envy
    [1496] = { [9] = 45 }, -- malevolent_blessing
    [1497] = { [31] = 120 }, -- pestilent_penance
    [1499] = { [10] = 10 }, -- infernal_deliverance
    [1500] = { [9] = 45 }, -- malevolent_blessing
    [1501] = { [31] = 120 }, -- pestilent_penance
    [1503] = { [10] = 10 }, -- infernal_deliverance
    [1506] = { [16] = 75 }, -- winds_of_oblivion
    [1507] = { [6] = 75 }, -- seal_of_quiescence
    [1521] = { [12] = 45 }, -- armor_buster
    [1524] = { [28] = 10 }, -- dissipation
    [1542] = { [11] = 60 }, -- trample
    [1543] = { [5] = 60 }, -- tempest_wing
    [1547] = { [5] = 60, [7] = 15 }, -- impulsion
    [1548] = { [28] = 45 }, -- absolute_terror
    [1563] = { [6] = 90 }, -- cold_stare_dynamis
    [1573] = { [4] = 120 }, -- palsynyxis
    [1575] = { [11] = 90 }, -- suctorial_tentacle
    [1580] = { [10] = 15 }, -- damnation_dive_nm
    [1587] = { [3] = 90 }, -- leaf_dagger
    [1589] = { [136] = 180 }, -- bubble_shower_dynamis
    [1594] = { [3] = 180 }, -- toxic_spit
    [1596] = { [10] = 10 }, -- numbing_noise
    [1604] = { [3] = 60 }, -- miasmic_breath
    [1605] = { [3] = 60 }, -- miasmic_breath
    [1613] = { [13] = 120 }, -- gloeosuccus_dynamis
    [1615] = { [2] = 45 }, -- soporific_dynamis
    [1616] = { [4] = 120 }, -- palsy_pollen_dynamis
    [1617] = { [10] = 4 }, -- blow
    [1620] = { [3] = 180 }, -- mephitic_spore
    [1623] = { [3] = 120 }, -- venom_dynamis
    [1629] = { [145] = 60 }, -- riddle
    [1630] = { [5] = 180 }, -- great_sandstorm
    [1631] = { [130] = 60 }, -- great_whirlwind_dynamis
    [1632] = { [4] = 30, [6] = 30 }, -- choke_breath
    [1633] = { [13] = 180 }, -- sheep_bleat
    [1634] = { [2] = 30 }, -- sheep_song_dynamis
    [1638] = { [10] = 15 }, -- lightning_roar_dynamis
    [1639] = { [12] = 120 }, -- impact_roar_dynamis
    [1642] = { [6] = 90, [12] = 30 }, -- whirl_of_rage_dynamis
    [1650] = { [11] = 240 }, -- ice_break
    [1651] = { [10] = 20 }, -- thunder_break
    [1653] = { [31] = 120 }, -- crystal_weapon_fire_dynamis
    [1654] = { [7] = 30 }, -- crystal_weapon_stone_dynamis
    [1655] = { [3] = 180 }, -- crystal_weapon_water_dynamis
    [1656] = { [12] = 90 }, -- crystal_weapon_wind_dynamis
    [1657] = { [5] = 90 }, -- blind_vortex_dynamis
    [1659] = { [10] = 4 }, -- dread_dive
    [1662] = { [148] = 180 }, -- ultrasonics_dynamis
    [1664] = { [149] = 90 }, -- subsonics_dynamis
    [1666] = { [147] = 90 }, -- sonic_boom_dynamis
    [1668] = { [146] = 90 }, -- slipstream_dynamis
    [1671] = { [5] = 120 }, -- ink_jet_dynamis
    [1675] = { [136] = 180 }, -- maelstrom_dynamis
    [1676] = { [138] = 180 }, -- whirlwind_dynamis
    [1677] = { [4] = 90 }, -- roar_dynamis
    [1680] = { [10] = 8 }, -- predatory_glare_dynamis
    [1684] = { [8] = 180 }, -- foul_breath_dynamis
    [1685] = { [4] = 180 }, -- frost_breath_dynamis
    [1686] = { [10] = 15 }, -- thunderbolt_dynamis
    [1688] = { [10] = 5 }, -- scythe_tail_dynamis
    [1691] = { [13] = 90 }, -- filamented_hold_dynamis
    [1694] = { [6] = 90, [31] = 75 }, -- vile_belch
    [1695] = { [2] = 240 }, -- hypnic_lamp
    [1697] = { [13] = 60 }, -- seaspray
    [1702] = { [14] = 30 }, -- wisecrack
    [1709] = { [16] = 60 }, -- abrasive_tantara
    [1710] = { [6] = 30 }, -- deafening_tantara
    [1713] = { [2] = 120 }, -- yawn
    [1714] = { [10] = 4 }, -- wing_slap
    [1716] = { [4] = 120 }, -- frigid_shuffle
    [1721] = { [156] = 20 }, -- obfuscate
    [1725] = { [16] = 60 }, -- kibosh
    [1727] = { [5] = 150 }, -- sandspray
    [1728] = { [28] = 10 }, -- faze
    [1730] = { [149] = 120, [167] = 120 }, -- deadeye
    [1743] = { [7] = 45 }, -- rock_smash
    [1745] = { [149] = 30, [167] = 30 }, -- enervation
    [1756] = { [4] = 120 }, -- dukkeripen_para
    [1758] = { [10] = 4 }, -- tail_slap
    [1759] = { [16] = 90 }, -- hypnotic_sway
    [1762] = { [14] = 45 }, -- belly_dance
    [1769] = { [4] = 120 }, -- dukkeripen_para
    [1771] = { [10] = 4 }, -- tail_slap
    [1780] = { [10] = 45 }, -- leaping_cleave
    [1788] = { [4] = 120 }, -- ululation
    [1790] = { [128] = 60 }, -- gates_of_hades
    [1800] = { [3] = 60, [13] = 120, [31] = 60 }, -- miasma
    [1802] = { [7] = 60 }, -- sledgehammer
    [1804] = { [16] = 60 }, -- haymaker
    [1807] = { [3] = 120, [4] = 120, [5] = 120, [6] = 120, [11] = 120, [13] = 120, [31] = 120 }, -- pleiades_ray
    [1808] = { [7] = 25 }, -- petrifaction
    [1810] = { [10] = 4 }, -- tail_slap
    [1812] = { [11] = 60 }, -- pinning_shot
    [1813] = { [7] = 120 }, -- calcifying_deluge
    [1814] = { [7] = 180 }, -- gorgon_dance
    [1816] = { [128] = 60 }, -- vitriolic_spray
    [1817] = { [5] = 150 }, -- thermal_pulse
    [1820] = { [128] = 60 }, -- vitriolic_shower
    [1822] = { [167] = 120 }, -- boiling_point
    [1828] = { [31] = 60 }, -- pyric_blast
    [1830] = { [4] = 60 }, -- polar_blast
    [1832] = { [12] = 60 }, -- barofield
    [1836] = { [3] = 60, [9] = 420 }, -- nerve_gas
    [1837] = { [4] = 90 }, -- feeble_bleat
    [1856] = { [7] = 45 }, -- omega_javelin
    [1896] = { [7] = 45 }, -- rock_smash
    [1898] = { [149] = 30, [167] = 30 }, -- enervation
    [1904] = { [12] = 180 }, -- somnolence
    [1908] = { [2] = 90 }, -- nightmare
    [1936] = { [10] = 4 }, -- shibaraku
    [1944] = { [10] = 7 }, -- shield_bash
    [1947] = { [156] = 15 }, -- flashbulb
    [1954] = { [134] = 30 }, -- erosion_dust
    [1957] = { [14] = 60 }, -- frog_song
    [1959] = { [6] = 60 }, -- water_bomb
    [1962] = { [14] = 60 }, -- frog_chorus
    [1963] = { [4] = 75 }, -- mind_blast
    [1967] = { [5] = 120, [135] = 120 }, -- tribulation
    [1968] = { [9] = 300 }, -- immortal_anathema
    [1978] = { [4] = 90, [6] = 90, [31] = 75 }, -- abominable_belch
    [1998] = { [3] = 45 }, -- hane_fubuki
    [1999] = { [10] = 4 }, -- hiden_sokyaku
    [2001] = { [10] = 4 }, -- happobarai
    [2003] = { [16] = 60 }, -- grating_tantara
    [2004] = { [6] = 60 }, -- stifling_tantara
    [2015] = { [2] = 60 }, -- light_shot
    [2023] = { [10] = 10 }, -- thunderstrike
    [2024] = { [149] = 100 }, -- tourbillion
    [2025] = { [28] = 10 }, -- dreadstorm
    [2026] = { [7] = 60 }, -- fossilizing_breath
    [2027] = { [31] = 60, [135] = 60 }, -- plague_swipe
    [2028] = { [4] = 60, [10] = 10 }, -- fulmination
    [2032] = { [11] = 30 }, -- roller_chain
    [2033] = { [6] = 60, [11] = 60, [16] = 60 }, -- choke_chain
    [2038] = { [12] = 60 }, -- artificial_gravity
    [2043] = { [12] = 60 }, -- artificial_gravity_3
    [2046] = { [12] = 60 }, -- artificial_gravity_2
    [2049] = { [12] = 60 }, -- artificial_gravity_1
    [2055] = { [11] = 30 }, -- inertia_stream
    [2056] = { [4] = 180 }, -- discharge
    [2060] = { [14] = 60 }, -- brainjack
    [2066] = { [10] = 4 }, -- daze
    [2067] = { [148] = 30 }, -- knockout
    [2083] = { [11] = 60 }, -- drop_hammer
    [2101] = { [147] = 150 }, -- demoralizing_roar
    [2104] = { [4] = 90 }, -- crippling_slam
    [2110] = { [10] = 4 }, -- wings_of_gehenna
    [2111] = { [15] = 30 }, -- eternal_damnation
    [2112] = { [14] = 60 }, -- nocturnal_servitude
    [2113] = { [10] = 4 }, -- hellsnap
    [2114] = { [12] = 60 }, -- hellclap
    [2116] = { [4] = 60, [9] = 60 }, -- necrobane
    [2117] = { [9] = 60 }, -- necropurge
    [2118] = { [146] = 60, [147] = 60, [149] = 60 }, -- bilgestorm
    [2119] = { [28] = 15 }, -- thundris_shriek
    [2128] = { [11] = 240 }, -- ice_break_2128
    [2129] = { [10] = 4 }, -- thunder_break_2129
    [2141] = { [167] = 60 }, -- radiant_sacrament
    [2146] = { [28] = 30 }, -- void_of_repentance
    [2153] = { [11] = 120 }, -- regurgitation
    [2154] = { [31] = 60 }, -- delta_thrust
    [2155] = { [4] = 120 }, -- torpefying_charge
    [2163] = { [149] = 60 }, -- seedspray
    [2164] = { [16] = 60 }, -- viscid_emission
    [2165] = { [146] = 150, [174] = 150 }, -- rotten_stench
    [2166] = { [2] = 30 }, -- floral_bouquet
    [2170] = { [10] = 4, [149] = 120 }, -- fevered_pitch
    [2178] = { [10] = 4 }, -- sudden_lunge
    [2179] = { [147] = 120 }, -- noisome_powder
    [2180] = { [16] = 60 }, -- nepenthean_hum
    [2181] = { [146] = 60 }, -- spiral_spin
    [2183] = { [12] = 45, [177] = 45 }, -- fuscous_ooze
    [2184] = { [135] = 120, [144] = 120 }, -- purulent_ooze
    [2185] = { [147] = 120, [149] = 120 }, -- corrosive_ooze
    [2188] = { [13] = 120, [31] = 120 }, -- slaverous_gale
    [2189] = { [5] = 180, [6] = 180 }, -- aeolian_void
    [2193] = { [11] = 120 }, -- zephyr_arrow
    [2194] = { [11] = 120, [16] = 120 }, -- lethe_arrows
    [2195] = { [2] = 20 }, -- spring_breeze
    [2198] = { [10] = 2 }, -- winter_breeze
    [2200] = { [29] = 60 }, -- cyclonic_torrent
    [2207] = { [16] = 60 }, -- disorienting_waul
    [2219] = { [135] = 60 }, -- dark_wave
    [2329] = { [11] = 15 }, -- di_horn_attack
    [2330] = { [12] = 15 }, -- di_bite_attack
    [2334] = { [6] = 90 }, -- wrath_of_zeus
    [2335] = { [16] = 210 }, -- lightning_spear
    [2338] = { [10] = 5 }, -- rampant_stance
    [2351] = { [5] = 60, [6] = 60 }, -- tear_grenade
    [2352] = { [12] = 60 }, -- sticky_grenade
    [2360] = { [12] = 120 }, -- wind_shear_znm
    [2410] = { [1] = 90 }, -- demonic_flower
    [2411] = { [11] = 30 }, -- phantasmal_dance
    [2412] = { [9] = 60, [31] = 60 }, -- thunderous_yowl
    [2413] = { [16] = 60, [135] = 60 }, -- feather_maelstrom
    [2422] = { [12] = 60 }, -- dark_mist
    [2424] = { [28] = 30 }, -- terror_eye
    [2426] = { [9] = 300 }, -- shadow_burst
    [2427] = { [16] = 60 }, -- tail_lash
    [2430] = { [144] = 300, [145] = 300 }, -- warped_wail
    [2432] = { [6] = 120 }, -- storm_wing
    [2435] = { [149] = 90 }, -- severing_fang
    [2438] = { [28] = 30 }, -- frozen_mist
    [2549] = { [3] = 90 }, -- fluid_toss_claret
    [2551] = { [13] = 90 }, -- mucus_spread
    [2552] = { [11] = 90 }, -- epoxy_spread
    [2562] = { [167] = 120 }, -- acrid_stream
    [2563] = { [129] = 120, [136] = 60, [137] = 60, [138] = 60, [139] = 60, [140] = 60, [141] = 60, [142] = 60 }, -- rime_spray
    [2564] = { [128] = 120 }, -- blazing_bound
    [2578] = { [20] = 30 }, -- colossal_slam
    [2607] = { [13] = 120, [31] = 60 }, -- agaricus
    [2629] = { [149] = 60, [167] = 60 }, -- benthic_typhoon
    [2701] = { [128] = 60 }, -- acheron_flame
    [2770] = { [31] = 180, [149] = 180, [167] = 180 }, -- booming_bombination
    [2814] = { [2] = 120 }, -- yawn
    [2815] = { [10] = 4 }, -- wing_slap
    [2817] = { [4] = 120 }, -- frigid_shuffle
    [2823] = { [149] = 180 }, -- rhinowrecker
    [2828] = { [28] = 15 }, -- jettatura
    [2891] = { [10] = 10 }, -- grapeshot
    [2892] = { [128] = 20 }, -- pirate_pummel
    [2893] = { [149] = 60, [167] = 60 }, -- powder_keg
    [2894] = { [11] = 20 }, -- walk_the_plank
    [2920] = { [10] = 10 }, -- yztarg_skillattack_02
    [2921] = { [149] = 60 }, -- yztarg_skillattack_03
    [2922] = { [28] = 30 }, -- soulshattering_roar
    [2923] = { [7] = 30 }, -- calcifying_claw
    [2924] = { [149] = 60, [167] = 60 }, -- divesting_stampede
    [2925] = { [12] = 30, [144] = 60 }, -- bonebreaking_barrage
    [2952] = { [4] = 180, [5] = 180, [6] = 180 }, -- blackout
    [2953] = { [128] = 90 }, -- smouldering_swarm
    [3189] = { [10] = 4 }, -- king_cobra_clamp
    [3193] = { [10] = 4 }, -- royal_bash
    [3196] = { [10] = 15 }, -- abyssal_strike
    [3198] = { [10] = 10 }, -- grapeshot
    [3199] = { [128] = 20 }, -- pirate_pummel
    [3200] = { [149] = 60, [167] = 60 }, -- powder_keg
    [3201] = { [11] = 20 }, -- walk_the_plank
    [3202] = { [156] = 15 }, -- uriel_blade
    [3215] = { [167] = 60 }, -- peacebreaker
    [3243] = { [10] = 10 }, -- imperial_authority
    [3245] = { [6] = 15 }, -- shield_subverter
    [3256] = { [3] = 45 }, -- hane_fubuki
    [3257] = { [10] = 4 }, -- shibaraku
    [3259] = { [10] = 4 }, -- happobarai
    [3351] = { [138] = 120 }, -- wild_oats
    [3355] = { [10] = 4 }, -- blow
    [3357] = { [6] = 90 }, -- antiphase
    [3358] = { [4] = 180 }, -- blank_gaze
    [3420] = { [5] = 60 }, -- amatsu_yukiarashi
    [3421] = { [6] = 60 }, -- amatsu_tsukioboro
    [3422] = { [4] = 60 }, -- amatsu_hanaikusa
    [3423] = { [3] = 90 }, -- wasp_sting
    [3437] = { [4] = 60 }, -- tachi_kasha
    [3439] = { [5] = 30 }, -- hurricane_wing
    [3466] = { [4] = 60 }, -- paralyzing_microtube
    [3467] = { [6] = 60 }, -- silencing_microtube
    [3468] = { [11] = 60 }, -- binding_microtube
    [3472] = { [11] = 30, [28] = 9 }, -- vortex
    [3473] = { [6] = 30 }, -- stellar_burst
    [3491] = { [10] = 10 }, -- grapeshot
    [3492] = { [128] = 20 }, -- pirate_pummel
    [3493] = { [149] = 60, [167] = 60 }, -- powder_keg
    [3494] = { [11] = 20 }, -- walk_the_plank
    [3506] = { [128] = 60 }, -- hellfire_arrow
    [3511] = { [29] = 60 }, -- lunatic_voice
    [3513] = { [14] = 30 }, -- entice
    [3625] = { [6] = 60 }, -- silence_seal
    [3626] = { [9] = 180 }, -- envoutement
    [3653] = { [16] = 30 }, -- tartaric_sigil
    [3655] = { [156] = 60 }, -- alabaster_burst
    [3657] = { [10] = 5 }, -- fulminous_fury
    [3706] = { [10] = 4 }, -- cross_reaver
    [3712] = { [6] = 60 }, -- dominion_slash
    [3714] = { [10] = 6 }, -- shield_strike
    [3717] = { [2] = 60 }, -- havoc_spiral
    [3720] = { [3] = 60, [4] = 60, [7] = 30 }, -- amon_drive
    [3721] = { [6] = 120 }, -- guillotine
    [3722] = { [5] = 60 }, -- tachi_yukikaze
    [3723] = { [6] = 45 }, -- tachi_gekko
    [3724] = { [11] = 30 }, -- dragonfall
    [3725] = { [4] = 60 }, -- tachi_kasha
    [3841] = { [5] = 120 }, -- dust_cloud_jugpet
    [3844] = { [2] = 60 }, -- dream_flower_jugpet
    [3845] = { [138] = 120 }, -- wild_oats_jugpet
    [3846] = { [3] = 90 }, -- leaf_dagger_jugpet
    [3847] = { [141] = 180 }, -- scream_jugpet
    [3848] = { [4] = 120 }, -- roar_jugpet
    [3851] = { [10] = 4 }, -- tail_blow_jugpet
    [3854] = { [6] = 30 }, -- brain_crush_jugpet
    [3855] = { [148] = 180 }, -- infrasonics_jugpet
    [3860] = { [2] = 45 }, -- sheep_song_jugpet
    [3861] = { [136] = 180 }, -- bubble_shower_jugpet
    [3869] = { [4] = 180 }, -- spore_jugpet
    [3870] = { [3] = 60 }, -- queasyshroom_jugpet
    [3871] = { [4] = 180 }, -- numbshroom_jugpet
    [3872] = { [8] = 720 }, -- shakeshroom_jugpet
    [3873] = { [6] = 60 }, -- silence_gas_jugpet
    [3874] = { [5] = 90 }, -- dark_spore_jugpet
    [3879] = { [136] = 540 }, -- spoil_jugpet
    [3881] = { [3] = 60 }, -- venom_jugpet
    [3882] = { [5] = 90 }, -- sandblast_jugpet
    [3883] = { [11] = 60 }, -- sandpit_jugpet
    [3884] = { [3] = 120 }, -- venom_spray_jugpet
    [3886] = { [2] = 30 }, -- soporific_jugpet
    [3888] = { [4] = 60 }, -- palsy_pollen_jugpet
    [3890] = { [10] = 10 }, -- numbing_noise_jugpet
    [3893] = { [3] = 180 }, -- toxic_spit_jugpet
    [3898] = { [6] = 60 }, -- chaotic_eye_jugpet
    [3899] = { [4] = 60 }, -- blaster_jugpet
    [3900] = { [10] = 4 }, -- suction_jugpet
    [3902] = { [4] = 120 }, -- snow_cloud_jugpet
    [3904] = { [10] = 4 }, -- sudden_lunge_jugpet
    [3905] = { [146] = 60 }, -- spiral_spin_jugpet
    [3906] = { [147] = 120 }, -- noisome_powder_jugpet
    [3907] = { [147] = 120 }, -- acid_mist_jugpet
    [3909] = { [10] = 4 }, -- scythe_tail_jugpet
    [3911] = { [13] = 180 }, -- chomp_rush_jugpet
    [3913] = { [135] = 120, [144] = 120 }, -- purulent_ooze_jugpet
    [3914] = { [147] = 120, [149] = 120 }, -- corrosive_ooze_jugpet
    [3916] = { [28] = 15 }, -- jettatura_jugpet
    [3917] = { [4] = 30, [6] = 30 }, -- choke_breath_jugpet
    [3919] = { [149] = 180 }, -- tortoise_stomp_jugpet
    [3922] = { [10] = 4 }, -- wing_slap_jugpet
    [3924] = { [13] = 120 }, -- intimidate_jugpet
    [3943] = { [3] = 60 }, -- acid_spray_jugpet
    [3960] = { [10] = 8 }, -- predatory_glare_jugpet
    [3968] = { [31] = 60, [128] = 60 }, -- fire_meeble_warble
    [3969] = { [4] = 60, [129] = 60 }, -- blizzard_meeble_warble
    [3970] = { [10] = 15, [132] = 60 }, -- thunder_meeble_warble
    [3971] = { [7] = 60, [131] = 60 }, -- stone_meeble_warble
    [3972] = { [3] = 60, [133] = 60 }, -- water_meeble_warble
    [3973] = { [6] = 60, [130] = 60 }, -- aero_meeble_warble
    [3974] = { [149] = 60 }, -- thrashing_assault
    [3975] = { [144] = 60, [189] = 60 }, -- drill_claw
};
