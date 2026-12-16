import PricePlan2
import PriceCoverage01

/-! Coverage witness for gap 2. The routes contain pointers, not numeric bounds. -/

namespace EdenPrice.Cover01
open Route
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 180000000

def groups2 : Groups :=
  [group2_00, group2_01, group2_02, group2_03, group2_04, group2_05,
   group2_06, group2_07, group2_08, group2_09, group2_10, group2_11,
   group2_12, group2_13, group2_14, group2_15, group2_16, group2_17,
   group2_18, group2_19, group2_20, group2_21, group2_22, group2_23,
   group2_24, group2_25, group2_26]

private theorem flatten2 (v0 v1 v2 v3 v4 v5
    v6 v7 v8 v9 v10 v11
    v12 v13 v14 v15 v16 v17
    v18 v19 v20 v21 v22 v23
    v24 v25 v26 : List Row) :
    ([v0, v1, v2, v3, v4, v5,
   v6, v7, v8, v9, v10, v11,
   v12, v13, v14, v15, v16, v17,
   v18, v19, v20, v21, v22, v23,
   v24, v25, v26] : Groups).flatten =
    v0 ++ v1 ++ v2 ++ v3 ++ v4 ++ v5 ++
    v6 ++ v7 ++ v8 ++ v9 ++ v10 ++ v11 ++
    v12 ++ v13 ++ v14 ++ v15 ++ v16 ++ v17 ++
    v18 ++ v19 ++ v20 ++ v21 ++ v22 ++ v23 ++
    v24 ++ v25 ++ v26 := by simp

theorem groups2_eq : groups2.flatten = plan2 :=
  flatten2 group2_00 group2_01 group2_02 group2_03 group2_04 group2_05
    group2_06 group2_07 group2_08 group2_09 group2_10 group2_11
    group2_12 group2_13 group2_14 group2_15 group2_16 group2_17
    group2_18 group2_19 group2_20 group2_21 group2_22 group2_23
    group2_24 group2_25 group2_26

private def path2_000 : Route :=
  (hit 0 0)

private def path2_001 : Route :=
  (hit 0 1)

private def path2_002 : Route :=
  (hit 0 2)

private def path2_003 : Route :=
  (hit 0 3)

private def path2_004 : Route :=
  (hit 0 4)

private def path2_005 : Route :=
  (hit 0 5)

private def path2_006 : Route :=
  (hit 0 6)

private def path2_007 : Route :=
  (hit 0 7)

private def path2_008 : Route :=
  (hit 0 8)

private def path2_009 : Route :=
  (hit 0 9)

private def path2_010 : Route :=
  (hit 0 10)

private def path2_011 : Route :=
  (hit 0 11)

private def path2_012 : Route :=
  (hit 0 12)

private def path2_013 : Route :=
  (hit 0 13)

private def path2_014 : Route :=
  (hit 0 14)

private def path2_015 : Route :=
  (hit 0 15)

private def path2_016 : Route :=
  (hit 0 16)

private def path2_017 : Route :=
  (hit 0 17)

private def path2_018 : Route :=
  (hit 0 18)

private def path2_019 : Route :=
  (hit 0 19)

private def path2_020 : Route :=
  (hit 0 20)

private def path2_021 : Route :=
  (hit 0 21)

private def path2_022 : Route :=
  (hit 0 22)

private def path2_023 : Route :=
  (hit 0 23)

private def path2_024 : Route :=
  (hit 0 24)

private def path2_025 : Route :=
  (hit 0 25)

private def path2_026 : Route :=
  (hit 0 26)

private def path2_027 : Route :=
  (hit 0 27)

private def path2_028 : Route :=
  (hit 0 28)

private def path2_029 : Route :=
  (hit 0 29)

private def path2_030 : Route :=
  (hit 0 30)

private def path2_031 : Route :=
  (hit 0 31)

private def path2_032 : Route :=
  (hit 0 32)

private def path2_033 : Route :=
  (hit 0 33)

private def path2_034 : Route :=
  (hit 0 34)

private def path2_035 : Route :=
  (hit 0 35)

private def path2_036 : Route :=
  (hit 0 36)

private def path2_037 : Route :=
  (hit 0 37)

private def path2_038 : Route :=
  (hit 0 38)

private def path2_039 : Route :=
  (hit 0 39)

private def path2_040 : Route :=
  (hit 0 40)

private def path2_041 : Route :=
  (hit 0 41)

private def path2_042 : Route :=
  (hit 0 42)

private def path2_043 : Route :=
  (hit 0 43)

private def path2_044 : Route :=
  (hit 0 44)

private def path2_045 : Route :=
  (hit 0 45)

private def path2_046 : Route :=
  (hit 0 46)

private def path2_047 : Route :=
  (hit 0 47)

private def path2_048 : Route :=
  (hit 0 48)

private def path2_049 : Route :=
  (hit 0 49)

private def path2_050 : Route :=
  (hit 0 50)

private def path2_051 : Route :=
  (hit 0 51)

private def path2_052 : Route :=
  (hit 0 52)

private def path2_053 : Route :=
  (hit 0 53)

private def path2_054 : Route :=
  (hit 0 54)

private def path2_055 : Route :=
  (hit 0 55)

private def path2_056 : Route :=
  (hit 0 56)

private def path2_057 : Route :=
  (hit 0 57)

private def path2_058 : Route :=
  (hit 0 58)

private def path2_059 : Route :=
  (hit 0 59)

private def path2_060 : Route :=
  (hit 0 60)

private def path2_061 : Route :=
  (hit 0 61)

private def path2_062 : Route :=
  (hit 0 62)

private def path2_063 : Route :=
  (hit 0 63)

private def path2_064 : Route :=
  (hit 0 64)

private def path2_065 : Route :=
  (hit 0 65)

private def path2_066 : Route :=
  (anyOf (hit 0 66) (splitY (hit 0 67) (hit 0 68)))

private def path2_067 : Route :=
  (anyOf (hit 0 69) (splitY (anyOf (hit 0 70) (splitY (hit 0 71) (hit 0 72))) (hit 0 73)))

private def path2_068 : Route :=
  (anyOf (hit 0 74) (splitY (anyOf (hit 0 75) (splitY (anyOf (hit 0 76) (splitY (hit 0 77)
  (hit 0 78))) (hit 0 79))) (hit 0 80)))

private def path2_069 : Route :=
  (anyOf (anyOf (hit 0 81) (splitX (anyOf (hit 0 88) (splitY (anyOf (hit 0 89) (splitX (hit 0
  93) (hit 0 95))) (anyOf (hit 0 92) (splitX (hit 0 94) (hit 1 2))))) (anyOf (hit 1 3)
  (splitY (hit 1 4) (hit 1 9))))) (splitY (anyOf (splitX (splitX (hit 0 93) (splitY (hit 1 0)
  (hit 1 1))) (splitY (hit 1 5) (hit 1 8))) (splitY (anyOf (hit 0 82) (splitY (hit 0 83)
  (anyOf (anyOf (hit 0 84) (splitX (splitY (hit 0 90) (hit 0 91)) (hit 1 6))) (splitY (hit 0
  85) (splitX (hit 0 91) (hit 1 7)))))) (hit 0 86))) (anyOf (hit 0 87) (splitX (hit 0 92)
  (hit 1 9)))))

private def path2_070 : Route :=
  (anyOf (anyOf (hit 1 10) (splitX (anyOf (anyOf (hit 1 16) (splitX (splitY (anyOf (splitX
  (anyOf (hit 1 32) (splitY (hit 1 33) (hit 1 34))) (anyOf (hit 1 35) (splitY (hit 1 36) (hit
  1 37)))) (splitY (hit 1 23) (hit 1 30))) (hit 1 31)) (anyOf (hit 1 38) (splitY (splitY
  (anyOf (hit 1 39) (splitY (hit 1 40) (anyOf (hit 1 41) (splitY (hit 1 42) (hit 1 43)))))
  (hit 1 44)) (hit 1 45))))) (splitY (splitY (anyOf (splitX (splitY (hit 1 24) (hit 1 25))
  (splitY (hit 1 40) (hit 1 41))) (splitY (hit 1 17) (splitX (splitY (hit 1 26) (hit 1 27))
  (splitY (hit 1 42) (hit 1 43))))) (anyOf (hit 1 21) (splitX (hit 1 30) (hit 1 44)))) (anyOf
  (hit 1 22) (splitX (hit 1 31) (hit 1 45))))) (anyOf (hit 1 46) (splitY (anyOf (hit 1 47)
  (splitY (anyOf (anyOf (hit 1 48) (splitX (hit 1 57) (hit 1 63))) (splitY (hit 1 49) (anyOf
  (splitX (hit 1 58) (splitY (hit 1 65) (hit 1 66))) (splitY (hit 1 51) (splitX (hit 1 59)
  (hit 1 66)))))) (anyOf (hit 1 53) (splitX (hit 1 62) (hit 1 69))))) (anyOf (hit 1 54)
  (splitY (hit 1 55) (hit 1 56))))))) (splitY (anyOf (anyOf (hit 1 11) (splitX (splitY
  (splitX (splitX (hit 1 33) (hit 1 36)) (splitY (hit 1 40) (splitY (hit 1 42) (hit 1 43))))
  (hit 1 21)) (splitY (splitY (hit 1 49) (splitX (hit 1 58) (hit 1 64))) (hit 1 53))))
  (splitY (anyOf (anyOf (hit 1 12) (splitX (splitY (hit 1 17) (splitX (splitY (hit 1 26)
  (splitY (hit 1 28) (hit 1 29))) (hit 1 41))) (splitY (hit 1 49) (splitY (hit 1 51) (splitY
  (splitX (hit 1 60) (hit 1 67)) (splitX (hit 1 61) (hit 1 68))))))) (splitY (hit 1 13)
  (splitX (anyOf (hit 1 18) (splitY (hit 1 19) (hit 1 20))) (anyOf (hit 1 50) (splitY (hit 1
  51) (hit 1 52)))))) (anyOf (hit 1 14) (splitX (hit 1 21) (hit 1 53))))) (anyOf (hit 1 15)
  (splitX (hit 1 22) (hit 1 54)))))

private def path2_071 : Route :=
  (anyOf (anyOf (hit 1 70) (splitX (anyOf (anyOf (hit 1 78) (splitX (anyOf (splitX (anyOf
  (hit 1 87) (splitY (splitY (anyOf (hit 1 88) (splitY (hit 1 89) (hit 1 90))) (anyOf (hit 1
  91) (splitX (hit 1 93) (hit 1 94)))) (hit 1 92))) (anyOf (hit 1 95) (splitY (splitY (anyOf
  (hit 2 0) (splitX (splitY (hit 2 5) (hit 2 6)) (splitY (hit 2 9) (hit 2 10)))) (anyOf (hit
  2 3) (splitX (hit 2 7) (hit 2 11)))) (anyOf (hit 2 4) (splitX (hit 2 8) (hit 2 12))))))
  (splitY (splitY (anyOf (splitX (hit 1 88) (splitY (hit 2 1) (hit 2 2))) (splitY (hit 1 83)
  (anyOf (hit 1 84) (splitX (hit 1 90) (hit 2 2))))) (hit 1 85)) (hit 1 86))) (hit 2 13)))
  (splitY (splitY (splitX (hit 1 82) (hit 2 14)) (hit 1 80)) (hit 1 81))) (anyOf (hit 2 15)
  (splitY (anyOf (hit 2 16) (splitY (hit 2 17) (hit 2 18))) (hit 2 19))))) (splitY (anyOf
  (splitX (splitY (hit 1 79) (hit 1 80)) (hit 2 16)) (splitY (anyOf (hit 1 71) (splitY (hit 1
  72) (hit 1 73))) (hit 1 74))) (anyOf (hit 1 75) (splitY (hit 1 76) (hit 1 77)))))

private def path2_072 : Route :=
  (anyOf (anyOf (hit 2 20) (splitX (splitX (anyOf (anyOf (hit 2 28) (splitX (anyOf (hit 2 32)
  (splitY (anyOf (hit 2 33) (splitY (hit 2 34) (hit 2 35))) (hit 2 36))) (splitY (anyOf (hit
  2 37) (splitY (anyOf (hit 2 38) (splitX (hit 2 41) (hit 2 46))) (anyOf (hit 2 39) (splitX
  (hit 2 42) (hit 2 47))))) (anyOf (hit 2 40) (splitX (anyOf (hit 2 43) (splitY (hit 2 44)
  (hit 2 45))) (splitY (hit 2 48) (hit 2 49))))))) (splitY (anyOf (splitX (hit 2 33) (hit 2
  37)) (splitY (hit 2 29) (hit 2 30))) (hit 2 31))) (anyOf (hit 2 50) (splitY (anyOf (hit 2
  51) (splitY (hit 2 52) (hit 2 53))) (anyOf (hit 2 54) (splitY (hit 2 55) (splitY (hit 2 56)
  (hit 2 57))))))) (anyOf (hit 2 58) (splitY (hit 2 59) (hit 2 61))))) (splitY (anyOf (splitX
  (splitY (splitX (hit 2 29) (hit 2 52)) (hit 2 27)) (hit 2 59)) (splitY (anyOf (anyOf (hit 2
  21) (splitX (anyOf (hit 2 26) (splitX (hit 2 29) (hit 2 52))) (hit 2 60))) (splitY (hit 2
  22) (hit 2 23))) (hit 2 24))) (hit 2 25)))

private def path2_073 : Route :=
  (anyOf (anyOf (hit 2 62) (splitX (anyOf (anyOf (hit 2 70) (splitX (anyOf (splitX (anyOf
  (hit 2 80) (splitY (anyOf (hit 2 81) (splitY (hit 2 82) (hit 2 83))) (anyOf (hit 2 84)
  (splitY (hit 2 85) (splitY (hit 2 86) (splitX (hit 2 88) (hit 2 89))))))) (anyOf (anyOf
  (hit 2 90) (splitX (anyOf (hit 2 95) (splitY (hit 3 0) (hit 3 3))) (splitY (splitY (anyOf
  (hit 3 10) (splitY (hit 3 11) (hit 3 12))) (hit 3 13)) (anyOf (splitX (hit 3 16) (hit 3
  18)) (splitY (hit 3 14) (hit 3 15)))))) (splitY (anyOf (splitX (anyOf (hit 3 0) (splitY
  (hit 3 1) (hit 3 2))) (splitY (hit 3 10) (hit 3 13))) (splitY (splitX (hit 3 1) (hit 3 10))
  (hit 2 93))) (anyOf (hit 2 94) (splitX (splitY (hit 3 4) (splitX (hit 3 6) (splitY (hit 3
  7) (splitX (hit 3 8) (hit 3 9))))) (splitY (hit 3 14) (splitX (hit 3 17) (hit 3 19))))))))
  (splitY (splitX (anyOf (hit 2 81) (splitY (hit 2 82) (hit 2 83))) (anyOf (hit 2 91) (splitY
  (splitX (hit 3 1) (hit 3 10)) (splitX (hit 3 2) (hit 3 13))))) (anyOf (hit 2 79) (splitX
  (splitY (hit 2 85) (splitY (hit 2 86) (hit 2 87))) (splitX (splitY (hit 3 4) (hit 3 5))
  (splitY (hit 3 14) (hit 3 15))))))) (hit 3 20))) (splitY (splitX (splitY (splitX (hit 2 82)
  (hit 2 92)) (hit 2 78)) (hit 3 21)) (hit 2 74))) (anyOf (hit 3 25) (splitY (hit 3 26) (hit
  3 30))))) (splitY (splitY (anyOf (anyOf (hit 2 63) (splitX (anyOf (splitX (anyOf (hit 2 75)
  (splitY (hit 2 76) (hit 2 77))) (hit 3 22)) (splitY (hit 2 71) (anyOf (hit 2 72) (splitX
  (hit 2 77) (hit 3 23))))) (hit 3 27))) (splitY (hit 2 64) (anyOf (anyOf (hit 2 65) (splitX
  (hit 2 72) (hit 3 28))) (splitY (hit 2 66) (hit 2 67))))) (anyOf (hit 2 68) (splitX (hit 2
  73) (hit 3 29)))) (anyOf (hit 2 69) (splitX (splitX (hit 2 79) (hit 3 24)) (hit 3 30)))))

