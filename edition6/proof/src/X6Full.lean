import X6Proof000
import X6Proof001
import X6Proof002
import X6Proof003
import X6Proof004
import X6Proof005
import X6Proof006
import X6Proof007
import X6Proof008
import X6Proof009
import X6Proof010
import X6Proof011
import X6Proof012
import X6Proof013
import X6Proof014
import X6Proof015
import X6Proof016
import X6Proof017
import X6Proof018
import X6Proof019
import X6Proof020
import X6Proof021
import X6Proof022
import X6Proof023
import X6Proof024
import X6Proof025
import X6Proof026
import X6Proof027
import X6Proof028
import X6Proof029
import X6Proof030
import X6Proof031
import X6Proof032
import X6Proof033
import X6Proof034
import X6Proof035
import X6Proof036
import X6Proof037
import X6Proof038
import X6Proof039
import X6Proof040
import X6Proof041
import X6Proof042
import X6Proof043
import X6Proof044
import X6Proof045
import X6Proof046
import X6Proof047
import X6Proof048
import X6Proof049
import X6Proof050
import X6Proof051
import X6Proof052
import X6Proof053
import X6Proof054
import X6Proof055
import X6Proof056
import X6Proof057
import X6Proof058
import X6Proof059
import X6Proof060
import X6Proof061
import X6Proof062
import X6Proof063
import X6Proof064
import X6Proof065
import X6Proof066
import X6Proof067
import X6Proof068
import X6Proof069
import X6Proof070
import X6Proof071
import X6Proof072
import X6Proof073
import X6Proof074
import X6Proof075
import X6Proof076
import X6Proof077
import X6Proof078
import X6Proof079
import X6Proof080
import X6Proof081
import X6Proof082
import X6Proof083
import X6Proof084
import X6Proof085
import X6Proof086
import X6Proof087
import X6Proof088
import X6Proof089
import X6Proof090
import X6Proof091
import X6Proof092
import X6Proof093
import X6Proof094
import X6Proof095
import X6Proof096
import X6Proof097
import X6Proof098
import X6Proof099
import X6Proof100
import X6Proof101
import X6Proof102
import X6Proof103
import X6Proof104
import X6Proof105
import X6Proof106
import X6Proof107
import X6Proof108
import X6Proof109
import X6Proof110
import X6Proof111
import X6Proof112
import X6Proof113
import X6Proof114
import X6Proof115
import X6Proof116
import X6Proof117
import X6Proof118
import X6Proof119
import X6Proof120
import X6Proof121
import X6Proof122
import X6Proof123
import X6Proof124
import X6Proof125
import X6Proof126
import X6Proof127
import X6Proof128
import X6Proof129
import X6Proof130
import X6Proof131
import X6Proof132
import X6Proof133
import X6Proof134
import X6Proof135
import X6Proof136
import X6Proof137
import X6Proof138
import X6Proof139
import X6Proof140
import X6Proof141
import X6Proof142
import X6Proof143
import X6Proof144
import X6Proof145
import X6Proof146
import X6Proof147
import X6Proof148
import X6Proof149
import X6Proof150
import X6Proof151
import X6Proof152
import X6Proof153
import X6Proof154
import X6Proof155
import X6Proof156
import X6Proof157
import X6Proof158
import X6Proof159
import X6Proof160
import X6Proof161
import X6Proof162
import X6Proof163
import X6Proof164
import X6Proof165
import X6Proof166
import X6Proof167
import X6Proof168
import X6Proof169
import X6Proof170
import X6Route

namespace Signed1184.Route
set_option maxRecDepth 30000
set_option maxHeartbeats 8000000
set_option autoImplicit false

theorem solo0 : Covers 0 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R0.verified

theorem solo1 : Covers 1 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R1.verified

theorem through0_2 : ∀ i : ℕ, 0 ≤ i → i < 2 → Covers i :=
  interval_join (m := 1) (interval_one solo0) (interval_one solo1)
theorem solo2 : Covers 2 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R2.verified

theorem solo3 : Covers 3 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R3.verified

theorem solo4 : Covers 4 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R4.verified

theorem through3_5 : ∀ i : ℕ, 3 ≤ i → i < 5 → Covers i :=
  interval_join (m := 4) (interval_one solo3) (interval_one solo4)
theorem through2_5 : ∀ i : ℕ, 2 ≤ i → i < 5 → Covers i :=
  interval_join (m := 3) (interval_one solo2) through3_5
theorem through0_5 : ∀ i : ℕ, 0 ≤ i → i < 5 → Covers i :=
  interval_join (m := 2) through0_2 through2_5
theorem solo5 : Covers 5 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R5.verified

theorem solo6 : Covers 6 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R6.verified

theorem through5_7 : ∀ i : ℕ, 5 ≤ i → i < 7 → Covers i :=
  interval_join (m := 6) (interval_one solo5) (interval_one solo6)
theorem solo7 : Covers 7 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R7.verified

theorem solo8 : Covers 8 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R8.verified

theorem solo9 : Covers 9 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R9.verified

theorem through8_10 : ∀ i : ℕ, 8 ≤ i → i < 10 → Covers i :=
  interval_join (m := 9) (interval_one solo8) (interval_one solo9)
