import X6Lower000
import X6Lower001
import X6Lower002
import X6Lower003
import X6Lower004
import X6Lower005
import X6Lower006
import X6Lower007
import X6Lower008
import X6Lower009
import X6Lower010
import X6Lower011
import X6Lower012
import X6Lower013
import X6Lower014
import X6Lower015
import X6Lower016
import X6Lower017
import X6Lower018
import X6Lower019
import X6Lower020
import X6Lower021
import X6Lower022
import X6Lower023
import X6Lower024
import X6Lower025
import X6Lower026
import X6Lower027
import X6Lower028
import X6Lower029
import X6Lower030
import X6Lower031
import X6Lower032
import X6Lower033
import X6Lower034
import X6Lower035
import X6Lower036
import X6Lower037
import X6Lower038
import X6Lower039
import X6Lower040
import X6Lower041
import X6Lower042
import X6Lower043
import X6Lower044
import X6Lower045
import X6Lower046
import X6Lower047
import X6Lower048
import X6Lower049
import X6Lower050
import X6Lower051
import X6Lower052
import X6Lower053
import X6Lower054
import X6Lower055
import X6Lower056
import X6Lower057
import X6Lower058
import X6Lower059
import X6Lower060
import X6Lower061
import X6Lower062
import X6Lower063
import X6Lower064
import X6Lower065
import X6Lower066
import X6Lower067
import X6Lower068
import X6Lower069
import X6Lower070
import X6Lower071
import X6Lower072
import X6Lower073
import X6Lower074
import X6Lower075
import X6Lower076
import X6Lower077
import X6Lower078
import X6Lower079
import X6Lower080
import X6Lower081
import X6Lower082
import X6Lower083
import X6Lower084
import X6Lower085
import X6Lower086
import X6Lower087
import X6Lower088
import X6Lower089
import X6Lower090
import X6Lower091
import X6Lower092
import X6Lower093
import X6Lower094
import X6Lower095
import X6Lower096
import X6Lower097
import X6Lower098
import X6Lower099
import X6Lower100
import X6Lower101
import X6Lower102
import X6Lower103
import X6Lower104
import X6Lower105
import X6Lower106
import X6Lower107
import X6Lower108
import X6Lower109
import X6Lower110
import X6Lower111
import X6Lower112
import X6Lower113
import X6Lower114
import X6Lower115
import X6Lower116
import X6Lower117
import X6Lower118
import X6Lower119
import X6Lower120
import X6Lower121
import X6Lower122
import X6Lower123
import X6Lower124
import X6Lower125
import X6Lower126
import X6Lower127
import X6Lower128
import X6Lower129
import X6Lower130
import X6Lower131
import X6Lower132
import X6Lower133
import X6Lower134
import X6Lower135
import X6Lower136
import X6Lower137
import X6Lower138
import X6Lower139
import X6Lower140
import X6Lower141
import X6Lower142
import X6Lower143
import X6Lower144
import X6Lower145
import X6Lower146
import X6Lower147
import X6Lower148
import X6Lower149
import X6Lower150
import X6Lower151
import X6Lower152
import X6Lower153
import X6Lower154
import X6Lower155
import X6Lower156
import X6Lower157
import X6Lower158
import X6Lower159
import X6Lower160
import X6Lower161
import X6Lower162
import X6Lower163
import X6Lower164
import X6Lower165
import X6Lower166
import X6Lower167
import X6Lower168
import X6Lower169
import X6Lower170
import X6Lower171

/-! The selector stores one byte per ordered triple and five bits per
shared height. The consumer checks the height condition for every triple. -/
namespace Signed1184.Layout
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 20000