private def path2_074 : Route :=
  (anyOf (anyOf (hit 3 31) (splitX (anyOf (anyOf (hit 3 38) (splitX (splitX (anyOf (hit 3 46)
  (splitY (hit 3 47) (hit 3 49))) (anyOf (splitX (splitY (hit 3 53) (hit 3 58)) (splitY
  (anyOf (splitX (hit 3 82) (splitY (hit 4 2) (hit 4 3))) (splitY (hit 3 77) (hit 3 80)))
  (anyOf (hit 3 81) (splitX (hit 3 85) (hit 4 4))))) (splitY (anyOf (splitX (splitY (hit 3
  54) (hit 3 57)) (splitY (splitX (hit 3 83) (hit 4 2)) (splitX (hit 3 84) (hit 4 3))))
  (splitY (splitX (anyOf (hit 3 54) (splitY (hit 3 55) (hit 3 56))) (anyOf (hit 3 77) (splitY
  (hit 3 78) (hit 3 79)))) (anyOf (hit 3 51) (splitX (hit 3 57) (anyOf (hit 3 80) (splitX
  (hit 3 84) (hit 4 3))))))) (anyOf (hit 3 52) (splitX (anyOf (hit 3 58) (splitY (anyOf (hit
  3 59) (splitX (hit 3 61) (hit 3 67))) (anyOf (hit 3 60) (splitY (splitX (hit 3 62) (hit 3
  68)) (splitX (splitY (hit 3 63) (anyOf (hit 3 64) (splitX (hit 3 65) (hit 3 66)))) (anyOf
  (hit 3 69) (splitY (splitX (hit 3 70) (hit 3 72)) (splitX (hit 3 71) (splitY (hit 3 73)
  (splitY (hit 3 74) (splitY (hit 3 75) (hit 3 76)))))))))))) (anyOf (anyOf (hit 3 81)
  (splitX (splitY (hit 3 86) (anyOf (hit 3 87) (splitY (splitX (hit 3 88) (hit 3 93)) (splitX
  (splitY (hit 3 89) (hit 3 90)) (splitY (hit 3 95) (splitX (hit 4 0) (hit 4 1))))))) (splitY
  (hit 4 5) (anyOf (hit 4 6) (splitY (hit 4 7) (hit 4 8)))))) (splitY (splitX (hit 3 86) (hit
  4 5)) (splitX (splitY (splitX (hit 3 88) (hit 3 93)) (splitX (splitX (hit 3 91) (hit 3 92))
  (hit 3 94))) (splitY (hit 4 7) (hit 4 8)))))))))) (hit 4 9))) (splitY (splitX (splitY
  (splitX (hit 3 48) (hit 3 50)) (hit 3 45)) (hit 4 10)) (hit 3 42))) (hit 4 15))) (splitY
  (anyOf (hit 3 32) (splitY (anyOf (anyOf (hit 3 33) (splitX (anyOf (splitX (splitY (hit 3
  43) (hit 3 44)) (hit 4 11)) (splitY (hit 3 39) (splitX (hit 3 44) (hit 4 12)))) (hit 4
  16))) (splitY (hit 3 34) (anyOf (splitX (anyOf (splitX (hit 3 44) (hit 4 12)) (splitY (hit
  3 40) (hit 3 41))) (hit 4 17)) (splitY (hit 3 35) (splitX (hit 3 41) (hit 4 18)))))) (anyOf
  (hit 3 36) (splitX (splitX (hit 3 45) (hit 4 13)) (hit 4 19))))) (anyOf (hit 3 37) (splitX
  (anyOf (hit 3 42) (splitX (splitX (hit 3 49) (hit 3 52)) (hit 4 14))) (hit 4 20)))))

private def path2_075 : Route :=
  (anyOf (anyOf (hit 4 21) (splitX (anyOf (anyOf (hit 4 26) (splitX (anyOf (splitX (anyOf
  (hit 4 37) (splitY (hit 4 38) (hit 4 43))) (anyOf (splitX (hit 4 48) (splitY (anyOf (hit 4
  54) (splitY (splitX (hit 4 61) (anyOf (hit 4 76) (splitY (hit 4 77) (hit 4 78)))) (splitX
  (hit 4 66) (hit 4 81)))) (anyOf (anyOf (hit 4 59) (splitX (hit 4 67) (hit 4 82))) (splitY
  (splitX (hit 4 68) (splitX (splitX (splitX (hit 4 89) (hit 4 90)) (hit 4 91)) (splitX (hit
  5 0) (hit 5 2)))) (splitX (hit 4 69) (splitX (splitY (hit 4 84) (hit 4 85)) (splitY (hit 4
  94) (hit 4 95)))))))) (splitY (anyOf (splitX (hit 4 49) (splitY (hit 4 55) (hit 4 58)))
  (splitY (splitX (hit 4 50) (splitY (hit 4 56) (hit 4 57))) (splitX (hit 4 52) (splitX (hit
  4 66) (hit 4 81))))) (splitX (hit 4 53) (splitY (anyOf (hit 4 60) (splitX (hit 4 68) (hit 4
  83))) (splitX (anyOf (hit 4 69) (splitY (splitX (hit 4 70) (hit 4 73)) (splitX (splitX (hit
  4 71) (hit 4 72)) (splitX (hit 4 74) (hit 4 75))))) (splitX (splitX (anyOf (hit 4 86)
  (splitY (hit 4 87) (hit 4 88))) (hit 4 92)) (anyOf (hit 4 93) (splitY (hit 4 94) (splitX
  (hit 5 1) (hit 5 3))))))))))) (splitY (splitY (splitX (hit 4 39) (splitY (hit 4 44) (splitX
  (hit 4 51) (splitX (hit 4 63) (hit 4 78))))) (hit 4 35)) (hit 4 36))) (anyOf (hit 5 4)
  (splitY (anyOf (hit 5 5) (splitY (anyOf (hit 5 6) (splitY (hit 5 7) (hit 5 8))) (hit 5
  10))) (hit 5 11))))) (splitY (hit 4 27) (hit 4 30))) (anyOf (hit 5 12) (splitY (splitY
  (anyOf (hit 5 13) (splitY (hit 5 14) (hit 5 15))) (hit 5 17)) (hit 5 18))))) (splitY (anyOf
  (splitX (anyOf (splitX (splitX (splitY (hit 4 39) (hit 4 42)) (splitY (splitX (hit 4 50)
  (splitY (splitX (hit 4 62) (hit 4 77)) (splitX (splitY (hit 4 64) (hit 4 65)) (splitY (hit
  4 79) (hit 4 80))))) (hit 4 46))) (splitY (splitY (hit 5 7) (hit 5 8)) (hit 5 10))) (splitY
  (splitX (splitX (hit 4 39) (splitY (hit 4 44) (splitX (hit 4 51) (hit 4 57)))) (hit 5 6))
  (hit 4 29))) (splitY (anyOf (hit 5 13) (splitY (hit 5 14) (hit 5 15))) (hit 5 17))) (splitY
  (anyOf (splitX (splitX (anyOf (hit 4 31) (splitY (hit 4 32) (splitX (hit 4 40) (splitX (hit
  4 51) (hit 4 57))))) (hit 5 6)) (hit 5 13)) (splitY (anyOf (hit 4 22) (splitX (splitX (hit
  4 32) (hit 5 7)) (hit 5 14))) (anyOf (splitX (anyOf (splitX (splitY (hit 4 33) (anyOf (hit
  4 34) (splitX (hit 4 41) (hit 4 45)))) (hit 5 8)) (splitY (hit 4 28) (splitX (hit 4 34)
  (hit 5 9)))) (hit 5 15)) (splitY (hit 4 23) (splitX (splitX (hit 4 34) (hit 5 9)) (hit 5
  16)))))) (anyOf (hit 4 24) (splitX (splitX (hit 4 35) (hit 5 10)) (hit 5 17))))) (anyOf
  (hit 4 25) (splitX (splitX (anyOf (hit 4 36) (splitX (hit 4 43) (anyOf (hit 4 47) (splitX
  (hit 4 53) (splitX (splitY (hit 4 68) (hit 4 69)) (hit 4 82)))))) (hit 5 11)) (hit 5
  18)))))

private def path2_076 : Route :=
  (anyOf (anyOf (hit 5 19) (splitX (anyOf (anyOf (hit 5 24) (splitX (anyOf (hit 5 28) (splitX
  (anyOf (hit 5 35) (splitY (hit 5 36) (hit 5 41))) (anyOf (splitX (hit 5 48) (splitY (splitX
  (hit 5 59) (splitY (hit 5 66) (hit 5 69))) (hit 5 58))) (splitY (splitX (hit 5 49) (splitX
  (hit 5 59) (splitY (hit 5 66) (hit 5 69)))) (splitX (hit 5 54) (splitX (hit 5 63) (splitY
  (hit 5 70) (hit 5 71)))))))) (hit 5 87))) (splitY (splitX (splitX (hit 5 36) (splitY (hit 5
  42) (hit 5 46))) (hit 5 88)) (hit 5 27))) (anyOf (hit 6 1) (splitY (hit 6 2) (hit 6 11)))))
  (splitY (anyOf (splitX (splitX (splitX (hit 5 36) (splitY (hit 5 42) (hit 5 46))) (hit 5
  88)) (splitY (hit 6 3) (hit 6 10))) (splitY (anyOf (splitX (anyOf (splitX (anyOf (splitX
  (splitY (hit 5 37) (hit 5 38)) (anyOf (splitX (splitY (hit 5 50) (hit 5 51)) (splitY (hit 5
  55) (splitX (hit 5 60) (splitY (splitX (hit 5 72) (hit 5 78)) (splitX (hit 5 73) (splitY
  (splitY (hit 5 79) (hit 5 80)) (splitY (hit 5 81) (hit 5 82)))))))) (splitY (hit 5 43)
  (splitX (hit 5 51) (splitY (hit 5 56) (splitX (hit 5 61) (splitY (hit 5 67) (hit 5
  68)))))))) (splitY (hit 5 29) (splitX (hit 5 38) (splitX (hit 5 51) (splitY (hit 5 56) (hit
  5 57)))))) (splitY (hit 5 89) (anyOf (hit 5 90) (splitY (hit 5 91) (hit 5 92))))) (splitY
  (hit 5 25) (splitX (splitY (hit 5 30) (hit 5 31)) (hit 5 90)))) (splitY (hit 6 4) (anyOf
  (hit 6 5) (splitY (hit 6 6) (anyOf (hit 6 7) (splitY (hit 6 8) (hit 6 9))))))) (splitY (hit
  5 20) (anyOf (splitX (anyOf (splitX (anyOf (splitX (hit 5 38) (splitY (hit 5 44) (splitX
  (hit 5 52) (hit 5 57)))) (splitY (hit 5 30) (splitX (hit 5 39) (splitX (hit 5 52) (hit 5
  57))))) (hit 5 90)) (splitY (hit 5 26) (splitX (splitX (hit 5 39) (hit 5 45)) (hit 5 92))))
  (anyOf (hit 6 5) (splitY (hit 6 6) (hit 6 7)))) (splitY (anyOf (hit 5 21) (splitX (splitX
  (hit 5 30) (hit 5 91)) (hit 6 6))) (splitX (splitX (anyOf (anyOf (hit 5 31) (splitX (hit 5
  39) (hit 5 45))) (splitY (hit 5 32) (hit 5 33))) (hit 5 92)) (hit 6 7)))))) (anyOf (hit 5
  22) (splitX (splitX (splitX (hit 5 40) (splitX (hit 5 53) (splitX (hit 5 62) (splitX (hit 5
  74) (hit 5 83))))) (hit 5 93)) (splitX (splitY (hit 6 12) (hit 6 13)) (splitY (splitX (hit
  6 18) (splitY (hit 6 25) (hit 6 26))) (splitX (hit 6 19) (splitY (hit 6 27) (hit 6
  28))))))))) (anyOf (hit 5 23) (splitX (splitX (anyOf (hit 5 34) (splitX (hit 5 41) (anyOf
  (hit 5 47) (splitX (hit 5 54) (splitY (splitX (hit 5 64) (splitX (hit 5 75) (hit 5 84)))
  (splitX (hit 5 65) (splitX (splitY (hit 5 76) (hit 5 77)) (splitY (hit 5 85) (hit 5
  86))))))))) (anyOf (hit 5 94) (splitY (hit 5 95) (hit 6 0)))) (anyOf (hit 6 11) (splitY
  (splitX (splitY (hit 6 14) (hit 6 15)) (splitX (splitY (hit 6 20) (splitY (hit 6 21) (hit 6
  22))) (splitY (splitY (splitX (hit 6 32) (splitX (hit 6 38) (hit 6 40))) (splitX (hit 6 33)
  (hit 6 36))) (splitY (splitX (hit 6 34) (splitX (hit 6 39) (splitX (hit 6 41) (splitX (hit
  6 42) (hit 6 43))))) (splitX (hit 6 35) (hit 6 37)))))) (splitX (splitY (hit 6 16) (hit 6
  17)) (splitY (splitX (hit 6 23) (hit 6 29)) (splitX (hit 6 24) (splitY (hit 6 30) (hit 6
  31)))))))))))