theorem through7_10 : ∀ i : ℕ, 7 ≤ i → i < 10 → Covers i :=
  interval_join (m := 8) (interval_one solo7) through8_10
theorem through5_10 : ∀ i : ℕ, 5 ≤ i → i < 10 → Covers i :=
  interval_join (m := 7) through5_7 through7_10
theorem through0_10 : ∀ i : ℕ, 0 ≤ i → i < 10 → Covers i :=
  interval_join (m := 5) through0_5 through5_10
theorem solo10 : Covers 10 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R10.verified

theorem solo11 : Covers 11 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R11.verified

theorem through10_12 : ∀ i : ℕ, 10 ≤ i → i < 12 → Covers i :=
  interval_join (m := 11) (interval_one solo10) (interval_one solo11)
theorem solo12 : Covers 12 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R12.verified

theorem solo13 : Covers 13 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R13.verified

theorem solo14 : Covers 14 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R14.verified

theorem through13_15 : ∀ i : ℕ, 13 ≤ i → i < 15 → Covers i :=
  interval_join (m := 14) (interval_one solo13) (interval_one solo14)
theorem through12_15 : ∀ i : ℕ, 12 ≤ i → i < 15 → Covers i :=
  interval_join (m := 13) (interval_one solo12) through13_15
theorem through10_15 : ∀ i : ℕ, 10 ≤ i → i < 15 → Covers i :=
  interval_join (m := 12) through10_12 through12_15
theorem solo15 : Covers 15 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R15.verified

theorem solo16 : Covers 16 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R16.verified

theorem solo17 : Covers 17 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R17.verified

theorem through16_18 : ∀ i : ℕ, 16 ≤ i → i < 18 → Covers i :=
  interval_join (m := 17) (interval_one solo16) (interval_one solo17)
theorem through15_18 : ∀ i : ℕ, 15 ≤ i → i < 18 → Covers i :=
  interval_join (m := 16) (interval_one solo15) through16_18
theorem solo18 : Covers 18 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R18.verified

theorem solo19 : Covers 19 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R19.verified

theorem solo20 : Covers 20 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R20.verified

theorem through19_21 : ∀ i : ℕ, 19 ≤ i → i < 21 → Covers i :=
  interval_join (m := 20) (interval_one solo19) (interval_one solo20)
theorem through18_21 : ∀ i : ℕ, 18 ≤ i → i < 21 → Covers i :=
  interval_join (m := 19) (interval_one solo18) through19_21
theorem through15_21 : ∀ i : ℕ, 15 ≤ i → i < 21 → Covers i :=
  interval_join (m := 18) through15_18 through18_21
theorem through10_21 : ∀ i : ℕ, 10 ≤ i → i < 21 → Covers i :=
  interval_join (m := 15) through10_15 through15_21
theorem through0_21 : ∀ i : ℕ, 0 ≤ i → i < 21 → Covers i :=
  interval_join (m := 10) through0_10 through10_21
theorem solo21 : Covers 21 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R21.verified

theorem solo22 : Covers 22 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R22.verified

theorem through21_23 : ∀ i : ℕ, 21 ≤ i → i < 23 → Covers i :=
  interval_join (m := 22) (interval_one solo21) (interval_one solo22)
theorem solo23 : Covers 23 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R23.verified

theorem solo24 : Covers 24 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R24.verified

theorem solo25 : Covers 25 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R25.verified

theorem through24_26 : ∀ i : ℕ, 24 ≤ i → i < 26 → Covers i :=
  interval_join (m := 25) (interval_one solo24) (interval_one solo25)
theorem through23_26 : ∀ i : ℕ, 23 ≤ i → i < 26 → Covers i :=
  interval_join (m := 24) (interval_one solo23) through24_26
theorem through21_26 : ∀ i : ℕ, 21 ≤ i → i < 26 → Covers i :=
  interval_join (m := 23) through21_23 through23_26
theorem solo26 : Covers 26 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R26.verified

theorem solo27 : Covers 27 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R27.verified

theorem through26_28 : ∀ i : ℕ, 26 ≤ i → i < 28 → Covers i :=
  interval_join (m := 27) (interval_one solo26) (interval_one solo27)
theorem solo28 : Covers 28 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R28.verified

theorem solo29 : Covers 29 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R29.verified

theorem solo30 : Covers 30 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R30.verified

theorem through29_31 : ∀ i : ℕ, 29 ≤ i → i < 31 → Covers i :=
  interval_join (m := 30) (interval_one solo29) (interval_one solo30)
theorem through28_31 : ∀ i : ℕ, 28 ≤ i → i < 31 → Covers i :=
  interval_join (m := 29) (interval_one solo28) through29_31
theorem through26_31 : ∀ i : ℕ, 26 ≤ i → i < 31 → Covers i :=
  interval_join (m := 28) through26_28 through28_31
theorem through21_31 : ∀ i : ℕ, 21 ≤ i → i < 31 → Covers i :=
  interval_join (m := 26) through21_26 through26_31
theorem solo31 : Covers 31 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R31.verified

theorem solo32 : Covers 32 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R32.verified

theorem through31_33 : ∀ i : ℕ, 31 ≤ i → i < 33 → Covers i :=
  interval_join (m := 32) (interval_one solo31) (interval_one solo32)
