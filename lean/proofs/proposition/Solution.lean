import Target
import SpiralCombine
import SpiralTableGroup00
import SpiralTableGroup01
import SpiralTableGroup02
import SpiralTableGroup03
import SpiralTableGroup04
import SpiralTableGroup05
import SpiralTableGroup06
import SpiralTableGroup07
import SpiralTableGroup08
import SpiralTableGroup09
import SpiralGroup00
import SpiralGroup01
import SpiralGroup02
import SpiralGroup03
import SpiralGroup04
import SpiralGroup05
import SpiralGroup06
import SpiralGroup07
import SpiralGroup08
import SpiralGroup09
import SpiralGroup10
import SpiralGroup11
import SpiralGroup12
import SpiralGroup13
import SpiralGroup14
import SpiralGroup15

theorem all_spiral_blocks : ∀ b < 160, ∀ u < 10, chunkCheck b u := by
  intro b hb
  interval_cases b
  · exact spiralBlock_000
  · exact spiralBlock_001
  · exact spiralBlock_002
  · exact spiralBlock_003
  · exact spiralBlock_004
  · exact spiralBlock_005
  · exact spiralBlock_006
  · exact spiralBlock_007
  · exact spiralBlock_008
  · exact spiralBlock_009
  · exact spiralBlock_010
  · exact spiralBlock_011
  · exact spiralBlock_012
  · exact spiralBlock_013
  · exact spiralBlock_014
  · exact spiralBlock_015
  · exact spiralBlock_016
  · exact spiralBlock_017
  · exact spiralBlock_018
  · exact spiralBlock_019
  · exact spiralBlock_020
  · exact spiralBlock_021
  · exact spiralBlock_022
  · exact spiralBlock_023
  · exact spiralBlock_024
  · exact spiralBlock_025
  · exact spiralBlock_026
  · exact spiralBlock_027
  · exact spiralBlock_028
  · exact spiralBlock_029
  · exact spiralBlock_030
  · exact spiralBlock_031
  · exact spiralBlock_032
  · exact spiralBlock_033
  · exact spiralBlock_034
  · exact spiralBlock_035
  · exact spiralBlock_036
  · exact spiralBlock_037
  · exact spiralBlock_038
  · exact spiralBlock_039
  · exact spiralBlock_040
  · exact spiralBlock_041
  · exact spiralBlock_042
  · exact spiralBlock_043
  · exact spiralBlock_044
  · exact spiralBlock_045
  · exact spiralBlock_046
  · exact spiralBlock_047
  · exact spiralBlock_048
  · exact spiralBlock_049
  · exact spiralBlock_050
  · exact spiralBlock_051
  · exact spiralBlock_052
  · exact spiralBlock_053
  · exact spiralBlock_054
  · exact spiralBlock_055
  · exact spiralBlock_056
  · exact spiralBlock_057
  · exact spiralBlock_058
  · exact spiralBlock_059
  · exact spiralBlock_060
  · exact spiralBlock_061
  · exact spiralBlock_062
  · exact spiralBlock_063
  · exact spiralBlock_064
  · exact spiralBlock_065
  · exact spiralBlock_066
  · exact spiralBlock_067
  · exact spiralBlock_068
  · exact spiralBlock_069
  · exact spiralBlock_070
  · exact spiralBlock_071
  · exact spiralBlock_072
  · exact spiralBlock_073
  · exact spiralBlock_074
  · exact spiralBlock_075
  · exact spiralBlock_076
  · exact spiralBlock_077
  · exact spiralBlock_078
  · exact spiralBlock_079
  · exact spiralBlock_080
  · exact spiralBlock_081
  · exact spiralBlock_082
  · exact spiralBlock_083
  · exact spiralBlock_084
  · exact spiralBlock_085
  · exact spiralBlock_086
  · exact spiralBlock_087
  · exact spiralBlock_088
  · exact spiralBlock_089
  · exact spiralBlock_090
  · exact spiralBlock_091
  · exact spiralBlock_092
  · exact spiralBlock_093
  · exact spiralBlock_094
  · exact spiralBlock_095
  · exact spiralBlock_096
  · exact spiralBlock_097
  · exact spiralBlock_098
  · exact spiralBlock_099
  · exact spiralBlock_100
  · exact spiralBlock_101
  · exact spiralBlock_102
  · exact spiralBlock_103
  · exact spiralBlock_104
  · exact spiralBlock_105
  · exact spiralBlock_106
  · exact spiralBlock_107
  · exact spiralBlock_108
  · exact spiralBlock_109
  · exact spiralBlock_110
  · exact spiralBlock_111
  · exact spiralBlock_112
  · exact spiralBlock_113
  · exact spiralBlock_114
  · exact spiralBlock_115
  · exact spiralBlock_116
  · exact spiralBlock_117
  · exact spiralBlock_118
  · exact spiralBlock_119
  · exact spiralBlock_120
  · exact spiralBlock_121
  · exact spiralBlock_122
  · exact spiralBlock_123
  · exact spiralBlock_124
  · exact spiralBlock_125
  · exact spiralBlock_126
  · exact spiralBlock_127
  · exact spiralBlock_128
  · exact spiralBlock_129
  · exact spiralBlock_130
  · exact spiralBlock_131
  · exact spiralBlock_132
  · exact spiralBlock_133
  · exact spiralBlock_134
  · exact spiralBlock_135
  · exact spiralBlock_136
  · exact spiralBlock_137
  · exact spiralBlock_138
  · exact spiralBlock_139
  · exact spiralBlock_140
  · exact spiralBlock_141
  · exact spiralBlock_142
  · exact spiralBlock_143
  · exact spiralBlock_144
  · exact spiralBlock_145
  · exact spiralBlock_146
  · exact spiralBlock_147
  · exact spiralBlock_148
  · exact spiralBlock_149
  · exact spiralBlock_150
  · exact spiralBlock_151
  · exact spiralBlock_152
  · exact spiralBlock_153
  · exact spiralBlock_154
  · exact spiralBlock_155
  · exact spiralBlock_156
  · exact spiralBlock_157
  · exact spiralBlock_158
  · exact spiralBlock_159