private def path2_077 : Route :=
  (anyOf (anyOf (hit 6 44) (splitX (anyOf (anyOf (hit 6 48) (splitX (anyOf (hit 6 52) (splitY
  (splitX (hit 6 63) (anyOf (hit 6 73) (splitX (hit 6 80) (splitY (hit 6 87) (hit 6 91)))))
  (anyOf (hit 6 62) (splitX (hit 6 70) (splitX (hit 6 86) (splitX (hit 7 1) (splitY (hit 7 7)
  (hit 7 8)))))))) (anyOf (hit 7 13) (splitY (hit 7 14) (hit 7 21))))) (splitY (splitX (hit 6
  53) (hit 7 14)) (hit 6 51))) (hit 7 22))) (splitY (anyOf (splitX (splitY (splitX (hit 6 54)
  (hit 7 15)) (hit 6 50)) (hit 7 23)) (splitY (anyOf (splitX (anyOf (splitX (splitY (hit 6
  55) (anyOf (splitX (hit 6 65) (splitX (hit 6 81) (splitY (hit 6 88) (splitX (hit 6 94) (hit
  7 2))))) (splitY (splitX (hit 6 66) (splitX (hit 6 82) (hit 6 88))) (splitX (hit 6 67)
  (splitX (hit 6 83) (splitY (hit 6 89) (splitX (hit 6 95) (splitY (hit 7 5) (hit 7
  6))))))))) (anyOf (hit 7 15) (splitY (hit 7 16) (hit 7 17)))) (splitY (splitX (splitX (hit
  6 64) (hit 6 74)) (hit 7 16)) (splitX (splitX (splitY (hit 6 66) (hit 6 67)) (splitY (hit 6
  75) (splitX (hit 6 83) (splitX (hit 6 94) (splitY (hit 7 3) (splitY (hit 7 5) (splitX (hit
  7 9) (hit 7 11)))))))) (hit 7 17)))) (anyOf (hit 7 24) (splitY (hit 7 25) (hit 7 26))))
  (splitY (anyOf (hit 6 45) (splitX (splitX (hit 6 55) (hit 7 16)) (hit 7 25))) (anyOf
  (splitX (anyOf (splitX (anyOf (splitX (hit 6 65) (splitY (hit 6 75) (splitX (hit 6 83)
  (splitY (hit 6 89) (splitX (hit 6 95) (splitY (hit 7 5) (hit 7 6))))))) (splitY (hit 6 56)
  (splitX (hit 6 67) (anyOf (anyOf (hit 6 76) (splitX (hit 6 83) (splitY (hit 6 89) (splitX
  (hit 6 95) (hit 7 4))))) (splitY (hit 6 77) (splitX (hit 6 84) (hit 6 90))))))) (anyOf (hit
  7 17) (splitY (hit 7 18) (hit 7 19)))) (splitY (splitX (hit 6 56) (hit 7 18)) (splitX
  (splitY (hit 6 57) (splitX (hit 6 68) (hit 6 78))) (hit 7 19)))) (anyOf (hit 7 26) (splitY
  (hit 7 27) (hit 7 28)))) (splitY (splitX (anyOf (hit 6 49) (splitX (hit 6 56) (hit 7 18)))
  (hit 7 27)) (splitX (splitX (splitY (hit 6 57) (anyOf (anyOf (hit 6 58) (splitX (hit 6 68)
  (hit 6 78))) (splitY (hit 6 59) (hit 6 60)))) (hit 7 19)) (anyOf (hit 7 28) (splitY (hit 7
  29) (hit 7 30)))))))) (anyOf (hit 6 46) (splitX (splitX (anyOf (hit 6 61) (splitX (hit 6
  69) (splitX (hit 6 85) (splitX (hit 7 0) (splitX (hit 7 10) (hit 7 12)))))) (hit 7 20))
  (hit 7 31))))) (anyOf (hit 6 47) (splitX (anyOf (hit 6 51) (splitX (anyOf (hit 6 62)
  (splitX (anyOf (hit 6 70) (splitY (hit 6 71) (hit 6 72))) (anyOf (hit 6 79) (splitX (hit 6
  86) (splitY (hit 6 92) (hit 6 93)))))) (hit 7 21))) (hit 7 32)))))

private def path2_078 : Route :=
  (anyOf (anyOf (hit 7 33) (splitX (anyOf (anyOf (hit 7 37) (splitX (anyOf (anyOf (hit 7 40)
  (splitX (hit 7 48) (hit 7 61))) (splitY (splitY (splitX (hit 7 50) (splitY (hit 7 64) (hit
  7 65))) (hit 7 46)) (hit 7 47))) (anyOf (hit 8 12) (splitY (splitY (hit 8 14) (hit 8 21))
  (hit 8 22))))) (splitY (splitX (splitX (hit 7 49) (splitY (hit 7 63) (hit 7 72))) (hit 8
  13)) (splitX (hit 7 47) (hit 8 22)))) (anyOf (hit 8 25) (splitY (anyOf (hit 8 26) (splitY
  (splitY (hit 8 28) (hit 8 29)) (hit 8 34))) (hit 8 35))))) (splitY (anyOf (splitX (splitX
  (anyOf (hit 7 41) (splitX (hit 7 49) (hit 7 62))) (hit 8 13)) (hit 8 26)) (splitY (anyOf
  (splitX (anyOf (splitX (hit 7 42) (hit 8 14)) (splitY (anyOf (hit 7 38) (splitX (hit 7 43)
  (hit 8 15))) (splitX (anyOf (splitX (hit 7 52) (splitY (hit 7 66) (hit 7 67))) (splitY
  (splitX (hit 7 53) (splitX (hit 7 76) (splitX (hit 7 87) (hit 7 91)))) (splitX (hit 7 54)
  (splitY (hit 7 68) (splitX (hit 7 79) (splitX (hit 7 88) (splitY (splitY (hit 7 94) (hit 7
  95)) (splitY (hit 8 1) (hit 8 2))))))))) (hit 8 16)))) (anyOf (hit 8 27) (splitY (hit 8 28)
  (hit 8 29)))) (splitY (anyOf (hit 7 34) (splitX (anyOf (hit 7 38) (splitX (anyOf (hit 7 43)
  (splitX (hit 7 51) (hit 7 64))) (hit 8 15))) (hit 8 28))) (anyOf (splitX (anyOf (splitX
  (splitY (hit 7 44) (splitX (hit 7 54) (anyOf (splitX (hit 7 77) (splitY (hit 7 83) (splitX
  (hit 7 88) (anyOf (hit 7 92) (splitY (splitY (hit 7 94) (splitX (hit 8 3) (splitX (hit 8 6)
  (hit 8 9)))) (splitY (hit 8 1) (hit 8 2))))))) (splitY (anyOf (hit 7 68) (splitX (hit 7 78)
  (hit 7 83))) (splitX (anyOf (hit 7 79) (splitY (hit 7 80) (hit 7 81))) (anyOf (splitX (hit
  7 88) (splitY (hit 7 93) (hit 8 0))) (splitY (splitX (hit 7 89) (splitY (hit 7 94) (splitX
  (hit 8 3) (splitX (hit 8 6) (hit 8 9))))) (splitX (hit 7 90) (splitY (splitX (splitX (hit 8
  4) (hit 8 5)) (splitX (splitY (hit 8 7) (hit 8 8)) (splitY (hit 8 10) (hit 8 11)))) (hit 8
  2)))))))))) (anyOf (hit 8 16) (splitY (hit 8 17) (hit 8 18)))) (splitY (splitX (hit 7 44)
  (hit 8 17)) (splitX (splitX (hit 7 54) (splitY (hit 7 68) (hit 7 69))) (hit 8 18)))) (anyOf
  (hit 8 29) (splitY (hit 8 30) (hit 8 31)))) (splitY (splitX (splitX (anyOf (hit 7 44)
  (splitX (hit 7 53) (hit 7 66))) (hit 8 17)) (hit 8 30)) (splitX (splitX (splitY (anyOf (hit
  7 45) (splitX (hit 7 55) (hit 7 68))) (splitX (hit 7 56) (anyOf (hit 7 69) (splitY (anyOf
  (hit 7 70) (splitX (hit 7 80) (hit 7 84))) (anyOf (hit 7 71) (splitX (hit 7 81) (hit 7
  85))))))) (anyOf (hit 8 18) (splitY (hit 8 19) (hit 8 20)))) (anyOf (hit 8 31) (splitY (hit
  8 32) (hit 8 33)))))))) (anyOf (hit 7 35) (splitX (splitX (anyOf (hit 7 46) (splitX (hit 7
  57) (hit 7 72))) (hit 8 21)) (hit 8 34))))) (anyOf (hit 7 36) (splitX (anyOf (hit 7 39)
  (splitX (anyOf (hit 7 47) (splitX (anyOf (hit 7 58) (splitY (hit 7 59) (hit 7 60))) (anyOf
  (anyOf (hit 7 73) (splitX (hit 7 82) (hit 7 86))) (splitY (hit 7 74) (hit 7 75))))) (anyOf
  (hit 8 22) (splitY (hit 8 23) (hit 8 24))))) (anyOf (hit 8 35) (splitY (hit 8 36) (hit 8
  37)))))))

private def path2_079 : Route :=
  (anyOf (anyOf (hit 8 38) (splitX (splitX (anyOf (anyOf (hit 8 46) (splitX (hit 8 55) (anyOf
  (hit 8 69) (splitX (hit 8 84) (hit 9 2))))) (splitY (splitY (splitX (splitY (hit 8 57) (hit
  8 58)) (splitY (hit 8 71) (splitY (hit 8 72) (hit 8 73)))) (hit 8 53)) (hit 8 54))) (anyOf
  (hit 9 56) (splitY (splitY (splitY (hit 9 59) (hit 9 60)) (hit 9 84)) (hit 9 85)))) (anyOf
  (hit 9 89) (splitY (anyOf (hit 9 90) (splitY (splitY (hit 9 92) (splitY (hit 9 94) (hit 9
  95))) (hit 10 14))) (hit 10 15))))) (splitY (anyOf (splitX (splitX (anyOf (hit 8 47)
  (splitX (hit 8 56) (splitY (anyOf (hit 8 70) (splitX (hit 8 85) (hit 9 3))) (hit 8 81))))
  (anyOf (hit 9 57) (splitY (hit 9 58) (hit 9 84)))) (anyOf (hit 9 90) (splitY (splitY (anyOf
  (hit 9 92) (splitX (hit 10 20) (hit 10 27))) (anyOf (hit 9 93) (splitY (hit 9 94) (hit 9
  95)))) (anyOf (hit 10 14) (splitX (hit 10 26) (hit 10 33)))))) (splitY (anyOf (splitX
  (anyOf (splitX (hit 8 48) (hit 9 58)) (splitY (hit 8 43) (splitX (hit 8 50) (hit 9 60))))
  (anyOf (hit 9 91) (splitY (hit 9 92) (hit 9 93)))) (splitY (anyOf (hit 8 39) (splitX (anyOf
  (hit 8 43) (splitX (anyOf (hit 8 49) (splitX (hit 8 57) (anyOf (hit 8 71) (splitX (hit 8
  86) (hit 9 4))))) (hit 9 59))) (hit 9 92))) (anyOf (splitX (splitX (splitY (anyOf (hit 8
  51) (splitX (hit 8 59) (anyOf (hit 8 72) (splitX (hit 8 87) (splitX (hit 9 17) (splitY (hit
  9 24) (hit 9 25))))))) (splitX (hit 8 60) (splitY (anyOf (hit 8 74) (splitX (hit 8 88)
  (splitX (hit 9 18) (hit 9 26)))) (anyOf (hit 8 75) (splitX (hit 8 89) (splitY (anyOf (hit 9
  7) (splitY (hit 9 8) (splitX (hit 9 20) (splitX (hit 9 30) (splitY (hit 9 38) (hit 9
  39)))))) (splitX (anyOf (hit 9 21) (splitY (hit 9 22) (hit 9 23))) (splitY (anyOf (hit 9
  28) (splitX (splitX (hit 9 35) (splitY (hit 9 36) (hit 9 37))) (splitX (splitY (hit 9 43)
  (splitX (hit 9 46) (hit 9 50))) (splitY (hit 9 54) (hit 9 55))))) (hit 9 29))))))))) (anyOf
  (hit 9 60) (splitY (hit 9 61) (anyOf (hit 9 62) (splitY (hit 9 63) (splitY (hit 9 65)
  (splitY (hit 9 74) (hit 9 79)))))))) (splitY (hit 9 94) (anyOf (hit 9 95) (splitY (hit 10
  0) (splitY (anyOf (hit 10 2) (splitY (hit 10 3) (hit 10 4))) (anyOf (hit 10 7) (splitY
  (splitX (hit 10 23) (hit 10 30)) (hit 10 11)))))))) (splitY (anyOf (hit 8 40) (splitX
  (splitX (anyOf (hit 8 51) (splitX (hit 8 59) (anyOf (hit 8 72) (splitX (hit 8 87) (hit 9
  5))))) (hit 9 61)) (hit 9 94))) (anyOf (splitX (splitX (anyOf (splitX (anyOf (hit 8 60)
  (splitY (hit 8 61) (splitY (hit 8 63) (hit 8 64)))) (splitY (anyOf (hit 8 74) (splitX (hit
  8 88) (hit 9 6))) (splitX (splitY (hit 8 90) (anyOf (hit 8 92) (splitY (hit 8 93) (hit 8
  94)))) (splitY (splitX (hit 9 19) (splitY (hit 9 27) (splitX (anyOf (hit 9 30) (splitY (hit
  9 31) (hit 9 32))) (splitY (anyOf (hit 9 38) (splitX (splitX (hit 9 44) (splitY (hit 9 47)
  (hit 9 48))) (hit 9 51))) (anyOf (hit 9 39) (splitX (splitX (hit 9 45) (hit 9 49)) (hit 9
  52))))))) (splitX (hit 9 21) (splitY (splitX (hit 9 33) (splitX (hit 9 42) (hit 9 53)))
  (anyOf (hit 9 29) (splitX (hit 9 34) (splitY (hit 9 40) (hit 9 41)))))))))) (splitY (anyOf
  (hit 8 52) (splitX (hit 8 61) (hit 8 74))) (splitX (anyOf (hit 8 62) (splitY (hit 8 63)
  (hit 8 64))) (splitY (anyOf (anyOf (hit 8 76) (splitX (hit 8 90) (splitY (hit 9 8) (hit 9
  9)))) (splitY (hit 8 77) (splitX (hit 8 91) (hit 9 9)))) (anyOf (anyOf (hit 8 78) (splitX
  (hit 8 92) (anyOf (hit 9 10) (splitY (hit 9 11) (hit 9 12))))) (splitY (splitX (hit 8 93)
  (hit 9 11)) (anyOf (hit 8 80) (splitX (hit 8 94) (hit 9 12))))))))) (splitY (hit 9 63)
  (anyOf (hit 9 64) (splitY (anyOf (hit 9 65) (splitY (hit 9 66) (anyOf (hit 9 67) (splitY
  (hit 9 68) (anyOf (hit 9 69) (splitY (hit 9 70) (splitY (hit 9 71) (hit 9 72)))))))) (anyOf
  (hit 9 73) (splitY (anyOf (hit 9 74) (splitY (hit 9 75) (anyOf (hit 9 76) (splitY (hit 9
  77) (hit 9 78))))) (anyOf (hit 9 79) (splitY (hit 9 80) (anyOf (hit 9 81) (splitY (hit 9
  82) (hit 9 83))))))))))) (splitY (hit 10 0) (anyOf (hit 10 1) (splitY (anyOf (hit 10 2)
  (splitY (hit 10 3) (anyOf (hit 10 4) (splitY (anyOf (hit 10 5) (splitX (hit 10 21) (hit 10
  28))) (anyOf (hit 10 6) (splitX (hit 10 22) (hit 10 29))))))) (anyOf (hit 10 7) (splitY
  (anyOf (anyOf (hit 10 8) (splitX (hit 10 23) (hit 10 30))) (splitY (hit 10 9) (anyOf (hit
  10 10) (splitX (hit 10 24) (hit 10 31))))) (anyOf (hit 10 11) (splitY (hit 10 12) (anyOf
  (hit 10 13) (splitX (hit 10 25) (hit 10 32))))))))))) (splitY (splitX (splitX (splitX (hit
  8 61) (hit 8 74)) (hit 9 63)) (hit 10 0)) (splitX (splitX (splitX (splitY (hit 8 63) (hit 8
  64)) (splitY (splitY (hit 8 77) (splitX (hit 8 91) (hit 9 9))) (splitY (hit 8 79) (splitX
  (hit 8 94) (hit 9 12))))) (splitY (splitY (hit 9 66) (hit 9 67)) (splitY (hit 9 74) (hit 9
  79)))) (splitY (splitY (hit 10 3) (hit 10 4)) (splitY (hit 10 8) (hit 10 11))))))))))
  (anyOf (hit 8 41) (splitX (anyOf (hit 8 44) (splitX (anyOf (hit 8 53) (splitX (hit 8 65)
  (anyOf (hit 8 81) (splitX (hit 8 95) (hit 9 13))))) (hit 9 84))) (hit 10 14))))) (anyOf
  (hit 8 42) (splitX (anyOf (hit 8 45) (splitX (anyOf (hit 8 54) (splitX (anyOf (hit 8 66)
  (splitY (hit 8 67) (hit 8 68))) (anyOf (anyOf (hit 8 82) (splitX (hit 9 0) (anyOf (hit 9
  14) (splitY (hit 9 15) (hit 9 16))))) (splitY (hit 8 83) (splitX (hit 9 1) (hit 9 16))))))
  (anyOf (hit 9 85) (splitY (hit 9 86) (splitY (hit 9 87) (hit 9 88)))))) (anyOf (hit 10 15)
  (splitY (hit 10 16) (anyOf (hit 10 17) (splitY (hit 10 18) (hit 10 19)))))))))