theorem solo33 : Covers 33 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R33.verified

theorem solo34 : Covers 34 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R34.verified

theorem solo35 : Covers 35 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R35.verified

theorem through34_36 : ∀ i : ℕ, 34 ≤ i → i < 36 → Covers i :=
  interval_join (m := 35) (interval_one solo34) (interval_one solo35)
theorem through33_36 : ∀ i : ℕ, 33 ≤ i → i < 36 → Covers i :=
  interval_join (m := 34) (interval_one solo33) through34_36
theorem through31_36 : ∀ i : ℕ, 31 ≤ i → i < 36 → Covers i :=
  interval_join (m := 33) through31_33 through33_36
theorem solo36 : Covers 36 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R36.verified

theorem solo37 : Covers 37 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R37.verified

theorem solo38 : Covers 38 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R38.verified

theorem through37_39 : ∀ i : ℕ, 37 ≤ i → i < 39 → Covers i :=
  interval_join (m := 38) (interval_one solo37) (interval_one solo38)
theorem through36_39 : ∀ i : ℕ, 36 ≤ i → i < 39 → Covers i :=
  interval_join (m := 37) (interval_one solo36) through37_39
theorem solo39 : Covers 39 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R39.verified

theorem solo40 : Covers 40 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R40.verified

theorem solo41 : Covers 41 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R41.verified

theorem through40_42 : ∀ i : ℕ, 40 ≤ i → i < 42 → Covers i :=
  interval_join (m := 41) (interval_one solo40) (interval_one solo41)
theorem through39_42 : ∀ i : ℕ, 39 ≤ i → i < 42 → Covers i :=
  interval_join (m := 40) (interval_one solo39) through40_42
theorem through36_42 : ∀ i : ℕ, 36 ≤ i → i < 42 → Covers i :=
  interval_join (m := 39) through36_39 through39_42
theorem through31_42 : ∀ i : ℕ, 31 ≤ i → i < 42 → Covers i :=
  interval_join (m := 36) through31_36 through36_42
theorem through21_42 : ∀ i : ℕ, 21 ≤ i → i < 42 → Covers i :=
  interval_join (m := 31) through21_31 through31_42
theorem through0_42 : ∀ i : ℕ, 0 ≤ i → i < 42 → Covers i :=
  interval_join (m := 21) through0_21 through21_42
theorem solo42 : Covers 42 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R42.verified

theorem solo43 : Covers 43 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R43.verified

theorem through42_44 : ∀ i : ℕ, 42 ≤ i → i < 44 → Covers i :=
  interval_join (m := 43) (interval_one solo42) (interval_one solo43)
theorem solo44 : Covers 44 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R44.verified

theorem solo45 : Covers 45 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R45.verified

theorem solo46 : Covers 46 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R46.verified

theorem through45_47 : ∀ i : ℕ, 45 ≤ i → i < 47 → Covers i :=
  interval_join (m := 46) (interval_one solo45) (interval_one solo46)
theorem through44_47 : ∀ i : ℕ, 44 ≤ i → i < 47 → Covers i :=
  interval_join (m := 45) (interval_one solo44) through45_47
theorem through42_47 : ∀ i : ℕ, 42 ≤ i → i < 47 → Covers i :=
  interval_join (m := 44) through42_44 through44_47
theorem solo47 : Covers 47 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R47.verified

theorem solo48 : Covers 48 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R48.verified

theorem through47_49 : ∀ i : ℕ, 47 ≤ i → i < 49 → Covers i :=
  interval_join (m := 48) (interval_one solo47) (interval_one solo48)
theorem solo49 : Covers 49 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R49.verified

theorem solo50 : Covers 50 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R50.verified

theorem solo51 : Covers 51 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R51.verified

theorem through50_52 : ∀ i : ℕ, 50 ≤ i → i < 52 → Covers i :=
  interval_join (m := 51) (interval_one solo50) (interval_one solo51)
theorem through49_52 : ∀ i : ℕ, 49 ≤ i → i < 52 → Covers i :=
  interval_join (m := 50) (interval_one solo49) through50_52
theorem through47_52 : ∀ i : ℕ, 47 ≤ i → i < 52 → Covers i :=
  interval_join (m := 49) through47_49 through49_52
theorem through42_52 : ∀ i : ℕ, 42 ≤ i → i < 52 → Covers i :=
  interval_join (m := 47) through42_47 through47_52
theorem solo52 : Covers 52 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R52.verified

theorem solo53 : Covers 53 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R53.verified

theorem through52_54 : ∀ i : ℕ, 52 ≤ i → i < 54 → Covers i :=
  interval_join (m := 53) (interval_one solo52) (interval_one solo53)
theorem solo54 : Covers 54 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R54.verified

theorem solo55 : Covers 55 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R55.verified

theorem solo56 : Covers 56 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R56.verified

theorem through55_57 : ∀ i : ℕ, 55 ≤ i → i < 57 → Covers i :=
  interval_join (m := 56) (interval_one solo55) (interval_one solo56)
theorem through54_57 : ∀ i : ℕ, 54 ≤ i → i < 57 → Covers i :=
  interval_join (m := 55) (interval_one solo54) through55_57