theorem all_spiral_endpoints : ∀ b < 160, intermediateState b 10 = checkpoint (b+1) := by
  intro b hb
  interval_cases b
  · exact spiralEndpoint_000
  · exact spiralEndpoint_001
  · exact spiralEndpoint_002
  · exact spiralEndpoint_003
  · exact spiralEndpoint_004
  · exact spiralEndpoint_005
  · exact spiralEndpoint_006
  · exact spiralEndpoint_007
  · exact spiralEndpoint_008
  · exact spiralEndpoint_009
  · exact spiralEndpoint_010
  · exact spiralEndpoint_011
  · exact spiralEndpoint_012
  · exact spiralEndpoint_013
  · exact spiralEndpoint_014
  · exact spiralEndpoint_015
  · exact spiralEndpoint_016
  · exact spiralEndpoint_017
  · exact spiralEndpoint_018
  · exact spiralEndpoint_019
  · exact spiralEndpoint_020
  · exact spiralEndpoint_021
  · exact spiralEndpoint_022
  · exact spiralEndpoint_023
  · exact spiralEndpoint_024
  · exact spiralEndpoint_025
  · exact spiralEndpoint_026
  · exact spiralEndpoint_027
  · exact spiralEndpoint_028
  · exact spiralEndpoint_029
  · exact spiralEndpoint_030
  · exact spiralEndpoint_031
  · exact spiralEndpoint_032
  · exact spiralEndpoint_033
  · exact spiralEndpoint_034
  · exact spiralEndpoint_035
  · exact spiralEndpoint_036
  · exact spiralEndpoint_037
  · exact spiralEndpoint_038
  · exact spiralEndpoint_039
  · exact spiralEndpoint_040
  · exact spiralEndpoint_041
  · exact spiralEndpoint_042
  · exact spiralEndpoint_043
  · exact spiralEndpoint_044
  · exact spiralEndpoint_045
  · exact spiralEndpoint_046
  · exact spiralEndpoint_047
  · exact spiralEndpoint_048
  · exact spiralEndpoint_049
  · exact spiralEndpoint_050
  · exact spiralEndpoint_051
  · exact spiralEndpoint_052
  · exact spiralEndpoint_053
  · exact spiralEndpoint_054
  · exact spiralEndpoint_055
  · exact spiralEndpoint_056
  · exact spiralEndpoint_057
  · exact spiralEndpoint_058
  · exact spiralEndpoint_059
  · exact spiralEndpoint_060
  · exact spiralEndpoint_061
  · exact spiralEndpoint_062
  · exact spiralEndpoint_063
  · exact spiralEndpoint_064
  · exact spiralEndpoint_065
  · exact spiralEndpoint_066
  · exact spiralEndpoint_067
  · exact spiralEndpoint_068
  · exact spiralEndpoint_069
  · exact spiralEndpoint_070
  · exact spiralEndpoint_071
  · exact spiralEndpoint_072
  · exact spiralEndpoint_073
  · exact spiralEndpoint_074
  · exact spiralEndpoint_075
  · exact spiralEndpoint_076
  · exact spiralEndpoint_077
  · exact spiralEndpoint_078
  · exact spiralEndpoint_079
  · exact spiralEndpoint_080
  · exact spiralEndpoint_081
  · exact spiralEndpoint_082
  · exact spiralEndpoint_083
  · exact spiralEndpoint_084
  · exact spiralEndpoint_085
  · exact spiralEndpoint_086
  · exact spiralEndpoint_087
  · exact spiralEndpoint_088
  · exact spiralEndpoint_089
  · exact spiralEndpoint_090
  · exact spiralEndpoint_091
  · exact spiralEndpoint_092
  · exact spiralEndpoint_093
  · exact spiralEndpoint_094
  · exact spiralEndpoint_095
  · exact spiralEndpoint_096
  · exact spiralEndpoint_097
  · exact spiralEndpoint_098
  · exact spiralEndpoint_099
  · exact spiralEndpoint_100
  · exact spiralEndpoint_101
  · exact spiralEndpoint_102
  · exact spiralEndpoint_103
  · exact spiralEndpoint_104
  · exact spiralEndpoint_105
  · exact spiralEndpoint_106
  · exact spiralEndpoint_107
  · exact spiralEndpoint_108
  · exact spiralEndpoint_109
  · exact spiralEndpoint_110
  · exact spiralEndpoint_111
  · exact spiralEndpoint_112
  · exact spiralEndpoint_113
  · exact spiralEndpoint_114
  · exact spiralEndpoint_115
  · exact spiralEndpoint_116
  · exact spiralEndpoint_117
  · exact spiralEndpoint_118
  · exact spiralEndpoint_119
  · exact spiralEndpoint_120
  · exact spiralEndpoint_121
  · exact spiralEndpoint_122
  · exact spiralEndpoint_123
  · exact spiralEndpoint_124
  · exact spiralEndpoint_125
  · exact spiralEndpoint_126
  · exact spiralEndpoint_127
  · exact spiralEndpoint_128
  · exact spiralEndpoint_129
  · exact spiralEndpoint_130
  · exact spiralEndpoint_131
  · exact spiralEndpoint_132
  · exact spiralEndpoint_133
  · exact spiralEndpoint_134
  · exact spiralEndpoint_135
  · exact spiralEndpoint_136
  · exact spiralEndpoint_137
  · exact spiralEndpoint_138
  · exact spiralEndpoint_139
  · exact spiralEndpoint_140
  · exact spiralEndpoint_141
  · exact spiralEndpoint_142
  · exact spiralEndpoint_143
  · exact spiralEndpoint_144
  · exact spiralEndpoint_145
  · exact spiralEndpoint_146
  · exact spiralEndpoint_147
  · exact spiralEndpoint_148
  · exact spiralEndpoint_149
  · exact spiralEndpoint_150
  · exact spiralEndpoint_151
  · exact spiralEndpoint_152
  · exact spiralEndpoint_153
  · exact spiralEndpoint_154
  · exact spiralEndpoint_155
  · exact spiralEndpoint_156
  · exact spiralEndpoint_157
  · exact spiralEndpoint_158
  · exact spiralEndpoint_159