private def path2_080 : Route :=
  (anyOf (anyOf (hit 10 34) (splitX (splitX (anyOf (anyOf (hit 10 41) (splitX (hit 10 50)
  (anyOf (hit 10 75) (splitX (hit 10 86) (hit 11 9))))) (splitY (hit 10 42) (hit 10 48)))
  (hit 12 9)) (hit 12 38))) (splitY (anyOf (splitX (splitX (splitY (anyOf (anyOf (hit 10 43)
  (splitX (hit 10 51) (hit 10 76))) (splitY (hit 10 44) (splitX (splitY (hit 10 54) (hit 10
  55)) (splitY (hit 10 79) (splitX (hit 10 89) (hit 11 12)))))) (hit 10 47)) (anyOf (hit 12
  10) (splitY (splitY (hit 12 12) (splitY (hit 12 14) (hit 12 15))) (hit 12 32)))) (anyOf
  (hit 12 39) (splitY (splitY (hit 12 41) (splitY (hit 12 45) (hit 12 48))) (hit 12 68))))
  (splitY (anyOf (splitX (splitX (anyOf (splitX (hit 10 51) (hit 10 76)) (splitY (hit 10 44)
  (splitX (hit 10 53) (hit 10 78)))) (hit 12 11)) (anyOf (hit 12 40) (splitY (hit 12 41) (hit
  12 44)))) (splitY (anyOf (hit 10 35) (splitX (anyOf (hit 10 38) (splitX (anyOf (hit 10 44)
  (splitX (hit 10 52) (anyOf (hit 10 77) (splitX (hit 10 87) (anyOf (hit 11 10) (splitX (hit
  11 25) (splitX (hit 11 51) (hit 11 70)))))))) (hit 12 12))) (anyOf (hit 12 41) (splitY (hit
  12 42) (hit 12 43))))) (anyOf (splitX (splitX (splitY (anyOf (hit 10 45) (splitX (hit 10
  54) (hit 10 79))) (splitX (anyOf (hit 10 55) (splitY (hit 10 56) (splitY (hit 10 58) (hit
  10 63)))) (anyOf (hit 10 80) (splitY (hit 10 81) (splitX (hit 10 91) (splitY (anyOf (hit 11
  14) (splitX (hit 11 27) (splitY (hit 11 42) (hit 11 43)))) (anyOf (hit 11 18) (splitX (hit
  11 32) (splitY (splitX (splitX (hit 11 58) (splitY (hit 11 62) (hit 11 63))) (splitX
  (splitY (hit 11 80) (hit 11 81)) (hit 12 5))) (hit 11 45)))))))))) (anyOf (hit 12 13)
  (splitY (hit 12 14) (hit 12 15)))) (anyOf (hit 12 44) (splitY (hit 12 45) (splitY (hit 12
  49) (splitY (hit 12 50) (anyOf (hit 12 57) (splitY (hit 12 58) (hit 12 63)))))))) (splitY
  (splitX (splitX (anyOf (hit 10 45) (splitX (hit 10 54) (anyOf (hit 10 79) (splitX (hit 10
  88) (anyOf (hit 11 11) (splitX (hit 11 26) (hit 11 41))))))) (hit 12 14)) (anyOf (hit 12
  45) (splitY (hit 12 46) (hit 12 47)))) (anyOf (splitX (splitX (anyOf (splitX (splitY (hit
  10 56) (splitY (hit 10 58) (hit 10 63))) (splitY (splitX (hit 10 90) (hit 11 13)) (splitX
  (hit 10 91) (splitY (splitX (hit 11 27) (splitY (hit 11 42) (splitX (splitX (hit 11 57)
  (splitY (splitX (splitY (hit 11 65) (hit 11 66)) (hit 11 68)) (hit 11 61))) (splitX (splitY
  (splitX (hit 11 83) (splitY (hit 11 88) (hit 11 89))) (hit 11 79)) (splitY (hit 12 3) (hit
  12 4)))))) (splitX (hit 11 32) (splitY (splitX (hit 11 53) (splitX (splitX (hit 11 85) (hit
  11 91)) (hit 12 5))) (hit 11 45))))))) (splitY (anyOf (hit 10 46) (splitX (hit 10 56) (hit
  10 81))) (splitX (anyOf (hit 10 57) (splitY (splitY (hit 10 59) (anyOf (hit 10 60) (splitY
  (hit 10 61) (hit 10 62)))) (splitY (anyOf (hit 10 64) (splitY (hit 10 65) (hit 10 66)))
  (splitY (hit 10 68) (hit 10 69))))) (anyOf (splitX (splitY (hit 10 92) (splitY (hit 11 0)
  (hit 11 3))) (splitY (splitX (splitY (hit 11 28) (splitY (hit 11 30) (hit 11 31))) (splitY
  (hit 11 42) (splitX (splitX (hit 11 57) (splitY (hit 11 60) (hit 11 61))) (splitX (splitY
  (splitX (hit 11 83) (splitY (hit 11 88) (hit 11 89))) (splitX (hit 11 84) (splitY (hit 11
  90) (splitX (hit 11 95) (hit 12 1))))) (splitY (hit 12 3) (hit 12 4)))))) (splitX (splitY
  (hit 11 33) (hit 11 35)) (splitY (splitX (splitX (hit 11 58) (splitY (hit 11 62) (hit 11
  63))) (splitX (splitY (hit 11 80) (splitX (hit 11 86) (splitY (hit 11 92) (hit 11 93))))
  (splitY (hit 12 6) (hit 12 7)))) (splitX (splitX (hit 11 59) (splitY (hit 11 64) (splitX
  (hit 11 67) (hit 11 69)))) (splitX (splitY (hit 11 82) (splitX (hit 11 87) (splitY (hit 11
  94) (splitX (hit 12 0) (hit 12 2))))) (hit 12 8))))))) (splitY (splitX (hit 10 92) (anyOf
  (hit 11 14) (splitY (hit 11 15) (splitX (hit 11 29) (splitX (hit 11 52) (splitY (hit 11 72)
  (hit 11 73))))))) (splitX (hit 10 95) (anyOf (hit 11 18) (splitY (splitX (hit 11 33)
  (splitX (hit 11 53) (hit 11 74))) (splitX (hit 11 35) (splitY (hit 11 46) (splitX (hit 11
  54) (hit 11 75)))))))))))) (splitY (hit 12 16) (anyOf (hit 12 17) (splitY (anyOf (hit 12
  18) (splitY (hit 12 19) (splitY (hit 12 23) (hit 12 24)))) (anyOf (hit 12 25) (splitY
  (anyOf (hit 12 26) (splitY (hit 12 27) (hit 12 28))) (anyOf (hit 12 29) (splitY (hit 12 30)
  (hit 12 31))))))))) (splitY (hit 12 49) (splitY (anyOf (hit 12 50) (splitY (hit 12 51)
  (splitY (anyOf (hit 12 54) (splitX (hit 12 77) (anyOf (hit 12 81) (splitY (hit 12 82)
  (splitX (hit 12 86) (hit 12 88)))))) (anyOf (hit 12 55) (splitY (hit 12 56) (splitX (hit 12
  78) (splitX (hit 12 87) (splitY (hit 12 89) (hit 12 90))))))))) (anyOf (hit 12 57) (splitY
  (anyOf (hit 12 58) (splitY (hit 12 59) (splitX (hit 12 79) (splitY (hit 12 83) (hit 12
  84))))) (anyOf (hit 12 63) (splitY (hit 12 64) (splitY (hit 12 66) (anyOf (hit 12 67)
  (splitX (hit 12 80) (hit 12 85))))))))))) (splitY (splitX (splitX (splitX (hit 10 56)
  (anyOf (hit 10 81) (splitX (hit 10 90) (hit 11 13)))) (hit 12 16)) (hit 12 49)) (splitX
  (splitX (anyOf (splitX (splitY (hit 10 58) (hit 10 63)) (splitY (splitX (hit 10 92) (hit 11
  14)) (splitX (hit 10 95) (splitY (hit 11 19) (hit 11 22))))) (splitY (splitX (splitY (hit
  10 59) (hit 10 60)) (splitY (anyOf (hit 10 82) (splitX (hit 10 93) (splitX (hit 11 28) (hit
  11 42)))) (splitX (hit 10 94) (anyOf (splitX (hit 11 29) (anyOf (hit 11 43) (splitX (hit 11
  52) (hit 11 71)))) (splitY (hit 11 16) (hit 11 17)))))) (splitX (splitY (anyOf (hit 10 64)
  (splitY (hit 10 65) (hit 10 66))) (hit 10 67)) (splitY (splitX (anyOf (hit 11 0) (splitY
  (hit 11 1) (hit 11 2))) (anyOf (hit 11 19) (splitY (hit 11 20) (anyOf (hit 11 21) (splitX
  (hit 11 34) (hit 11 44)))))) (splitX (hit 11 3) (splitY (hit 11 23) (hit 11 24)))))))
  (splitY (anyOf (hit 12 18) (splitY (anyOf (hit 12 19) (splitY (hit 12 20) (hit 12 21)))
  (anyOf (hit 12 22) (splitY (hit 12 23) (hit 12 24))))) (anyOf (hit 12 25) (splitY (anyOf
  (hit 12 26) (splitY (hit 12 27) (hit 12 28))) (hit 12 29))))) (splitY (anyOf (hit 12 50)
  (splitY (anyOf (hit 12 51) (splitY (hit 12 52) (hit 12 53))) (splitY (hit 12 54) (hit 12
  55)))) (splitY (anyOf (hit 12 58) (splitY (hit 12 59) (anyOf (hit 12 60) (splitY (hit 12
  61) (hit 12 62))))) (anyOf (hit 12 63) (splitY (hit 12 64) (hit 12 65)))))))))))) (anyOf
  (hit 10 36) (splitX (anyOf (hit 10 39) (splitX (anyOf (hit 10 47) (splitX (hit 10 70)
  (splitX (hit 11 4) (splitX (hit 11 36) (splitX (hit 11 55) (hit 11 76)))))) (hit 12 32)))
  (anyOf (hit 12 68) (splitY (splitY (hit 12 69) (hit 12 70)) (hit 12 71))))))) (anyOf (hit
  10 37) (splitX (anyOf (hit 10 40) (splitX (anyOf (anyOf (hit 10 48) (splitX (anyOf (hit 10
  71) (splitY (hit 10 72) (splitY (hit 10 73) (hit 10 74)))) (anyOf (anyOf (hit 10 83)
  (splitX (hit 11 5) (splitX (hit 11 37) (splitY (hit 11 47) (hit 11 48))))) (splitY (hit 10
  84) (anyOf (hit 10 85) (splitX (hit 11 6) (splitX (hit 11 38) (splitX (hit 11 56) (splitY
  (hit 11 77) (hit 11 78)))))))))) (splitY (hit 10 49) (splitX (splitY (hit 10 73) (hit 10
  74)) (splitX (splitY (hit 11 7) (hit 11 8)) (splitX (splitY (hit 11 39) (hit 11 40))
  (splitY (hit 11 49) (hit 11 50))))))) (anyOf (hit 12 33) (splitY (hit 12 34) (anyOf (hit 12
  35) (splitY (hit 12 36) (hit 12 37))))))) (anyOf (hit 12 72) (splitY (hit 12 73) (anyOf
  (hit 12 74) (splitY (hit 12 75) (hit 12 76)))))))))