theorem through52_57 : ∀ i : ℕ, 52 ≤ i → i < 57 → Covers i :=
  interval_join (m := 54) through52_54 through54_57
theorem solo57 : Covers 57 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R57.verified

theorem solo58 : Covers 58 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R58.verified

theorem solo59 : Covers 59 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R59.verified

theorem through58_60 : ∀ i : ℕ, 58 ≤ i → i < 60 → Covers i :=
  interval_join (m := 59) (interval_one solo58) (interval_one solo59)
theorem through57_60 : ∀ i : ℕ, 57 ≤ i → i < 60 → Covers i :=
  interval_join (m := 58) (interval_one solo57) through58_60
theorem solo60 : Covers 60 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R60.verified

theorem solo61 : Covers 61 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R61.verified

theorem solo62 : Covers 62 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R62.verified

theorem through61_63 : ∀ i : ℕ, 61 ≤ i → i < 63 → Covers i :=
  interval_join (m := 62) (interval_one solo61) (interval_one solo62)
theorem through60_63 : ∀ i : ℕ, 60 ≤ i → i < 63 → Covers i :=
  interval_join (m := 61) (interval_one solo60) through61_63
theorem through57_63 : ∀ i : ℕ, 57 ≤ i → i < 63 → Covers i :=
  interval_join (m := 60) through57_60 through60_63
theorem through52_63 : ∀ i : ℕ, 52 ≤ i → i < 63 → Covers i :=
  interval_join (m := 57) through52_57 through57_63
theorem through42_63 : ∀ i : ℕ, 42 ≤ i → i < 63 → Covers i :=
  interval_join (m := 52) through42_52 through52_63
theorem solo63 : Covers 63 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R63.verified

theorem solo64 : Covers 64 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R64.verified

theorem through63_65 : ∀ i : ℕ, 63 ≤ i → i < 65 → Covers i :=
  interval_join (m := 64) (interval_one solo63) (interval_one solo64)
theorem solo65 : Covers 65 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R65.verified

theorem solo66 : Covers 66 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R66.verified

theorem solo67 : Covers 67 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R67.verified

theorem through66_68 : ∀ i : ℕ, 66 ≤ i → i < 68 → Covers i :=
  interval_join (m := 67) (interval_one solo66) (interval_one solo67)
theorem through65_68 : ∀ i : ℕ, 65 ≤ i → i < 68 → Covers i :=
  interval_join (m := 66) (interval_one solo65) through66_68
theorem through63_68 : ∀ i : ℕ, 63 ≤ i → i < 68 → Covers i :=
  interval_join (m := 65) through63_65 through65_68
theorem solo68 : Covers 68 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R68.verified

theorem solo69 : Covers 69 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R69.verified

theorem solo70 : Covers 70 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R70.verified

theorem through69_71 : ∀ i : ℕ, 69 ≤ i → i < 71 → Covers i :=
  interval_join (m := 70) (interval_one solo69) (interval_one solo70)
theorem through68_71 : ∀ i : ℕ, 68 ≤ i → i < 71 → Covers i :=
  interval_join (m := 69) (interval_one solo68) through69_71
theorem solo71 : Covers 71 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R71.verified

theorem solo72 : Covers 72 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R72.verified

theorem solo73 : Covers 73 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R73.verified

theorem through72_74 : ∀ i : ℕ, 72 ≤ i → i < 74 → Covers i :=
  interval_join (m := 73) (interval_one solo72) (interval_one solo73)
theorem through71_74 : ∀ i : ℕ, 71 ≤ i → i < 74 → Covers i :=
  interval_join (m := 72) (interval_one solo71) through72_74
theorem through68_74 : ∀ i : ℕ, 68 ≤ i → i < 74 → Covers i :=
  interval_join (m := 71) through68_71 through71_74
theorem through63_74 : ∀ i : ℕ, 63 ≤ i → i < 74 → Covers i :=
  interval_join (m := 68) through63_68 through68_74
theorem solo74 : Covers 74 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R74.verified

theorem solo75 : Covers 75 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R75.verified

theorem through74_76 : ∀ i : ℕ, 74 ≤ i → i < 76 → Covers i :=
  interval_join (m := 75) (interval_one solo74) (interval_one solo75)
theorem solo76 : Covers 76 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R76.verified

theorem solo77 : Covers 77 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R77.verified

theorem solo78 : Covers 78 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R78.verified

theorem through77_79 : ∀ i : ℕ, 77 ≤ i → i < 79 → Covers i :=
  interval_join (m := 78) (interval_one solo77) (interval_one solo78)
theorem through76_79 : ∀ i : ℕ, 76 ≤ i → i < 79 → Covers i :=
  interval_join (m := 77) (interval_one solo76) through77_79
theorem through74_79 : ∀ i : ℕ, 74 ≤ i → i < 79 → Covers i :=
  interval_join (m := 76) through74_76 through76_79
theorem solo79 : Covers 79 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R79.verified

theorem solo80 : Covers 80 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R80.verified

theorem solo81 : Covers 81 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R81.verified

theorem through80_82 : ∀ i : ℕ, 80 ≤ i → i < 82 → Covers i :=
  interval_join (m := 81) (interval_one solo80) (interval_one solo81)