def keyTable : ℕ := 0xa7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a7ab7164584c3931241900a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab7265594d3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72665a4e3a32251a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72675b4f3a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a8ab72685b503a33261a01a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02a9ab73695c513b34271b02abab74695d523c34281c03ab9e74695d523d34281c03ab9e74695d523e34291d03abab74695d523e342a1d03abab74695d523e342a1d03abab74695d523f342b1e04ab9e74695d523f342b1e04abab74695d523f342b1e04abab74695d5240342b1e05abab74695d5241342b1e06ab9e74695d5241342b1e06abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e534234ab1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07abab756a5e5342342c1f07aaab76ababab4335ab2008abab76ababab4335ab2008aaab77ababab4335ab2008aaab786babab4335ab2008aaab78ababab4335ab2008aaab79ababab4335ab2008abab7aababab4335ab2008aaab7aababab4335ab2008aaab7bababab4335ab2008aaab7cababab4335ab2008aaab7dababab4335ab2008abab7eababab4335ab2008abab7eababab4335ab2008abab7fababab4335ab2008abab80ababab43352d2008abab80ababab4335ab2008abab81ababab43abab2008abab82ababab4335ab2008abab83ababab43352d2008abab84ababab4335ab2008abab84ababab43abab2008abab84ababab43352d2008abab85ababababab2d2009abab85ababab44ab2d2009abab86ababab44ab2d200aabab86ab5f5444abab200babab86ababababab2d200cab9f87ab5fab44abab200dabab88ababab44ab2d200daa9f88ab5fab44abab200dabab89ababababab2d200dab9f8aab5fab44abab200dabab8bababab44ab2d200daba08cab60ab45ababab0eabab8cababab45ab2eab0eaaa08dab60ab46362e210faaa08eab60ab47ab2eab10aba18eab60ab48ab2e2111abab8fababab49ab2eab12aaab90ab60ab49ab2eab13aaa191ab60ab49ab2eab14aaa2926b60ab49ababab15aaab93ab60ab49ab2eab16aaa2946b60ab49ab2e2117aa00000000000000000000aaa3000000000000000000aaa3950000000000000000aaa3966c00000000000000aaa3976c61000000000000aaa4986d62550000000000aaa5996d62564a00000000abab9a6e63ab4a37000000aaab9b6e63574b372f0000aaa69c6f63574b38302200aaa69d7063574b38302318
def limitTable : ℕ := 0x110ca00000042111c0000000000010842108421108421084318c6318c8421084210c743280000002190952d9400001118e852d940000231d0952d940002108422218e739ce74328000488532800046539ce7429940002431ce7432800842108421084421084431ce73a194
def classOf (d u v : ℕ) : ℕ := (keyTable >>> (8*(121*d+11*u+v))) % 256
def limitOf (d k : ℕ) : ℕ := if k < 171 then (limitTable >>> (5*k)) % 32 else d
def matrixOf (k : ℕ) : Cells :=
  if k < 171 then (if k < 85 then (if k < 42 then (if k < 21 then (if k < 10 then (if k < 5 then (if k < 2 then (if k < 1 then Shared.D0.cells else Shared.D1.cells) else (if k < 3 then Shared.D2.cells else (if k < 4 then Shared.D3.cells else Shared.D4.cells))) else (if k < 7 then (if k < 6 then Shared.D5.cells else Shared.D6.cells) else (if k < 8 then Shared.D7.cells else (if k < 9 then Shared.D8.cells else Shared.D9.cells)))) else (if k < 15 then (if k < 12 then (if k < 11 then Shared.D10.cells else Shared.D11.cells) else (if k < 13 then Shared.D12.cells else (if k < 14 then Shared.D13.cells else Shared.D14.cells))) else (if k < 18 then (if k < 16 then Shared.D15.cells else (if k < 17 then Shared.D16.cells else Shared.D17.cells)) else (if k < 19 then Shared.D18.cells else (if k < 20 then Shared.D19.cells else Shared.D20.cells))))) else (if k < 31 then (if k < 26 then (if k < 23 then (if k < 22 then Shared.D21.cells else Shared.D22.cells) else (if k < 24 then Shared.D23.cells else (if k < 25 then Shared.D24.cells else Shared.D25.cells))) else (if k < 28 then (if k < 27 then Shared.D26.cells else Shared.D27.cells) else (if k < 29 then Shared.D28.cells else (if k < 30 then Shared.D29.cells else Shared.D30.cells)))) else (if k < 36 then (if k < 33 then (if k < 32 then Shared.D31.cells else Shared.D32.cells) else (if k < 34 then Shared.D33.cells else (if k < 35 then Shared.D34.cells else Shared.D35.cells))) else (if k < 39 then (if k < 37 then Shared.D36.cells else (if k < 38 then Shared.D37.cells else Shared.D38.cells)) else (if k < 40 then Shared.D39.cells else (if k < 41 then Shared.D40.cells else Shared.D41.cells)))))) else (if k < 63 then (if k < 52 then (if k < 47 then (if k < 44 then (if k < 43 then Shared.D42.cells else Shared.D43.cells) else (if k < 45 then Shared.D44.cells else (if k < 46 then Shared.D45.cells else Shared.D46.cells))) else (if k < 49 then (if k < 48 then Shared.D47.cells else Shared.D48.cells) else (if k < 50 then Shared.D49.cells else (if k < 51 then Shared.D50.cells else Shared.D51.cells)))) else (if k < 57 then (if k < 54 then (if k < 53 then Shared.D52.cells else Shared.D53.cells) else (if k < 55 then Shared.D54.cells else (if k < 56 then Shared.D55.cells else Shared.D56.cells))) else (if k < 60 then (if k < 58 then Shared.D57.cells else (if k < 59 then Shared.D58.cells else Shared.D59.cells)) else (if k < 61 then Shared.D60.cells else (if k < 62 then Shared.D61.cells else Shared.D62.cells))))) else (if k < 74 then (if k < 68 then (if k < 65 then (if k < 64 then Shared.D63.cells else Shared.D64.cells) else (if k < 66 then Shared.D65.cells else (if k < 67 then Shared.D66.cells else Shared.D67.cells))) else (if k < 71 then (if k < 69 then Shared.D68.cells else (if k < 70 then Shared.D69.cells else Shared.D70.cells)) else (if k < 72 then Shared.D71.cells else (if k < 73 then Shared.D72.cells else Shared.D73.cells)))) else (if k < 79 then (if k < 76 then (if k < 75 then Shared.D74.cells else Shared.D75.cells) else (if k < 77 then Shared.D76.cells else (if k < 78 then Shared.D77.cells else Shared.D78.cells))) else (if k < 82 then (if k < 80 then Shared.D79.cells else (if k < 81 then Shared.D80.cells else Shared.D81.cells)) else (if k < 83 then Shared.D82.cells else (if k < 84 then Shared.D83.cells else Shared.D84.cells))))))) else (if k < 128 then (if k < 106 then (if k < 95 then (if k < 90 then (if k < 87 then (if k < 86 then Shared.D85.cells else Shared.D86.cells) else (if k < 88 then Shared.D87.cells else (if k < 89 then Shared.D88.cells else Shared.D89.cells))) else (if k < 92 then (if k < 91 then Shared.D90.cells else Shared.D91.cells) else (if k < 93 then Shared.D92.cells else (if k < 94 then Shared.D93.cells else Shared.D94.cells)))) else (if k < 100 then (if k < 97 then (if k < 96 then Shared.D95.cells else Shared.D96.cells) else (if k < 98 then Shared.D97.cells else (if k < 99 then Shared.D98.cells else Shared.D99.cells))) else (if k < 103 then (if k < 101 then Shared.D100.cells else (if k < 102 then Shared.D101.cells else Shared.D102.cells)) else (if k < 104 then Shared.D103.cells else (if k < 105 then Shared.D104.cells else Shared.D105.cells))))) else (if k < 117 then (if k < 111 then (if k < 108 then (if k < 107 then Shared.D106.cells else Shared.D107.cells) else (if k < 109 then Shared.D108.cells else (if k < 110 then Shared.D109.cells else Shared.D110.cells))) else (if k < 114 then (if k < 112 then Shared.D111.cells else (if k < 113 then Shared.D112.cells else Shared.D113.cells)) else (if k < 115 then Shared.D114.cells else (if k < 116 then Shared.D115.cells else Shared.D116.cells)))) else (if k < 122 then (if k < 119 then (if k < 118 then Shared.D117.cells else Shared.D118.cells) else (if k < 120 then Shared.D119.cells else (if k < 121 then Shared.D120.cells else Shared.D121.cells))) else (if k < 125 then (if k < 123 then Shared.D122.cells else (if k < 124 then Shared.D123.cells else Shared.D124.cells)) else (if k < 126 then Shared.D125.cells else (if k < 127 then Shared.D126.cells else Shared.D127.cells)))))) else (if k < 149 then (if k < 138 then (if k < 133 then (if k < 130 then (if k < 129 then Shared.D128.cells else Shared.D129.cells) else (if k < 131 then Shared.D130.cells else (if k < 132 then Shared.D131.cells else Shared.D132.cells))) else (if k < 135 then (if k < 134 then Shared.D133.cells else Shared.D134.cells) else (if k < 136 then Shared.D135.cells else (if k < 137 then Shared.D136.cells else Shared.D137.cells)))) else (if k < 143 then (if k < 140 then (if k < 139 then Shared.D138.cells else Shared.D139.cells) else (if k < 141 then Shared.D140.cells else (if k < 142 then Shared.D141.cells else Shared.D142.cells))) else (if k < 146 then (if k < 144 then Shared.D143.cells else (if k < 145 then Shared.D144.cells else Shared.D145.cells)) else (if k < 147 then Shared.D146.cells else (if k < 148 then Shared.D147.cells else Shared.D148.cells))))) else (if k < 160 then (if k < 154 then (if k < 151 then (if k < 150 then Shared.D149.cells else Shared.D150.cells) else (if k < 152 then Shared.D151.cells else (if k < 153 then Shared.D152.cells else Shared.D153.cells))) else (if k < 157 then (if k < 155 then Shared.D154.cells else (if k < 156 then Shared.D155.cells else Shared.D156.cells)) else (if k < 158 then Shared.D157.cells else (if k < 159 then Shared.D158.cells else Shared.D159.cells)))) else (if k < 165 then (if k < 162 then (if k < 161 then Shared.D160.cells else Shared.D161.cells) else (if k < 163 then Shared.D162.cells else (if k < 164 then Shared.D163.cells else Shared.D164.cells))) else (if k < 168 then (if k < 166 then Shared.D165.cells else (if k < 167 then Shared.D166.cells else Shared.D167.cells)) else (if k < 169 then Shared.D168.cells else (if k < 170 then Shared.D169.cells else Shared.D170.cells))))))))
  else Shared.D171.cells

def token (d u v p mask : ℕ) : Bool :=
  let k := classOf d u v
  let e := limitOf d k
  decide (d ≤ e) && test p mask (matrixOf k) d e

def Claims (Q : ℕ → ℕ → ℕ → ℕ) (P : ℕ → ℕ) : Prop :=
  ∀ d u v : ℕ, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
    token d u v (Q d u v) (P d) = true

end Signed1184.Layout
#print axioms Signed1184.Layout.Claims