private def path2_081 : Route :=
  (anyOf (anyOf (hit 12 91) (splitX (anyOf (hit 12 95) (splitX (anyOf (anyOf (hit 13 5)
  (splitX (hit 13 13) (anyOf (hit 13 41) (splitX (hit 13 55) (splitY (splitY (hit 13 76) (hit
  13 89)) (hit 13 90)))))) (splitY (anyOf (splitX (hit 13 14) (splitY (hit 13 42) (hit 13
  51))) (splitY (splitX (hit 13 15) (hit 13 42)) (hit 13 10))) (hit 13 11))) (hit 14 82)))
  (anyOf (hit 15 5) (splitY (splitY (hit 15 7) (hit 15 22)) (hit 15 23))))) (splitY (anyOf
  (splitX (anyOf (hit 13 0) (splitY (anyOf (hit 13 1) (splitX (splitY (hit 13 6) (splitX (hit
  13 17) (splitY (hit 13 45) (hit 13 46)))) (hit 14 83))) (anyOf (hit 13 3) (splitX (hit 13
  10) (hit 15 2))))) (anyOf (hit 15 6) (splitY (hit 15 7) (hit 15 22)))) (splitY (anyOf
  (splitX (splitX (splitY (hit 13 6) (anyOf (splitX (anyOf (hit 13 17) (splitY (hit 13 18)
  (hit 13 19))) (anyOf (hit 13 44) (splitY (hit 13 45) (splitY (hit 13 47) (splitX (hit 13
  59) (hit 13 78)))))) (splitY (hit 13 7) (splitX (hit 13 19) (splitY (hit 13 47) (splitX
  (hit 13 59) (hit 13 78))))))) (anyOf (hit 14 83) (splitY (hit 14 84) (hit 14 85)))) (anyOf
  (hit 15 7) (splitY (hit 15 8) (anyOf (hit 15 9) (splitY (hit 15 10) (hit 15 11))))))
  (splitY (anyOf (hit 12 92) (splitX (anyOf (hit 13 2) (splitX (anyOf (hit 13 6) (splitX (hit
  13 16) (anyOf (hit 13 43) (splitX (hit 13 56) (splitX (hit 13 93) (anyOf (hit 14 13)
  (splitX (splitY (hit 14 28) (hit 14 29)) (splitY (hit 14 51) (hit 14 52))))))))) (hit 14
  84))) (hit 15 8))) (anyOf (splitX (splitX (splitY (hit 13 7) (splitX (hit 13 19) (splitY
  (hit 13 47) (splitX (hit 13 59) (splitY (hit 13 79) (splitX (hit 14 5) (splitY (hit 14 22)
  (hit 14 25)))))))) (hit 14 85)) (hit 15 9)) (splitY (splitX (splitX (anyOf (hit 13 7)
  (splitX (hit 13 18) (anyOf (hit 13 45) (splitX (hit 13 57) (anyOf (hit 13 77) (splitX (hit
  13 94) (splitY (hit 14 14) (hit 14 15)))))))) (hit 14 86)) (hit 15 10)) (anyOf (splitX
  (splitX (splitY (splitX (hit 13 20) (hit 13 47)) (splitX (anyOf (hit 13 21) (splitY (hit 13
  22) (hit 13 29))) (splitY (splitX (hit 13 60) (anyOf (splitX (hit 14 0) (splitY (hit 14 19)
  (splitX (splitY (hit 14 33) (hit 14 34)) (splitY (hit 14 54) (hit 14 55))))) (splitY (hit
  13 80) (hit 13 81)))) (splitX (hit 13 65) (anyOf (hit 13 83) (splitX (hit 14 5) (splitY
  (hit 14 22) (hit 14 25)))))))) (anyOf (hit 14 87) (splitY (hit 14 88) (hit 14 89)))) (anyOf
  (hit 15 11) (splitY (hit 15 12) (hit 15 13)))) (splitY (splitX (splitX (anyOf (hit 13 8)
  (splitX (hit 13 20) (anyOf (hit 13 47) (splitX (hit 13 58) (splitX (hit 13 95) (anyOf
  (anyOf (hit 14 16) (splitX (hit 14 30) (hit 14 53))) (splitY (hit 14 17) (hit 14 18))))))))
  (hit 14 88)) (hit 15 12)) (anyOf (splitX (splitX (splitY (anyOf (splitX (anyOf (hit 13 22)
  (splitY (hit 13 23) (anyOf (hit 13 26) (splitY (hit 13 27) (hit 13 28))))) (anyOf (splitX
  (splitY (hit 13 61) (splitY (hit 13 63) (hit 13 64))) (splitY (hit 13 80) (splitX (hit 14
  2) (splitX (splitY (hit 14 33) (splitX (hit 14 41) (hit 14 45))) (splitY (splitX (splitX
  (hit 14 64) (hit 14 71)) (hit 14 77)) (splitX (splitX (hit 14 65) (hit 14 72)) (hit 14
  78))))))) (splitY (hit 13 48) (splitX (hit 13 62) (anyOf (hit 13 81) (splitX (hit 14 2)
  (splitY (hit 14 20) (splitX (hit 14 34) (hit 14 55))))))))) (splitY (hit 13 9) (splitX
  (splitY (hit 13 27) (hit 13 28)) (splitX (hit 13 62) (splitX (hit 14 2) (splitY (hit 14 20)
  (hit 14 21))))))) (anyOf (splitX (splitY (hit 13 30) (anyOf (hit 13 33) (splitY (hit 13 34)
  (hit 13 35)))) (anyOf (splitX (splitY (hit 13 66) (hit 13 68)) (splitY (splitX (hit 14 6)
  (splitX (splitY (hit 14 35) (splitX (hit 14 42) (splitX (hit 14 47) (hit 14 49)))) (splitY
  (hit 14 56) (splitX (splitX (hit 14 66) (hit 14 73)) (hit 14 79))))) (splitX (hit 14 8)
  (splitX (splitY (hit 14 37) (splitX (hit 14 43) (splitX (hit 14 48) (hit 14 50)))) (splitY
  (hit 14 57) (splitX (splitX (hit 14 67) (hit 14 74)) (hit 14 80))))))) (splitY (splitX (hit
  13 66) (anyOf (hit 13 84) (splitX (hit 14 6) (splitY (hit 14 23) (hit 14 24))))) (splitX
  (anyOf (hit 13 68) (splitY (hit 13 69) (hit 13 70))) (anyOf (splitX (hit 14 8) (splitY (hit
  14 26) (splitX (hit 14 38) (splitX (splitY (hit 14 62) (hit 14 63)) (hit 14 80))))) (splitY
  (hit 13 87) (hit 13 88))))))) (splitY (splitX (splitY (hit 13 31) (hit 13 32)) (splitY (hit
  13 49) (splitX (hit 13 67) (splitX (hit 14 7) (splitX (hit 14 36) (splitX (splitX (hit 14
  66) (hit 14 73)) (hit 14 79))))))) (splitX (hit 13 33) (splitY (hit 13 50) (splitX (hit 13
  70) (hit 13 88))))))) (anyOf (hit 14 89) (splitY (hit 14 90) (anyOf (hit 14 93) (splitY
  (hit 14 94) (hit 15 1)))))) (splitY (anyOf (hit 15 14) (splitY (hit 15 15) (hit 15 16)))
  (anyOf (hit 15 17) (splitY (splitY (hit 15 19) (hit 15 20)) (hit 15 21))))) (splitY (splitX
  (splitX (splitY (splitX (anyOf (hit 13 23) (splitY (hit 13 24) (hit 13 25))) (splitX (hit
  13 61) (anyOf (hit 13 80) (splitX (hit 14 1) (splitX (splitY (hit 14 31) (hit 14 32))
  (splitX (splitY (hit 14 60) (hit 14 61)) (hit 14 76))))))) (splitX (splitY (hit 13 27) (hit
  13 28)) (splitX (anyOf (hit 13 62) (splitY (hit 13 63) (hit 13 64))) (splitY (anyOf (hit 13
  82) (splitX (hit 14 3) (splitX (hit 14 33) (hit 14 54)))) (splitX (hit 14 4) (hit 14
  21)))))) (splitY (hit 14 91) (hit 14 92))) (splitY (hit 15 15) (hit 15 16))) (splitX
  (splitX (splitY (splitX (anyOf (hit 13 30) (splitY (hit 13 31) (hit 13 32))) (anyOf (splitX
  (hit 13 66) (splitY (hit 13 85) (hit 13 86))) (splitY (hit 13 49) (splitX (hit 13 67) (hit
  13 86))))) (splitX (anyOf (hit 13 33) (splitY (hit 13 34) (hit 13 35))) (anyOf (splitX (hit
  13 68) (splitY (hit 13 87) (hit 13 88))) (splitY (hit 13 50) (splitX (hit 13 70) (hit 13
  88)))))) (splitY (anyOf (hit 14 94) (splitY (hit 14 95) (hit 15 0))) (hit 15 1))) (splitY
  (anyOf (hit 15 18) (splitY (hit 15 19) (hit 15 20))) (hit 15 21))))))))))) (anyOf (hit 12
  93) (splitX (splitX (anyOf (hit 13 10) (splitX (hit 13 36) (splitX (hit 13 71) (splitX (hit
  14 9) (splitX (splitX (hit 14 44) (hit 14 46)) (splitX (splitX (splitY (splitY (hit 14 68)
  (hit 14 69)) (hit 14 70)) (hit 14 75)) (hit 14 81))))))) (hit 15 2)) (hit 15 22))))) (anyOf
  (anyOf (hit 12 94) (splitX (splitX (anyOf (anyOf (hit 13 11) (splitX (hit 13 37) (anyOf
  (anyOf (hit 13 52) (splitX (hit 13 72) (splitY (hit 13 91) (hit 13 92)))) (splitY (hit 13
  53) (hit 13 54))))) (splitY (hit 13 12) (splitX (hit 13 38) (splitX (hit 13 73) (splitX
  (hit 14 10) (splitX (splitY (hit 14 39) (hit 14 40)) (splitY (hit 14 58) (hit 14 59))))))))
  (hit 15 3)) (anyOf (hit 15 23) (splitY (hit 15 24) (hit 15 25))))) (splitY (splitX (hit 13
  4) (hit 15 24)) (splitX (splitX (splitX (splitY (hit 13 39) (hit 13 40)) (splitX (splitY
  (hit 13 74) (hit 13 75)) (splitX (splitY (hit 14 11) (hit 14 12)) (splitY (hit 14 27)
  (splitX (hit 14 40) (hit 14 59)))))) (hit 15 4)) (hit 15 25))))))

private def path2_082 : Route :=
  (anyOf (anyOf (hit 15 26) (splitX (splitX (anyOf (anyOf (hit 15 31) (splitX (hit 15 37)
  (anyOf (hit 15 57) (splitX (hit 15 71) (anyOf (hit 16 3) (splitY (splitY (splitX (hit 16
  34) (hit 16 49)) (hit 16 30)) (hit 16 31))))))) (splitY (anyOf (splitX (hit 15 38) (hit 15
  58)) (splitY (anyOf (splitX (hit 15 39) (anyOf (splitX (hit 15 72) (hit 16 4)) (splitY (hit
  15 59) (splitX (hit 15 74) (hit 16 8))))) (splitY (hit 15 32) (splitX (hit 15 41) (splitY
  (hit 15 60) (splitX (hit 15 78) (hit 16 12)))))) (hit 15 34))) (anyOf (hit 15 35) (splitX
  (hit 15 55) (hit 15 66))))) (anyOf (hit 16 80) (splitY (anyOf (hit 16 81) (splitY (hit 16
  82) (hit 17 1))) (hit 17 2)))) (anyOf (hit 17 5) (splitY (splitY (anyOf (hit 17 6) (splitY
  (hit 17 7) (hit 17 8))) (hit 17 25)) (hit 17 26))))) (splitY (anyOf (hit 15 27) (splitY
  (anyOf (splitX (splitX (splitY (hit 15 32) (splitX (hit 15 41) (splitY (hit 15 60) (splitX
  (splitY (hit 15 79) (hit 15 80)) (splitY (hit 16 13) (splitY (hit 16 16) (hit 16 23)))))))
  (splitY (hit 16 83) (hit 16 84))) (splitY (hit 17 7) (hit 17 8))) (splitY (anyOf (hit 15
  28) (splitX (splitX (anyOf (hit 15 32) (splitX (hit 15 40) (anyOf (hit 15 59) (splitX (hit
  15 73) (anyOf (hit 16 5) (splitY (hit 16 6) (hit 16 7))))))) (hit 16 83)) (hit 17 7)))
  (anyOf (splitX (splitX (splitX (anyOf (hit 15 41) (splitY (hit 15 42) (hit 15 43))) (splitY
  (hit 15 60) (splitY (hit 15 61) (splitX (hit 15 80) (splitY (hit 16 16) (anyOf (hit 16 23)
  (splitX (hit 16 42) (hit 16 58)))))))) (hit 16 84)) (anyOf (hit 17 8) (splitY (hit 17 9)
  (hit 17 10)))) (splitY (splitX (splitX (splitX (hit 15 42) (anyOf (hit 15 60) (splitX
  (anyOf (hit 15 75) (splitY (hit 15 76) (hit 15 77))) (anyOf (hit 16 9) (splitY (hit 16 10)
  (hit 16 11)))))) (hit 16 85)) (hit 17 9)) (anyOf (splitX (splitX (splitY (splitX (hit 15
  44) (anyOf (hit 15 61) (splitX (hit 15 79) (hit 16 13)))) (splitX (hit 15 45) (splitY
  (splitX (hit 15 81) (splitY (hit 16 17) (anyOf (hit 16 18) (splitX (hit 16 39) (hit 16
  53))))) (splitX (hit 15 88) (splitY (hit 16 24) (hit 16 27)))))) (hit 16 86)) (anyOf (hit
  17 10) (splitY (hit 17 11) (hit 17 12)))) (splitY (splitX (splitX (splitX (hit 15 44)
  (anyOf (hit 15 61) (splitX (hit 15 79) (anyOf (anyOf (hit 16 13) (splitX (hit 16 35)
  (splitY (hit 16 50) (hit 16 51)))) (splitY (hit 16 14) (hit 16 15)))))) (hit 16 87)) (hit
  17 11)) (anyOf (splitX (splitX (splitY (anyOf (splitX (hit 15 46) (splitY (anyOf (hit 15
  62) (splitX (hit 15 82) (hit 16 17))) (splitX (anyOf (hit 15 85) (splitY (hit 15 86) (hit
  15 87))) (anyOf (anyOf (hit 16 18) (splitX (splitY (hit 16 40) (hit 16 41)) (splitY (hit 16
  54) (hit 16 57)))) (splitY (hit 16 19) (hit 16 20)))))) (splitY (splitX (hit 15 47) (hit 15
  62)) (splitX (hit 15 48) (splitX (splitY (hit 15 86) (hit 15 87)) (splitY (hit 16 19) (hit
  16 20)))))) (anyOf (splitX (hit 15 49) (splitY (splitX (hit 15 89) (anyOf (anyOf (hit 16
  24) (splitX (hit 16 43) (splitY (hit 16 59) (hit 16 60)))) (splitY (hit 16 25) (splitX (hit
  16 44) (hit 16 60))))) (splitX (anyOf (hit 15 93) (splitY (hit 15 94) (hit 15 95))) (anyOf
  (splitX (hit 16 45) (splitY (hit 16 61) (hit 16 62))) (splitY (hit 16 28) (anyOf (hit 16
  29) (splitX (hit 16 46) (hit 16 62)))))))) (splitY (splitX (splitY (hit 15 51) (hit 15 52))
  (splitY (hit 15 63) (splitX (splitY (hit 15 91) (hit 15 92)) (splitX (hit 16 44) (splitX
  (splitX (hit 16 67) (hit 16 69)) (splitX (hit 16 76) (hit 16 78))))))) (splitX (hit 15 53)
  (splitY (hit 15 64) (splitX (hit 15 95) (hit 16 29))))))) (anyOf (hit 16 88) (splitY (hit
  16 89) (anyOf (hit 16 92) (splitY (splitY (hit 16 94) (hit 16 95)) (hit 17 0)))))) (splitY
  (anyOf (hit 17 13) (splitY (hit 17 14) (hit 17 15))) (anyOf (hit 17 18) (splitY (anyOf (hit
  17 19) (splitY (hit 17 20) (hit 17 21))) (hit 17 22))))) (splitY (anyOf (splitX (splitX
  (splitY (splitX (hit 15 47) (splitX (splitY (hit 15 83) (hit 15 84)) (splitX (splitY (hit
  16 37) (hit 16 38)) (splitX (splitY (hit 16 63) (hit 16 64)) (splitY (hit 16 72) (hit 16
  73)))))) (splitX (hit 15 48) (splitY (splitX (hit 15 86) (splitX (hit 16 40) (splitY (hit
  16 55) (hit 16 56)))) (splitX (hit 15 87) (splitY (hit 16 21) (hit 16 22)))))) (splitY (hit
  16 90) (hit 16 91))) (splitY (hit 17 14) (splitY (hit 17 16) (hit 17 17)))) (splitY (splitX
  (splitX (splitX (hit 15 47) (splitX (hit 15 82) (splitX (hit 16 36) (hit 16 52)))) (hit 16
  90)) (hit 17 14)) (splitX (splitX (splitX (hit 15 48) (splitY (splitX (hit 15 86) (hit 16
  19)) (splitX (hit 15 87) (splitY (hit 16 21) (hit 16 22))))) (hit 16 91)) (hit 17 15))))
  (splitX (splitX (splitY (anyOf (splitX (hit 15 50) (splitY (hit 15 63) (splitX (hit 15 90)
  (hit 16 26)))) (splitY (hit 15 33) (splitX (hit 15 52) (splitX (hit 15 90) (splitX (hit 16
  44) (hit 16 60)))))) (splitX (hit 15 53) (splitY (hit 15 64) (splitX (hit 15 95) (hit 16
  29))))) (splitY (anyOf (hit 16 93) (splitY (hit 16 94) (hit 16 95))) (hit 17 0))) (splitY
  (splitY (hit 17 20) (hit 17 21)) (splitY (hit 17 23) (hit 17 24)))))))))))) (anyOf (hit 15
  29) (splitX (splitX (anyOf (hit 15 34) (splitX (hit 15 54) (anyOf (hit 15 65) (splitX (hit
  16 0) (splitX (hit 16 47) (splitX (splitX (hit 16 68) (splitX (hit 16 70) (hit 16 71)))
  (splitX (hit 16 77) (hit 16 79)))))))) (hit 17 1)) (hit 17 25))))) (anyOf (anyOf (hit 15
  30) (splitX (splitX (anyOf (hit 15 35) (splitX (hit 15 55) (anyOf (anyOf (hit 15 66)
  (splitX (hit 16 1) (anyOf (hit 16 31) (splitY (hit 16 32) (hit 16 33))))) (splitY (hit 15
  67) (hit 15 68))))) (hit 17 2)) (hit 17 26))) (splitY (splitX (splitX (hit 15 36) (hit 17
  3)) (hit 17 27)) (splitX (splitX (splitX (hit 15 56) (anyOf (splitX (hit 16 2) (splitX (hit
  16 48) (splitX (splitY (hit 16 65) (hit 16 66)) (splitY (hit 16 74) (hit 16 75))))) (splitY
  (hit 15 69) (hit 15 70)))) (hit 17 4)) (hit 17 28))))))