theorem through79_82 : ∀ i : ℕ, 79 ≤ i → i < 82 → Covers i :=
  interval_join (m := 80) (interval_one solo79) through80_82
theorem solo82 : Covers 82 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R82.verified

theorem solo83 : Covers 83 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R83.verified

theorem solo84 : Covers 84 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R84.verified

theorem through83_85 : ∀ i : ℕ, 83 ≤ i → i < 85 → Covers i :=
  interval_join (m := 84) (interval_one solo83) (interval_one solo84)
theorem through82_85 : ∀ i : ℕ, 82 ≤ i → i < 85 → Covers i :=
  interval_join (m := 83) (interval_one solo82) through83_85
theorem through79_85 : ∀ i : ℕ, 79 ≤ i → i < 85 → Covers i :=
  interval_join (m := 82) through79_82 through82_85
theorem through74_85 : ∀ i : ℕ, 74 ≤ i → i < 85 → Covers i :=
  interval_join (m := 79) through74_79 through79_85
theorem through63_85 : ∀ i : ℕ, 63 ≤ i → i < 85 → Covers i :=
  interval_join (m := 74) through63_74 through74_85
theorem through42_85 : ∀ i : ℕ, 42 ≤ i → i < 85 → Covers i :=
  interval_join (m := 63) through42_63 through63_85
theorem through0_85 : ∀ i : ℕ, 0 ≤ i → i < 85 → Covers i :=
  interval_join (m := 42) through0_42 through42_85
theorem solo85 : Covers 85 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R85.verified

theorem solo86 : Covers 86 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R86.verified

theorem through85_87 : ∀ i : ℕ, 85 ≤ i → i < 87 → Covers i :=
  interval_join (m := 86) (interval_one solo85) (interval_one solo86)
theorem solo87 : Covers 87 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R87.verified

theorem solo88 : Covers 88 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R88.verified

theorem solo89 : Covers 89 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R89.verified

theorem through88_90 : ∀ i : ℕ, 88 ≤ i → i < 90 → Covers i :=
  interval_join (m := 89) (interval_one solo88) (interval_one solo89)
theorem through87_90 : ∀ i : ℕ, 87 ≤ i → i < 90 → Covers i :=
  interval_join (m := 88) (interval_one solo87) through88_90
theorem through85_90 : ∀ i : ℕ, 85 ≤ i → i < 90 → Covers i :=
  interval_join (m := 87) through85_87 through87_90
theorem solo90 : Covers 90 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R90.verified

theorem solo91 : Covers 91 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R91.verified

theorem through90_92 : ∀ i : ℕ, 90 ≤ i → i < 92 → Covers i :=
  interval_join (m := 91) (interval_one solo90) (interval_one solo91)
theorem solo92 : Covers 92 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R92.verified

theorem solo93 : Covers 93 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R93.verified

theorem solo94 : Covers 94 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R94.verified

theorem through93_95 : ∀ i : ℕ, 93 ≤ i → i < 95 → Covers i :=
  interval_join (m := 94) (interval_one solo93) (interval_one solo94)
theorem through92_95 : ∀ i : ℕ, 92 ≤ i → i < 95 → Covers i :=
  interval_join (m := 93) (interval_one solo92) through93_95
theorem through90_95 : ∀ i : ℕ, 90 ≤ i → i < 95 → Covers i :=
  interval_join (m := 92) through90_92 through92_95
theorem through85_95 : ∀ i : ℕ, 85 ≤ i → i < 95 → Covers i :=
  interval_join (m := 90) through85_90 through90_95
theorem solo95 : Covers 95 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R95.verified

theorem solo96 : Covers 96 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R96.verified

theorem through95_97 : ∀ i : ℕ, 95 ≤ i → i < 97 → Covers i :=
  interval_join (m := 96) (interval_one solo95) (interval_one solo96)
theorem solo97 : Covers 97 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R97.verified

theorem solo98 : Covers 98 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R98.verified

theorem solo99 : Covers 99 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R99.verified

theorem through98_100 : ∀ i : ℕ, 98 ≤ i → i < 100 → Covers i :=
  interval_join (m := 99) (interval_one solo98) (interval_one solo99)
theorem through97_100 : ∀ i : ℕ, 97 ≤ i → i < 100 → Covers i :=
  interval_join (m := 98) (interval_one solo97) through98_100
theorem through95_100 : ∀ i : ℕ, 95 ≤ i → i < 100 → Covers i :=
  interval_join (m := 97) through95_97 through97_100
theorem solo100 : Covers 100 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R100.verified

theorem solo101 : Covers 101 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R101.verified

theorem solo102 : Covers 102 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R102.verified

theorem through101_103 : ∀ i : ℕ, 101 ≤ i → i < 103 → Covers i :=
  interval_join (m := 102) (interval_one solo101) (interval_one solo102)
theorem through100_103 : ∀ i : ℕ, 100 ≤ i → i < 103 → Covers i :=
  interval_join (m := 101) (interval_one solo100) through101_103
theorem solo103 : Covers 103 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R103.verified

theorem solo104 : Covers 104 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R104.verified

theorem solo105 : Covers 105 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R105.verified