theorem all_table_blocks : ∀ b < 100, rowCheck b := by
  intro b hb
  interval_cases b
  · exact spiralTable_00
  · exact spiralTable_01
  · exact spiralTable_02
  · exact spiralTable_03
  · exact spiralTable_04
  · exact spiralTable_05
  · exact spiralTable_06
  · exact spiralTable_07
  · exact spiralTable_08
  · exact spiralTable_09
  · exact spiralTable_10
  · exact spiralTable_11
  · exact spiralTable_12
  · exact spiralTable_13
  · exact spiralTable_14
  · exact spiralTable_15
  · exact spiralTable_16
  · exact spiralTable_17
  · exact spiralTable_18
  · exact spiralTable_19
  · exact spiralTable_20
  · exact spiralTable_21
  · exact spiralTable_22
  · exact spiralTable_23
  · exact spiralTable_24
  · exact spiralTable_25
  · exact spiralTable_26
  · exact spiralTable_27
  · exact spiralTable_28
  · exact spiralTable_29
  · exact spiralTable_30
  · exact spiralTable_31
  · exact spiralTable_32
  · exact spiralTable_33
  · exact spiralTable_34
  · exact spiralTable_35
  · exact spiralTable_36
  · exact spiralTable_37
  · exact spiralTable_38
  · exact spiralTable_39
  · exact spiralTable_40
  · exact spiralTable_41
  · exact spiralTable_42
  · exact spiralTable_43
  · exact spiralTable_44
  · exact spiralTable_45
  · exact spiralTable_46
  · exact spiralTable_47
  · exact spiralTable_48
  · exact spiralTable_49
  · exact spiralTable_50
  · exact spiralTable_51
  · exact spiralTable_52
  · exact spiralTable_53
  · exact spiralTable_54
  · exact spiralTable_55
  · exact spiralTable_56
  · exact spiralTable_57
  · exact spiralTable_58
  · exact spiralTable_59
  · exact spiralTable_60
  · exact spiralTable_61
  · exact spiralTable_62
  · exact spiralTable_63
  · exact spiralTable_64
  · exact spiralTable_65
  · exact spiralTable_66
  · exact spiralTable_67
  · exact spiralTable_68
  · exact spiralTable_69
  · exact spiralTable_70
  · exact spiralTable_71
  · exact spiralTable_72
  · exact spiralTable_73
  · exact spiralTable_74
  · exact spiralTable_75
  · exact spiralTable_76
  · exact spiralTable_77
  · exact spiralTable_78
  · exact spiralTable_79
  · exact spiralTable_80
  · exact spiralTable_81
  · exact spiralTable_82
  · exact spiralTable_83
  · exact spiralTable_84
  · exact spiralTable_85
  · exact spiralTable_86
  · exact spiralTable_87
  · exact spiralTable_88
  · exact spiralTable_89
  · exact spiralTable_90
  · exact spiralTable_91
  · exact spiralTable_92
  · exact spiralTable_93
  · exact spiralTable_94
  · exact spiralTable_95
  · exact spiralTable_96
  · exact spiralTable_97
  · exact spiralTable_98
  · exact spiralTable_99

theorem spiral_agrees_table : ∀ k < 10000, spiralValue (4*k) = edgeArmRecord k := by
  intro k hk
  let b := k/100
  let i := k%100
  have hb : b < 100 := by dsimp [b]; omega
  have hi : i < 100 := by dsimp [i]; omega
  have he : 100*b+i=k := by dsimp [b,i]; omega
  have ht := row_checked b i hi (all_table_blocks b hb)
  rwa [he] at ht

theorem spiral_initial : edgeArmInitial spiralValue := by
  unfold edgeArmInitial
  decide +kernel

theorem spiral_printed_prefix : (List.range 36).map spiralValue =
    [2,3,4,5,7,8,9,6,10,11,13,17,19,14,23,12,15,25,16,29,31,22,35,18,20,21,24,37,27,26,41,28,32,33,30,43] := by
  decide +kernel

theorem wishpool_solution : wishpool_target_prop :=
  ⟨spiralValue,spiral_initial,all_greedy all_spiral_blocks all_spiral_endpoints,
    spiral_agrees_table,spiral_printed_prefix⟩