private def path2_083 : Route :=
  (anyOf (anyOf (hit 17 29) (splitX (splitX (anyOf (anyOf (hit 17 31) (splitX (hit 17 38)
  (anyOf (hit 17 57) (splitX (hit 17 69) (anyOf (hit 17 89) (splitY (splitY (splitX (hit 18
  25) (splitX (hit 18 58) (hit 18 60))) (hit 18 19)) (hit 18 20))))))) (splitY (anyOf (hit 17
  32) (splitY (splitX (hit 17 39) (anyOf (hit 17 58) (splitY (hit 17 59) (splitX (hit 17 71)
  (anyOf (hit 17 93) (splitY (hit 17 94) (hit 18 1))))))) (splitX (hit 17 54) (hit 17 65))))
  (anyOf (hit 17 36) (splitX (hit 17 55) (splitX (hit 17 87) (hit 18 20)))))) (anyOf (hit 18
  62) (splitY (splitY (hit 18 63) (hit 18 78)) (hit 18 79)))) (anyOf (hit 18 82) (splitY
  (splitY (anyOf (hit 18 83) (splitY (hit 18 84) (anyOf (hit 18 85) (splitY (hit 18 86) (hit
  18 87))))) (hit 19 8)) (anyOf (hit 19 9) (splitY (hit 19 10) (hit 19 11))))))) (splitY
  (splitY (anyOf (splitX (splitX (anyOf (splitX (splitY (hit 17 40) (hit 17 41)) (splitY (hit
  17 59) (splitY (hit 17 60) (splitX (hit 17 73) (splitY (hit 18 2) (splitX (hit 18 27) (hit
  18 42))))))) (splitY (splitX (hit 17 40) (hit 17 59)) (splitX (hit 17 41) (splitY (hit 17
  60) (splitX (hit 17 73) (splitY (hit 18 2) (splitX (hit 18 27) (hit 18 42)))))))) (splitY
  (hit 18 64) (anyOf (hit 18 65) (splitY (hit 18 66) (hit 18 67))))) (splitY (hit 18 84)
  (splitY (hit 18 86) (splitY (hit 18 88) (hit 18 89))))) (splitY (splitX (splitX (anyOf (hit
  17 33) (splitX (hit 17 40) (anyOf (hit 17 59) (splitX (hit 17 70) (anyOf (hit 17 90)
  (splitY (hit 17 91) (hit 17 92))))))) (hit 18 64)) (hit 18 84)) (anyOf (splitX (splitX
  (anyOf (splitX (hit 17 41) (splitY (hit 17 60) (splitY (hit 17 61) (splitX (hit 17 75)
  (splitY (hit 18 5) (hit 18 12)))))) (splitY (splitX (hit 17 42) (splitX (hit 17 72) (hit 17
  94))) (splitX (hit 17 43) (splitY (splitX (hit 17 74) (hit 18 2)) (splitX (hit 17 75)
  (splitY (splitX (hit 18 28) (hit 18 43)) (splitX (hit 18 34) (hit 18 51)))))))) (anyOf (hit
  18 65) (splitY (hit 18 66) (hit 18 67)))) (anyOf (hit 18 85) (splitY (hit 18 86) (splitY
  (hit 18 88) (splitY (hit 18 90) (hit 18 95)))))) (splitY (splitX (splitX (splitX (hit 17
  42) (anyOf (hit 17 60) (splitX (hit 17 72) (anyOf (hit 17 94) (splitY (hit 17 95) (hit 18
  0)))))) (hit 18 66)) (hit 18 86)) (anyOf (splitX (splitX (splitY (splitX (hit 17 44) (anyOf
  (hit 17 61) (splitX (hit 17 74) (hit 18 2)))) (anyOf (splitX (hit 17 45) (splitY (splitX
  (hit 17 76) (splitY (hit 18 6) (hit 18 7))) (splitX (hit 17 81) (splitY (hit 18 13) (hit 18
  16))))) (splitY (splitX (hit 17 46) (anyOf (splitX (hit 17 76) (splitY (hit 18 6) (splitY
  (hit 18 8) (hit 18 9)))) (splitY (splitX (hit 17 77) (hit 18 6)) (splitX (hit 17 78)
  (splitX (splitY (hit 18 32) (hit 18 33)) (splitY (hit 18 47) (hit 18 50))))))) (splitX (hit
  17 49) (splitY (splitX (hit 17 82) (anyOf (splitX (hit 18 35) (hit 18 52)) (splitY (hit 18
  14) (hit 18 15)))) (splitX (hit 17 84) (anyOf (splitX (hit 18 37) (hit 18 54)) (splitY (hit
  18 17) (splitX (hit 18 38) (hit 18 55)))))))))) (anyOf (hit 18 67) (splitY (hit 18 68)
  (splitY (hit 18 70) (anyOf (hit 18 73) (splitY (hit 18 74) (hit 18 77))))))) (splitY (hit
  18 88) (anyOf (hit 18 89) (splitY (splitY (hit 18 91) (hit 18 92)) (splitY (anyOf (hit 19
  0) (splitY (hit 19 1) (hit 19 2))) (anyOf (hit 19 5) (splitY (hit 19 6) (hit 19 7))))))))
  (splitY (splitX (splitX (splitX (hit 17 44) (splitX (hit 17 74) (anyOf (anyOf (hit 18 2)
  (splitX (hit 18 26) (hit 18 41))) (splitY (hit 18 3) (hit 18 4))))) (hit 18 68)) (hit 18
  88)) (anyOf (splitX (splitX (splitY (splitX (anyOf (hit 17 46) (splitY (hit 17 47) (hit 17
  48))) (splitY (hit 17 62) (splitX (hit 17 78) (anyOf (hit 18 7) (splitY (hit 18 8) (hit 18
  9)))))) (anyOf (splitX (hit 17 49) (splitY (splitX (hit 17 82) (splitX (hit 18 35) (hit 18
  52))) (splitX (hit 17 84) (splitY (hit 18 17) (hit 18 18))))) (splitY (splitX (splitY (hit
  17 51) (hit 17 52)) (splitY (hit 17 63) (splitX (hit 17 83) (splitX (hit 18 36) (splitX
  (hit 18 59) (hit 18 61)))))) (splitX (hit 17 53) (splitX (hit 17 84) (splitY (hit 18 17)
  (hit 18 18))))))) (anyOf (hit 18 69) (splitY (splitY (hit 18 71) (hit 18 72)) (splitY
  (splitY (hit 18 75) (hit 18 76)) (hit 18 77))))) (splitY (anyOf (hit 18 90) (splitY (hit 18
  91) (splitY (hit 18 93) (hit 18 94)))) (anyOf (hit 18 95) (splitY (splitY (hit 19 1)
  (splitY (hit 19 3) (hit 19 4))) (splitY (hit 19 6) (hit 19 7)))))) (splitY (anyOf (splitX
  (splitX (splitY (splitX (hit 17 47) (splitX (hit 17 77) (splitX (splitY (hit 18 30) (hit 18
  31)) (splitY (hit 18 45) (hit 18 46))))) (splitX (hit 17 48) (splitY (splitX (hit 17 79)
  (splitX (hit 18 32) (splitY (hit 18 48) (hit 18 49)))) (splitX (hit 17 80) (splitY (hit 18
  10) (hit 18 11)))))) (splitY (hit 18 71) (hit 18 72))) (splitY (hit 18 91) (splitY (hit 18
  93) (hit 18 94)))) (splitY (splitX (splitX (splitX (hit 17 47) (splitX (hit 17 77) (splitX
  (hit 18 29) (hit 18 44)))) (hit 18 71)) (hit 18 91)) (splitX (splitX (splitX (hit 17 48)
  (splitY (splitX (hit 17 79) (hit 18 8)) (splitX (hit 17 80) (splitY (hit 18 10) (hit 18
  11))))) (hit 18 72)) (hit 18 92)))) (splitX (splitX (splitY (anyOf (splitX (hit 17 50)
  (splitY (hit 17 63) (splitX (hit 17 83) (hit 18 15)))) (splitY (hit 17 34) (splitX (hit 17
  52) (splitX (hit 17 83) (splitX (hit 18 36) (hit 18 53)))))) (splitX (hit 17 53) (splitY
  (hit 17 64) (splitX (hit 17 85) (splitX (hit 18 38) (hit 18 55)))))) (splitY (hit 18 74)
  (hit 18 77))) (splitY (splitY (hit 19 1) (hit 19 2)) (splitY (hit 19 6) (hit 19
  7)))))))))))) (anyOf (hit 17 30) (splitX (splitX (anyOf (hit 17 35) (splitX (hit 17 54)
  (anyOf (hit 17 65) (splitX (hit 17 86) (splitX (hit 18 39) (hit 18 56)))))) (hit 18 78))
  (hit 19 8)))) (anyOf (splitX (splitX (anyOf (anyOf (hit 17 36) (splitX (hit 17 55) (anyOf
  (anyOf (hit 17 66) (splitX (hit 17 87) (anyOf (hit 18 20) (splitY (hit 18 21) (hit 18
  22))))) (splitY (hit 17 67) (hit 17 68))))) (splitY (hit 17 37) (splitX (hit 17 56) (splitX
  (hit 17 88) (splitX (hit 18 40) (hit 18 57)))))) (hit 18 79)) (hit 19 9)) (splitY (splitX
  (splitX (hit 17 37) (hit 18 80)) (hit 19 10)) (splitX (splitX (splitX (hit 17 56) (splitX
  (hit 17 88) (splitY (hit 18 23) (hit 18 24)))) (hit 18 81)) (hit 19 11))))))