theorem through104_106 : ∀ i : ℕ, 104 ≤ i → i < 106 → Covers i :=
  interval_join (m := 105) (interval_one solo104) (interval_one solo105)
theorem through103_106 : ∀ i : ℕ, 103 ≤ i → i < 106 → Covers i :=
  interval_join (m := 104) (interval_one solo103) through104_106
theorem through100_106 : ∀ i : ℕ, 100 ≤ i → i < 106 → Covers i :=
  interval_join (m := 103) through100_103 through103_106
theorem through95_106 : ∀ i : ℕ, 95 ≤ i → i < 106 → Covers i :=
  interval_join (m := 100) through95_100 through100_106
theorem through85_106 : ∀ i : ℕ, 85 ≤ i → i < 106 → Covers i :=
  interval_join (m := 95) through85_95 through95_106
theorem solo106 : Covers 106 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R106.verified

theorem solo107 : Covers 107 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R107.verified

theorem through106_108 : ∀ i : ℕ, 106 ≤ i → i < 108 → Covers i :=
  interval_join (m := 107) (interval_one solo106) (interval_one solo107)
theorem solo108 : Covers 108 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R108.verified

theorem solo109 : Covers 109 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R109.verified

theorem solo110 : Covers 110 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R110.verified

theorem through109_111 : ∀ i : ℕ, 109 ≤ i → i < 111 → Covers i :=
  interval_join (m := 110) (interval_one solo109) (interval_one solo110)
theorem through108_111 : ∀ i : ℕ, 108 ≤ i → i < 111 → Covers i :=
  interval_join (m := 109) (interval_one solo108) through109_111
theorem through106_111 : ∀ i : ℕ, 106 ≤ i → i < 111 → Covers i :=
  interval_join (m := 108) through106_108 through108_111
theorem solo111 : Covers 111 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R111.verified

theorem solo112 : Covers 112 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R112.verified

theorem solo113 : Covers 113 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R113.verified

theorem through112_114 : ∀ i : ℕ, 112 ≤ i → i < 114 → Covers i :=
  interval_join (m := 113) (interval_one solo112) (interval_one solo113)
theorem through111_114 : ∀ i : ℕ, 111 ≤ i → i < 114 → Covers i :=
  interval_join (m := 112) (interval_one solo111) through112_114
theorem solo114 : Covers 114 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R114.verified

theorem solo115 : Covers 115 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R115.verified

theorem solo116 : Covers 116 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R116.verified

theorem through115_117 : ∀ i : ℕ, 115 ≤ i → i < 117 → Covers i :=
  interval_join (m := 116) (interval_one solo115) (interval_one solo116)
theorem through114_117 : ∀ i : ℕ, 114 ≤ i → i < 117 → Covers i :=
  interval_join (m := 115) (interval_one solo114) through115_117
theorem through111_117 : ∀ i : ℕ, 111 ≤ i → i < 117 → Covers i :=
  interval_join (m := 114) through111_114 through114_117
theorem through106_117 : ∀ i : ℕ, 106 ≤ i → i < 117 → Covers i :=
  interval_join (m := 111) through106_111 through111_117
theorem solo117 : Covers 117 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R117.verified

theorem solo118 : Covers 118 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R118.verified

theorem through117_119 : ∀ i : ℕ, 117 ≤ i → i < 119 → Covers i :=
  interval_join (m := 118) (interval_one solo117) (interval_one solo118)
theorem solo119 : Covers 119 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R119.verified

theorem solo120 : Covers 120 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R120.verified

theorem solo121 : Covers 121 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R121.verified

theorem through120_122 : ∀ i : ℕ, 120 ≤ i → i < 122 → Covers i :=
  interval_join (m := 121) (interval_one solo120) (interval_one solo121)
theorem through119_122 : ∀ i : ℕ, 119 ≤ i → i < 122 → Covers i :=
  interval_join (m := 120) (interval_one solo119) through120_122
theorem through117_122 : ∀ i : ℕ, 117 ≤ i → i < 122 → Covers i :=
  interval_join (m := 119) through117_119 through119_122
theorem solo122 : Covers 122 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R122.verified

theorem solo123 : Covers 123 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R123.verified

theorem solo124 : Covers 124 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R124.verified

theorem through123_125 : ∀ i : ℕ, 123 ≤ i → i < 125 → Covers i :=
  interval_join (m := 124) (interval_one solo123) (interval_one solo124)
theorem through122_125 : ∀ i : ℕ, 122 ≤ i → i < 125 → Covers i :=
  interval_join (m := 123) (interval_one solo122) through123_125
theorem solo125 : Covers 125 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R125.verified

theorem solo126 : Covers 126 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R126.verified

theorem solo127 : Covers 127 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R127.verified

theorem through126_128 : ∀ i : ℕ, 126 ≤ i → i < 128 → Covers i :=
  interval_join (m := 127) (interval_one solo126) (interval_one solo127)
theorem through125_128 : ∀ i : ℕ, 125 ≤ i → i < 128 → Covers i :=
  interval_join (m := 126) (interval_one solo125) through126_128
theorem through122_128 : ∀ i : ℕ, 122 ≤ i → i < 128 → Covers i :=
  interval_join (m := 125) through122_125 through125_128
theorem through117_128 : ∀ i : ℕ, 117 ≤ i → i < 128 → Covers i :=
  interval_join (m := 122) through117_122 through122_128
theorem through106_128 : ∀ i : ℕ, 106 ≤ i → i < 128 → Covers i :=
  interval_join (m := 117) through106_117 through117_128
theorem through85_128 : ∀ i : ℕ, 85 ≤ i → i < 128 → Covers i :=
  interval_join (m := 106) through85_106 through106_128
theorem solo128 : Covers 128 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R128.verified

theorem solo129 : Covers 129 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R129.verified

theorem through128_130 : ∀ i : ℕ, 128 ≤ i → i < 130 → Covers i :=
  interval_join (m := 129) (interval_one solo128) (interval_one solo129)
theorem solo130 : Covers 130 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R130.verified

theorem solo131 : Covers 131 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R131.verified

theorem solo132 : Covers 132 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R132.verified

theorem through131_133 : ∀ i : ℕ, 131 ≤ i → i < 133 → Covers i :=
  interval_join (m := 132) (interval_one solo131) (interval_one solo132)
theorem through130_133 : ∀ i : ℕ, 130 ≤ i → i < 133 → Covers i :=
  interval_join (m := 131) (interval_one solo130) through131_133
theorem through128_133 : ∀ i : ℕ, 128 ≤ i → i < 133 → Covers i :=
  interval_join (m := 130) through128_130 through130_133
theorem solo133 : Covers 133 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R133.verified

theorem solo134 : Covers 134 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R134.verified

theorem through133_135 : ∀ i : ℕ, 133 ≤ i → i < 135 → Covers i :=
  interval_join (m := 134) (interval_one solo133) (interval_one solo134)
theorem solo135 : Covers 135 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R135.verified

theorem solo136 : Covers 136 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R136.verified

theorem solo137 : Covers 137 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R137.verified

theorem through136_138 : ∀ i : ℕ, 136 ≤ i → i < 138 → Covers i :=
  interval_join (m := 137) (interval_one solo136) (interval_one solo137)
theorem through135_138 : ∀ i : ℕ, 135 ≤ i → i < 138 → Covers i :=
  interval_join (m := 136) (interval_one solo135) through136_138
theorem through133_138 : ∀ i : ℕ, 133 ≤ i → i < 138 → Covers i :=
  interval_join (m := 135) through133_135 through135_138
theorem through128_138 : ∀ i : ℕ, 128 ≤ i → i < 138 → Covers i :=
  interval_join (m := 133) through128_133 through133_138
theorem solo138 : Covers 138 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R138.verified

theorem solo139 : Covers 139 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R139.verified

theorem through138_140 : ∀ i : ℕ, 138 ≤ i → i < 140 → Covers i :=
  interval_join (m := 139) (interval_one solo138) (interval_one solo139)
theorem solo140 : Covers 140 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R140.verified

theorem solo141 : Covers 141 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R141.verified

theorem solo142 : Covers 142 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R142.verified

theorem through141_143 : ∀ i : ℕ, 141 ≤ i → i < 143 → Covers i :=
  interval_join (m := 142) (interval_one solo141) (interval_one solo142)
theorem through140_143 : ∀ i : ℕ, 140 ≤ i → i < 143 → Covers i :=
  interval_join (m := 141) (interval_one solo140) through141_143
theorem through138_143 : ∀ i : ℕ, 138 ≤ i → i < 143 → Covers i :=
  interval_join (m := 140) through138_140 through140_143
theorem solo143 : Covers 143 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R143.verified

theorem solo144 : Covers 144 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R144.verified

theorem solo145 : Covers 145 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R145.verified

theorem through144_146 : ∀ i : ℕ, 144 ≤ i → i < 146 → Covers i :=
  interval_join (m := 145) (interval_one solo144) (interval_one solo145)
theorem through143_146 : ∀ i : ℕ, 143 ≤ i → i < 146 → Covers i :=
  interval_join (m := 144) (interval_one solo143) through144_146
theorem solo146 : Covers 146 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R146.verified

theorem solo147 : Covers 147 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R147.verified

theorem solo148 : Covers 148 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R148.verified

theorem through147_149 : ∀ i : ℕ, 147 ≤ i → i < 149 → Covers i :=
  interval_join (m := 148) (interval_one solo147) (interval_one solo148)
theorem through146_149 : ∀ i : ℕ, 146 ≤ i → i < 149 → Covers i :=
  interval_join (m := 147) (interval_one solo146) through147_149
theorem through143_149 : ∀ i : ℕ, 143 ≤ i → i < 149 → Covers i :=
  interval_join (m := 146) through143_146 through146_149
theorem through138_149 : ∀ i : ℕ, 138 ≤ i → i < 149 → Covers i :=
  interval_join (m := 143) through138_143 through143_149
theorem through128_149 : ∀ i : ℕ, 128 ≤ i → i < 149 → Covers i :=
  interval_join (m := 138) through128_138 through138_149
theorem solo149 : Covers 149 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R149.verified

theorem solo150 : Covers 150 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R150.verified

theorem through149_151 : ∀ i : ℕ, 149 ≤ i → i < 151 → Covers i :=
  interval_join (m := 150) (interval_one solo149) (interval_one solo150)
theorem solo151 : Covers 151 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R151.verified