private def path2_084 : Route :=
  (anyOf (anyOf (hit 19 12) (splitX (splitX (anyOf (hit 19 18) (splitX (hit 19 25) (splitX
  (hit 19 52) (anyOf (hit 19 70) (splitY (splitY (splitX (hit 19 95) (splitX (hit 20 32) (hit
  20 35))) (hit 19 89)) (hit 19 90)))))) (hit 20 38)) (hit 20 52))) (splitY (anyOf (hit 19
  13) (splitY (anyOf (splitX (splitX (anyOf (anyOf (hit 19 19) (splitX (hit 19 26) (splitY
  (hit 19 44) (splitX (hit 19 54) (splitY (hit 19 72) (hit 19 75)))))) (splitY (splitX (hit
  19 27) (hit 19 44)) (anyOf (hit 19 21) (splitX (hit 19 28) (splitX (hit 19 54) (splitY (hit
  19 72) (splitY (hit 19 76) (hit 19 77)))))))) (hit 20 39)) (anyOf (hit 20 53) (splitY (hit
  20 54) (hit 20 55)))) (splitY (anyOf (hit 19 14) (splitX (splitX (anyOf (hit 19 20) (splitX
  (hit 19 27) (anyOf (hit 19 44) (splitX (hit 19 53) (anyOf (hit 19 71) (splitX (hit 20 0)
  (splitY (hit 20 12) (hit 20 13)))))))) (hit 20 40)) (hit 20 54))) (anyOf (splitX (anyOf
  (splitX (splitX (anyOf (hit 19 28) (splitY (hit 19 29) (hit 19 30))) (splitY (hit 19 45)
  (splitX (hit 19 56) (splitY (hit 19 76) (splitX (hit 20 2) (anyOf (hit 20 17) (splitY (hit
  20 18) (hit 20 27)))))))) (hit 20 41)) (splitY (splitX (splitX (hit 19 29) (splitX (hit 19
  55) (hit 19 72))) (hit 20 42)) (splitX (splitX (hit 19 30) (splitY (splitX (hit 19 57) (hit
  19 76)) (splitX (hit 19 58) (splitY (hit 19 78) (hit 19 82))))) (hit 20 43)))) (anyOf (hit
  20 55) (splitY (hit 20 56) (hit 20 57)))) (splitY (splitX (splitX (splitX (hit 19 29)
  (splitX (hit 19 55) (anyOf (hit 19 72) (splitY (hit 19 73) (hit 19 74))))) (hit 20 42))
  (hit 20 56)) (anyOf (splitX (splitX (splitY (splitX (hit 19 31) (splitX (hit 19 57) (anyOf
  (hit 19 76) (splitX (hit 20 1) (hit 20 14))))) (anyOf (splitX (anyOf (hit 19 32) (splitY
  (hit 19 33) (splitY (hit 19 37) (hit 19 40)))) (splitY (splitX (hit 19 59) (splitY (hit 19
  79) (anyOf (hit 19 80) (splitX (hit 20 4) (hit 20 20))))) (splitX (hit 19 62) (splitY
  (anyOf (hit 19 83) (splitX (hit 20 7) (hit 20 28))) (anyOf (hit 19 86) (splitX (hit 20 9)
  (splitY (hit 20 29) (hit 20 30)))))))) (splitY (splitX (hit 19 33) (splitX (hit 19 59)
  (splitY (hit 19 79) (splitX (hit 20 4) (splitY (hit 20 21) (hit 20 24)))))) (splitX (hit 19
  36) (splitY (splitX (hit 19 63) (splitX (hit 20 7) (hit 20 28))) (splitX (hit 19 65) (hit
  19 86))))))) (anyOf (hit 20 43) (splitY (hit 20 44) (hit 20 45)))) (anyOf (hit 20 57)
  (splitY (hit 20 58) (anyOf (hit 20 59) (splitY (hit 20 60) (hit 20 63)))))) (splitY (splitX
  (splitX (splitX (hit 19 31) (splitX (hit 19 57) (anyOf (hit 19 76) (splitX (hit 20 1)
  (anyOf (hit 20 14) (splitY (hit 20 15) (hit 20 16))))))) (hit 20 44)) (hit 20 58)) (anyOf
  (splitX (splitX (anyOf (splitX (splitY (hit 19 33) (hit 19 36)) (splitY (splitX (hit 19 59)
  (splitY (hit 19 79) (splitX (hit 20 4) (hit 20 20)))) (splitY (splitX (hit 19 63) (splitX
  (hit 20 7) (hit 20 28))) (splitX (hit 19 65) (splitY (hit 19 87) (hit 19 88)))))) (splitY
  (splitX (splitY (hit 19 34) (hit 19 35)) (splitY (hit 19 46) (splitX (hit 19 61) (splitX
  (hit 20 4) (splitY (hit 20 21) (hit 20 24)))))) (splitY (splitX (splitY (hit 19 38) (hit 19
  39)) (splitY (hit 19 47) (splitX (hit 19 64) (splitX (hit 20 8) (splitX (hit 20 34) (hit 20
  37)))))) (splitX (hit 19 40) (splitX (hit 19 65) (splitY (hit 19 87) (hit 19 88)))))))
  (anyOf (hit 20 45) (splitY (hit 20 46) (hit 20 49)))) (anyOf (hit 20 59) (splitY (hit 20
  60) (splitY (hit 20 64) (hit 20 65))))) (splitY (anyOf (splitX (splitX (splitY (splitX (hit
  19 34) (splitX (hit 19 60) (splitX (hit 20 3) (splitX (hit 20 33) (hit 20 36))))) (splitX
  (hit 19 35) (splitX (hit 19 61) (splitY (splitX (hit 20 5) (splitY (hit 20 22) (hit 20
  23))) (splitX (hit 20 6) (splitY (hit 20 25) (hit 20 26))))))) (hit 20 46)) (hit 20 60))
  (splitY (splitX (splitX (splitX (hit 19 34) (splitX (hit 19 60) (splitX (hit 20 3) (hit 20
  19)))) (hit 20 47)) (hit 20 61)) (splitX (splitX (splitX (hit 19 35) (splitX (hit 19 61)
  (splitY (hit 19 81) (splitX (hit 20 6) (splitY (hit 20 25) (hit 20 26)))))) (hit 20 48))
  (hit 20 62)))) (splitX (splitX (splitY (anyOf (splitX (hit 19 37) (splitX (hit 19 63)
  (splitY (hit 19 84) (hit 19 85)))) (splitY (hit 19 22) (splitX (hit 19 39) (splitX (hit 19
  64) (splitX (hit 20 8) (splitX (hit 20 34) (hit 20 37))))))) (splitX (hit 19 40) (anyOf
  (splitX (hit 19 65) (splitY (hit 19 87) (splitX (hit 20 10) (hit 20 30)))) (splitY (hit 19
  48) (splitX (hit 19 66) (splitX (hit 20 10) (hit 20 30))))))) (hit 20 49)) (splitY (hit 20
  64) (hit 20 65))))))))))) (anyOf (hit 19 15) (splitX (anyOf (hit 19 17) (splitX (anyOf (hit
  19 23) (splitX (hit 19 41) (anyOf (hit 19 49) (splitX (hit 19 67) (hit 19 89))))) (hit 20
  50))) (hit 20 66))))) (anyOf (hit 19 16) (splitX (splitX (anyOf (splitX (hit 19 42) (anyOf
  (anyOf (hit 19 50) (splitX (hit 19 68) (anyOf (anyOf (hit 19 90) (splitX (hit 20 11) (hit
  20 31))) (splitY (hit 19 91) (hit 19 92))))) (splitY (hit 19 51) (splitX (hit 19 69) (hit
  19 92))))) (splitY (hit 19 24) (splitX (hit 19 43) (splitX (hit 19 69) (splitY (hit 19 93)
  (hit 19 94)))))) (hit 20 51)) (hit 20 67)))))

private def path2_085 : Route :=
  (anyOf (anyOf (hit 20 68) (splitX (splitX (splitX (hit 20 83) (splitX (hit 21 16) (splitY
  (hit 21 33) (hit 21 46)))) (hit 21 81)) (hit 21 95))) (splitY (splitY (anyOf (hit 20 69)
  (splitY (anyOf (hit 20 70) (splitX (splitX (anyOf (hit 20 74) (splitX (hit 20 84) (anyOf
  (hit 21 3) (splitX (hit 21 17) (hit 21 34))))) (hit 21 82)) (hit 22 0))) (anyOf (anyOf (hit
  20 71) (splitX (anyOf (splitX (anyOf (anyOf (hit 20 75) (splitX (hit 20 85) (splitY (hit 21
  4) (splitX (hit 21 19) (splitY (hit 21 36) (splitX (hit 21 51) (hit 21 65))))))) (splitY
  (hit 20 76) (hit 20 77))) (hit 21 83)) (splitY (splitX (hit 20 76) (hit 21 84)) (splitX
  (splitX (hit 20 87) (splitY (hit 21 5) (hit 21 6))) (hit 21 85)))) (hit 22 1))) (splitY
  (splitX (splitX (splitX (hit 20 86) (anyOf (hit 21 4) (splitX (hit 21 18) (anyOf (hit 21
  35) (splitX (hit 21 49) (splitY (hit 21 61) (hit 21 62))))))) (hit 21 84)) (hit 22 2))
  (anyOf (splitX (splitX (splitY (anyOf (hit 20 78) (splitX (hit 20 88) (hit 21 5))) (splitX
  (hit 20 89) (splitY (anyOf (hit 21 7) (splitX (hit 21 21) (splitY (hit 21 37) (hit 21
  38)))) (anyOf (hit 21 10) (splitX (hit 21 26) (splitX (hit 21 56) (splitY (hit 21 71) (hit
  21 73)))))))) (hit 21 85)) (hit 22 3)) (splitY (splitX (splitX (splitX (hit 20 88) (splitX
  (hit 21 20) (anyOf (hit 21 36) (splitX (hit 21 50) (splitY (hit 21 63) (hit 21 64))))))
  (hit 21 86)) (hit 22 4)) (anyOf (splitX (splitX (anyOf (splitX (hit 20 89) (splitY (splitX
  (hit 21 21) (splitY (hit 21 37) (splitX (hit 21 53) (hit 21 67)))) (splitX (hit 21 26)
  (splitY (splitX (hit 21 57) (splitX (hit 21 77) (hit 21 79))) (splitY (hit 21 44) (hit 21
  45)))))) (splitY (splitX (hit 20 90) (anyOf (splitX (hit 21 21) (splitY (hit 21 37) (hit 21
  38))) (splitY (hit 21 8) (hit 21 9)))) (splitX (hit 20 93) (splitY (anyOf (hit 21 11)
  (splitX (hit 21 27) (hit 21 41))) (anyOf (hit 21 13) (splitX (hit 21 29) (hit 21 43)))))))
  (hit 21 87)) (hit 22 5)) (splitY (anyOf (splitX (splitX (splitY (splitX (hit 20 91) (anyOf
  (hit 21 8) (splitX (hit 21 22) (hit 21 37)))) (splitX (hit 20 92) (anyOf (splitX (hit 21
  23) (splitY (hit 21 39) (hit 21 40))) (splitY (splitX (hit 21 24) (splitX (hit 21 54) (hit
  21 68))) (splitX (hit 21 25) (splitX (hit 21 55) (splitY (hit 21 69) (hit 21 70))))))))
  (hit 21 88)) (hit 22 6)) (splitY (splitX (splitX (splitX (hit 20 91) (splitX (hit 21 22)
  (splitX (hit 21 52) (hit 21 66)))) (hit 21 89)) (hit 22 7)) (splitX (splitX (splitX (hit 20
  92) (splitX (hit 21 23) (splitY (hit 21 39) (splitX (hit 21 55) (splitY (hit 21 69) (hit 21
  70)))))) (hit 21 90)) (hit 22 8)))) (anyOf (splitX (splitY (splitX (splitY (hit 20 79)
  (splitX (hit 20 95) (splitX (hit 21 28) (hit 21 42)))) (hit 21 91)) (splitX (splitX (hit 21
  0) (splitX (hit 21 29) (splitY (hit 21 44) (hit 21 45)))) (hit 21 92))) (hit 22 9)) (splitY
  (splitX (splitX (anyOf (splitX (hit 20 94) (splitY (hit 21 12) (splitX (hit 21 28) (splitX
  (hit 21 58) (hit 21 72))))) (splitY (hit 20 79) (splitX (hit 20 95) (splitX (hit 21 28)
  (splitX (hit 21 58) (hit 21 72)))))) (hit 21 91)) (hit 22 10)) (splitX (splitX (splitX (hit
  21 0) (splitY (hit 21 14) (splitX (hit 21 30) (anyOf (hit 21 45) (splitX (hit 21 59) (hit
  21 74)))))) (hit 21 92)) (hit 22 11)))))))))))) (anyOf (hit 20 72) (splitX (splitX (hit 20
  80) (hit 21 93)) (hit 22 12)))) (anyOf (hit 20 73) (splitX (splitX (anyOf (anyOf (hit 20
  81) (splitX (hit 21 1) (anyOf (splitX (hit 21 31) (anyOf (anyOf (hit 21 46) (splitX (hit 21
  60) (anyOf (splitX (hit 21 78) (hit 21 80)) (splitY (hit 21 75) (hit 21 76))))) (splitY
  (hit 21 47) (hit 21 48)))) (splitY (hit 21 15) (splitX (hit 21 32) (hit 21 48)))))) (splitY
  (hit 20 82) (splitX (hit 21 2) (splitX (hit 21 32) (hit 21 48))))) (hit 21 94)) (hit 22
  13)))))

private def path2_086 : Route :=
  (anyOf (hit 22 14) (splitY (splitY (anyOf (hit 22 15) (splitY (anyOf (hit 22 16) (splitX
  (splitX (hit 22 24) (hit 22 83)) (hit 22 95))) (anyOf (hit 22 17) (splitY (anyOf (hit 22
  18) (splitX (anyOf (hit 22 22) (splitX (anyOf (hit 22 25) (splitX (hit 22 38) (hit 22 50)))
  (hit 22 84))) (hit 23 0))) (anyOf (anyOf (hit 22 19) (splitX (anyOf (splitX (anyOf (hit 22
  26) (splitY (hit 22 27) (splitX (hit 22 40) (splitY (splitX (hit 22 63) (hit 22 69))
  (splitX (hit 22 64) (hit 22 72)))))) (hit 22 85)) (splitY (hit 22 23) (splitX (hit 22 28)
  (hit 22 87)))) (hit 23 1))) (splitY (splitX (splitX (anyOf (hit 22 27) (splitX (hit 22 39)
  (hit 22 51))) (hit 22 86)) (hit 23 2)) (anyOf (splitX (splitX (splitY (splitX (hit 22 41)
  (splitX (hit 22 63) (splitY (hit 22 70) (hit 22 71)))) (splitX (hit 22 45) (splitY (splitX
  (hit 22 65) (hit 22 73)) (splitX (hit 22 67) (splitY (hit 22 75) (hit 22 76)))))) (hit 22
  87)) (hit 23 3)) (splitY (anyOf (splitX (anyOf (splitX (anyOf (hit 22 29) (splitY (hit 22
  30) (anyOf (hit 22 31) (splitX (hit 22 43) (hit 22 53))))) (hit 22 88)) (splitY (splitX
  (hit 22 30) (hit 22 89)) (splitX (splitY (hit 22 32) (splitX (hit 22 44) (hit 22 55))) (hit
  22 90)))) (hit 23 4)) (splitY (splitX (splitX (splitX (hit 22 42) (hit 22 52)) (hit 22 89))
  (hit 23 5)) (splitX (splitX (splitX (hit 22 43) (splitY (hit 22 54) (hit 22 55))) (hit 22
  90)) (hit 23 6)))) (anyOf (splitX (splitX (splitY (hit 22 33) (hit 22 36)) (hit 22 91))
  (hit 23 7)) (splitY (splitX (splitX (anyOf (splitX (hit 22 46) (splitY (hit 22 56) (splitX
  (hit 22 66) (hit 22 74)))) (splitY (hit 22 34) (anyOf (hit 22 35) (splitX (hit 22 47) (hit
  22 57))))) (hit 22 92)) (hit 23 8)) (splitX (splitX (splitX (hit 22 48) (splitY (hit 22 58)
  (hit 22 59))) (hit 22 93)) (hit 23 9)))))))))))) (hit 22 20)) (anyOf (hit 22 21) (splitX
  (splitX (anyOf (hit 22 37) (splitX (hit 22 49) (anyOf (anyOf (hit 22 60) (splitX (hit 22
  68) (anyOf (anyOf (hit 22 77) (splitX (hit 22 80) (splitX (hit 22 81) (hit 22 82))))
  (splitY (hit 22 78) (hit 22 79))))) (splitY (hit 22 61) (hit 22 62))))) (hit 22 94)) (hit
  23 10)))))

private def path2_087 : Route :=
  (anyOf (hit 23 11) (splitY (splitY (anyOf (hit 23 12) (splitY (hit 23 13) (anyOf (hit 23
  14) (splitY (hit 23 15) (anyOf (hit 23 16) (splitY (hit 23 17) (splitY (anyOf (anyOf (hit
  23 18) (splitX (hit 23 30) (hit 23 52))) (splitY (hit 23 19) (anyOf (anyOf (hit 23 20)
  (splitX (splitX (hit 23 34) (hit 23 47)) (hit 23 53))) (splitY (hit 23 21) (hit 23 22)))))
  (anyOf (anyOf (hit 23 23) (splitX (splitX (hit 23 35) (hit 23 48)) (hit 23 54))) (splitY
  (anyOf (hit 23 24) (splitY (hit 23 25) (anyOf (hit 23 26) (splitX (splitX (hit 23 36) (hit
  23 49)) (hit 23 55))))) (anyOf (hit 23 27) (splitX (anyOf (splitX (anyOf (hit 23 37)
  (splitY (hit 23 38) (hit 23 39))) (hit 23 50)) (splitY (hit 23 31) (hit 23 32))) (hit 23
  56)))))))))))) (hit 23 28)) (anyOf (hit 23 29) (splitX (anyOf (hit 23 33) (splitX (anyOf
  (hit 23 40) (splitX (hit 23 41) (anyOf (hit 23 42) (splitX (hit 23 43) (splitX (hit 23 44)
  (splitX (hit 23 45) (hit 23 46))))))) (hit 23 51))) (hit 23 57)))))