theorem solo152 : Covers 152 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R152.verified

theorem solo153 : Covers 153 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R153.verified

theorem through152_154 : ∀ i : ℕ, 152 ≤ i → i < 154 → Covers i :=
  interval_join (m := 153) (interval_one solo152) (interval_one solo153)
theorem through151_154 : ∀ i : ℕ, 151 ≤ i → i < 154 → Covers i :=
  interval_join (m := 152) (interval_one solo151) through152_154
theorem through149_154 : ∀ i : ℕ, 149 ≤ i → i < 154 → Covers i :=
  interval_join (m := 151) through149_151 through151_154
theorem solo154 : Covers 154 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R154.verified

theorem solo155 : Covers 155 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R155.verified

theorem solo156 : Covers 156 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R156.verified

theorem through155_157 : ∀ i : ℕ, 155 ≤ i → i < 157 → Covers i :=
  interval_join (m := 156) (interval_one solo155) (interval_one solo156)
theorem through154_157 : ∀ i : ℕ, 154 ≤ i → i < 157 → Covers i :=
  interval_join (m := 155) (interval_one solo154) through155_157
theorem solo157 : Covers 157 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R157.verified

theorem solo158 : Covers 158 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R158.verified

theorem solo159 : Covers 159 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R159.verified

theorem through158_160 : ∀ i : ℕ, 158 ≤ i → i < 160 → Covers i :=
  interval_join (m := 159) (interval_one solo158) (interval_one solo159)
theorem through157_160 : ∀ i : ℕ, 157 ≤ i → i < 160 → Covers i :=
  interval_join (m := 158) (interval_one solo157) through158_160
theorem through154_160 : ∀ i : ℕ, 154 ≤ i → i < 160 → Covers i :=
  interval_join (m := 157) through154_157 through157_160
theorem through149_160 : ∀ i : ℕ, 149 ≤ i → i < 160 → Covers i :=
  interval_join (m := 154) through149_154 through154_160
theorem solo160 : Covers 160 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R160.verified

theorem solo161 : Covers 161 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R161.verified

theorem through160_162 : ∀ i : ℕ, 160 ≤ i → i < 162 → Covers i :=
  interval_join (m := 161) (interval_one solo160) (interval_one solo161)
theorem solo162 : Covers 162 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R162.verified

theorem solo163 : Covers 163 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R163.verified

theorem solo164 : Covers 164 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R164.verified

theorem through163_165 : ∀ i : ℕ, 163 ≤ i → i < 165 → Covers i :=
  interval_join (m := 164) (interval_one solo163) (interval_one solo164)
theorem through162_165 : ∀ i : ℕ, 162 ≤ i → i < 165 → Covers i :=
  interval_join (m := 163) (interval_one solo162) through163_165
theorem through160_165 : ∀ i : ℕ, 160 ≤ i → i < 165 → Covers i :=
  interval_join (m := 162) through160_162 through162_165
theorem solo165 : Covers 165 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R165.verified

theorem solo166 : Covers 166 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R166.verified

theorem solo167 : Covers 167 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R167.verified

theorem through166_168 : ∀ i : ℕ, 166 ≤ i → i < 168 → Covers i :=
  interval_join (m := 167) (interval_one solo166) (interval_one solo167)
theorem through165_168 : ∀ i : ℕ, 165 ≤ i → i < 168 → Covers i :=
  interval_join (m := 166) (interval_one solo165) through166_168
theorem solo168 : Covers 168 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R168.verified

theorem solo169 : Covers 169 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R169.verified

theorem solo170 : Covers 170 := by
  intro d
  rw [Layout.limitOf, if_pos (by decide)]
  exact Signed1184.Shared.R170.verified

theorem through169_171 : ∀ i : ℕ, 169 ≤ i → i < 171 → Covers i :=
  interval_join (m := 170) (interval_one solo169) (interval_one solo170)
theorem through168_171 : ∀ i : ℕ, 168 ≤ i → i < 171 → Covers i :=
  interval_join (m := 169) (interval_one solo168) through169_171
theorem through165_171 : ∀ i : ℕ, 165 ≤ i → i < 171 → Covers i :=
  interval_join (m := 168) through165_168 through168_171
theorem through160_171 : ∀ i : ℕ, 160 ≤ i → i < 171 → Covers i :=
  interval_join (m := 165) through160_165 through165_171
theorem through149_171 : ∀ i : ℕ, 149 ≤ i → i < 171 → Covers i :=
  interval_join (m := 160) through149_160 through160_171
theorem through128_171 : ∀ i : ℕ, 128 ≤ i → i < 171 → Covers i :=
  interval_join (m := 149) through128_149 through149_171
theorem through85_171 : ∀ i : ℕ, 85 ≤ i → i < 171 → Covers i :=
  interval_join (m := 128) through85_128 through128_171
theorem through0_171 : ∀ i : ℕ, 0 ≤ i → i < 171 → Covers i :=
  interval_join (m := 85) through0_85 through85_171
theorem all_classes : ListAccepted :=
  fun i hi ↦ through0_171 i (Nat.zero_le i) hi

end Signed1184.Route
#check Signed1184.Route.all_classes
#print axioms Signed1184.Route.all_classes