private def path2_088 : Route :=
  (anyOf (hit 23 58) (splitY (splitY (anyOf (hit 23 59) (splitY (hit 23 60) (anyOf (hit 23
  61) (splitY (hit 23 62) (anyOf (hit 23 63) (splitY (hit 23 64) (anyOf (hit 23 65) (splitY
  (anyOf (hit 23 66) (splitY (hit 23 67) (hit 23 68))) (anyOf (hit 23 69) (splitY (hit 23 70)
  (hit 23 71))))))))))) (hit 23 72)) (anyOf (hit 23 73) (splitY (hit 23 74) (hit 23 75)))))

private def path2_089 : Route :=
  (anyOf (hit 23 76) (splitY (splitY (anyOf (hit 23 77) (splitY (hit 23 78) (anyOf (hit 23
  79) (splitY (hit 23 80) (anyOf (hit 23 81) (splitY (hit 23 82) (anyOf (hit 23 83) (splitY
  (hit 23 84) (hit 23 85))))))))) (hit 23 86)) (hit 23 87)))

private def path2_090 : Route :=
  (anyOf (hit 23 88) (splitY (splitY (anyOf (hit 23 89) (splitY (hit 23 90) (anyOf (hit 23
  91) (splitY (hit 23 92) (anyOf (hit 23 93) (splitY (hit 23 94) (hit 23 95))))))) (hit 24
  0)) (hit 24 1)))

private def path2_091 : Route :=
  (anyOf (hit 24 2) (splitY (splitY (anyOf (hit 24 3) (splitY (hit 24 4) (anyOf (hit 24 5)
  (splitY (hit 24 6) (anyOf (hit 24 7) (splitY (hit 24 8) (hit 24 9))))))) (hit 24 10)) (hit
  24 11)))

private def path2_092 : Route :=
  (anyOf (hit 24 12) (splitY (splitY (anyOf (hit 24 13) (splitY (hit 24 14) (anyOf (hit 24
  15) (splitY (hit 24 16) (hit 24 17))))) (hit 24 18)) (hit 24 19)))

private def path2_093 : Route :=
  (anyOf (hit 24 20) (splitY (anyOf (hit 24 21) (splitY (anyOf (hit 24 22) (splitY (hit 24
  23) (anyOf (hit 24 24) (splitY (hit 24 25) (hit 24 26))))) (hit 24 27))) (hit 24 28)))

private def path2_094 : Route :=
  (anyOf (hit 24 29) (splitY (splitY (anyOf (hit 24 30) (splitY (hit 24 31) (anyOf (hit 24
  32) (splitY (hit 24 33) (hit 24 34))))) (hit 24 35)) (hit 24 36)))

private def path2_095 : Route :=
  (anyOf (hit 24 37) (splitY (splitY (anyOf (hit 24 38) (splitY (hit 24 39) (anyOf (hit 24
  40) (splitY (hit 24 41) (hit 24 42))))) (hit 24 43)) (hit 24 44)))

private def path2_096 : Route :=
  (anyOf (hit 24 45) (splitY (splitY (anyOf (hit 24 46) (splitY (hit 24 47) (anyOf (hit 24
  48) (splitY (hit 24 49) (hit 24 50))))) (hit 24 51)) (hit 24 52)))

private def path2_097 : Route :=
  (anyOf (hit 24 53) (splitY (splitY (anyOf (hit 24 54) (splitY (hit 24 55) (anyOf (hit 24
  56) (splitY (hit 24 57) (hit 24 58))))) (hit 24 59)) (hit 24 60)))

private def path2_098 : Route :=
  (anyOf (hit 24 61) (splitY (splitY (anyOf (hit 24 62) (splitY (hit 24 63) (anyOf (hit 24
  64) (splitY (hit 24 65) (hit 24 66))))) (hit 24 67)) (hit 24 68)))

private def path2_099 : Route :=
  (anyOf (hit 24 69) (splitY (anyOf (hit 24 70) (splitY (anyOf (hit 24 71) (splitY (hit 24
  72) (anyOf (hit 24 73) (splitY (hit 24 74) (hit 24 75))))) (hit 24 76))) (hit 24 77)))

private def path2_100 : Route :=
  (anyOf (hit 24 78) (splitY (splitY (anyOf (hit 24 79) (splitY (hit 24 80) (anyOf (hit 24
  81) (splitY (hit 24 82) (hit 24 83))))) (hit 24 84)) (hit 24 85)))

private def path2_101 : Route :=
  (anyOf (hit 24 86) (splitY (splitY (anyOf (hit 24 87) (splitY (hit 24 88) (anyOf (hit 24
  89) (splitY (hit 24 90) (hit 24 91))))) (hit 24 92)) (hit 24 93)))

private def path2_102 : Route :=
  (anyOf (hit 24 94) (splitY (splitY (anyOf (hit 24 95) (splitY (hit 25 0) (anyOf (hit 25 1)
  (splitY (hit 25 2) (hit 25 3))))) (hit 25 4)) (hit 25 5)))

private def path2_103 : Route :=
  (anyOf (hit 25 6) (splitY (splitY (anyOf (hit 25 7) (splitY (hit 25 8) (anyOf (hit 25 9)
  (splitY (hit 25 10) (hit 25 11))))) (hit 25 12)) (hit 25 13)))

private def path2_104 : Route :=
  (anyOf (hit 25 14) (splitY (splitY (anyOf (hit 25 15) (splitY (hit 25 16) (hit 25 17)))
  (hit 25 18)) (hit 25 19)))

private def path2_105 : Route :=
  (anyOf (hit 25 20) (splitY (splitY (anyOf (hit 25 21) (splitY (hit 25 22) (hit 25 23)))
  (hit 25 24)) (hit 25 25)))

private def path2_106 : Route :=
  (anyOf (hit 25 26) (splitY (splitY (anyOf (hit 25 27) (splitY (hit 25 28) (hit 25 29)))
  (hit 25 30)) (hit 25 31)))

private def path2_107 : Route :=
  (anyOf (hit 25 32) (splitY (splitY (anyOf (hit 25 33) (splitY (hit 25 34) (hit 25 35)))
  (hit 25 36)) (hit 25 37)))

private def path2_108 : Route :=
  (anyOf (hit 25 38) (splitY (splitY (anyOf (hit 25 39) (splitY (hit 25 40) (hit 25 41)))
  (hit 25 42)) (hit 25 43)))

private def path2_109 : Route :=
  (anyOf (hit 25 44) (splitY (splitY (anyOf (hit 25 45) (splitY (hit 25 46) (hit 25 47)))
  (hit 25 48)) (hit 25 49)))

private def path2_110 : Route :=
  (anyOf (hit 25 50) (splitY (splitY (anyOf (hit 25 51) (splitY (hit 25 52) (hit 25 53)))
  (hit 25 54)) (hit 25 55)))

private def path2_111 : Route :=
  (anyOf (hit 25 56) (splitY (splitY (anyOf (hit 25 57) (splitY (hit 25 58) (hit 25 59)))
  (hit 25 60)) (hit 25 61)))

private def path2_112 : Route :=
  (anyOf (hit 25 62) (splitY (splitY (anyOf (hit 25 63) (splitY (hit 25 64) (hit 25 65)))
  (hit 25 66)) (hit 25 67)))

private def path2_113 : Route :=
  (anyOf (hit 25 68) (splitY (splitY (anyOf (hit 25 69) (splitY (hit 25 70) (hit 25 71)))
  (hit 25 72)) (hit 25 73)))

private def path2_114 : Route :=
  (anyOf (hit 25 74) (splitY (anyOf (hit 25 75) (splitY (anyOf (hit 25 76) (splitY (hit 25
  77) (hit 25 78))) (hit 25 79))) (hit 25 80)))

private def path2_115 : Route :=
  (anyOf (hit 25 81) (splitY (splitY (anyOf (hit 25 82) (splitY (hit 25 83) (hit 25 84)))
  (hit 25 85)) (hit 25 86)))

private def path2_116 : Route :=
  (anyOf (hit 25 87) (splitY (splitY (anyOf (hit 25 88) (splitY (hit 25 89) (hit 25 90)))
  (hit 25 91)) (hit 25 92)))

private def path2_117 : Route :=
  (anyOf (hit 25 93) (splitY (splitY (hit 25 94) (hit 25 95)) (hit 26 0)))

private def path2_118 : Route :=
  (anyOf (hit 26 1) (splitY (splitY (hit 26 2) (hit 26 3)) (hit 26 4)))

private def path2_119 : Route :=
  (anyOf (hit 26 5) (splitY (anyOf (hit 26 6) (splitY (hit 26 7) (hit 26 8))) (hit 26 9)))

private def path2_120 : Route :=
  (anyOf (hit 26 10) (splitY (splitY (hit 26 11) (hit 26 12)) (hit 26 13)))

private def path2_121 : Route :=
  (anyOf (hit 26 14) (splitY (splitY (hit 26 15) (hit 26 16)) (hit 26 17)))

private def path2_122 : Route :=
  (anyOf (hit 26 18) (splitY (anyOf (hit 26 19) (splitY (hit 26 20) (hit 26 21))) (hit 26
  22)))

private def path2_123 : Route :=
  (anyOf (hit 26 23) (splitY (splitY (hit 26 24) (hit 26 25)) (hit 26 26)))

private def path2_124 : Route :=
  (anyOf (anyOf (hit 26 27) (splitX (hit 26 30) (hit 26 32))) (splitY (anyOf (hit 26 28)
  (splitX (hit 26 31) (hit 26 33))) (hit 26 29)))

private def path2_125 : Route :=
  (anyOf (hit 26 34) (splitX (hit 26 35) (hit 26 36)))

private def path2_126 : Route :=
  (hit 26 37)

private def path2_127 : Route :=
  (hit 26 38)

private def path2_128 : Route :=
  (hit 26 39)

private def path2_129 : Route :=
  (hit 26 40)

private def path2_130 : Route :=
  (hit 26 41)

private def path2_131 : Route :=
  (hit 26 42)

private def path2_132 : Route :=
  (hit 26 43)

private def path2_133 : Route :=
  (hit 26 44)

private def path2_134 : Route :=
  (hit 26 45)

private def path2_135 : Route :=
  (hit 26 46)

private def path2_136 : Route :=
  (hit 26 47)

private def path2_137 : Route :=
  (hit 26 48)

private def path2_138 : Route :=
  (hit 26 49)

private def path2_139 : Route :=
  (hit 26 50)

private def path2_140 : Route :=
  (hit 26 51)

private def path2_141 : Route :=
  (hit 26 52)

private def path2_142 : Route :=
  (hit 26 53)

private def path2_143 : Route :=
  (hit 26 54)

private def path2_144 : Route :=
  (hit 26 55)

private def path2_145 : Route :=
  (hit 26 56)

private def path2_146 : Route :=
  (hit 26 57)

private def path2_147 : Route :=
  (hit 26 58)

private def path2_148 : Route :=
  (hit 26 59)

private def path2_149 : Route :=
  (hit 26 60)

private def path2_150 : Route :=
  (hit 26 61)

private def path2_151 : Route :=
  (hit 26 62)

private def path2_152 : Route :=
  (hit 26 63)

private def path2_153 : Route :=
  (hit 26 64)

private def path2_154 : Route :=
  (hit 26 65)

private def path2_155 : Route :=
  (hit 26 66)

private def path2_156 : Route :=
  (hit 26 67)

private def path2_157 : Route :=
  (hit 26 68)

def paths2 (h : ℕ) : Route :=
  [path2_000, path2_001, path2_002, path2_003, path2_004, path2_005,
   path2_006, path2_007, path2_008, path2_009, path2_010, path2_011,
   path2_012, path2_013, path2_014, path2_015, path2_016, path2_017,
   path2_018, path2_019, path2_020, path2_021, path2_022, path2_023,
   path2_024, path2_025, path2_026, path2_027, path2_028, path2_029,
   path2_030, path2_031, path2_032, path2_033, path2_034, path2_035,
   path2_036, path2_037, path2_038, path2_039, path2_040, path2_041,
   path2_042, path2_043, path2_044, path2_045, path2_046, path2_047,
   path2_048, path2_049, path2_050, path2_051, path2_052, path2_053,
   path2_054, path2_055, path2_056, path2_057, path2_058, path2_059,
   path2_060, path2_061, path2_062, path2_063, path2_064, path2_065,
   path2_066, path2_067, path2_068, path2_069, path2_070, path2_071,
   path2_072, path2_073, path2_074, path2_075, path2_076, path2_077,
   path2_078, path2_079, path2_080, path2_081, path2_082, path2_083,
   path2_084, path2_085, path2_086, path2_087, path2_088, path2_089,
   path2_090, path2_091, path2_092, path2_093, path2_094, path2_095,
   path2_096, path2_097, path2_098, path2_099, path2_100, path2_101,
   path2_102, path2_103, path2_104, path2_105, path2_106, path2_107,
   path2_108, path2_109, path2_110, path2_111, path2_112, path2_113,
   path2_114, path2_115, path2_116, path2_117, path2_118, path2_119,
   path2_120, path2_121, path2_122, path2_123, path2_124, path2_125,
   path2_126, path2_127, path2_128, path2_129, path2_130, path2_131,
   path2_132, path2_133, path2_134, path2_135, path2_136, path2_137,
   path2_138, path2_139, path2_140, path2_141, path2_142, path2_143,
   path2_144, path2_145, path2_146, path2_147, path2_148, path2_149,
   path2_150, path2_151, path2_152, path2_153, path2_154, path2_155,
   path2_156, path2_157].getD h (hit 0 0)

theorem covered2 : Covered 2 groups2 paths2 := by
  unfold Covered
  decide +kernel

end EdenPrice.Cover01

#print axioms EdenPrice.Cover01.groups2_eq
#print axioms EdenPrice.Cover01.covered2

namespace EdenPrice
open Cover01
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 3000000

theorem certified_of_plan2 (A : ℕ → ℕ → ℤ)
    (tests : ∀ row ∈ plan2, ∀ k < 156, row.2.2.2.testBit k = true →
      BlockBound 2 A row.1 row.2.1 k row.2.2.1) : Certified g01 2 A := by
  apply certified_of_coverage 2 A groups2 paths2 covered2
  rw [groups2_eq]
  exact tests

end EdenPrice

#check EdenPrice.certified_of_plan2
#print axioms EdenPrice.certified_of_plan2
