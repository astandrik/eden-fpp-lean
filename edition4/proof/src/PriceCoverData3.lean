import PricePlan3
import PriceRoute01

/-! Coverage witness for gap 3. The routes contain pointers, not numeric bounds. -/

namespace EdenPrice.Cover01
open Route
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 180000000

def groups3 : Groups :=
  [group3_00, group3_01, group3_02, group3_03, group3_04, group3_05,
   group3_06, group3_07, group3_08, group3_09, group3_10, group3_11,
   group3_12, group3_13, group3_14, group3_15, group3_16, group3_17,
   group3_18, group3_19, group3_20, group3_21, group3_22, group3_23,
   group3_24, group3_25, group3_26, group3_27, group3_28, group3_29]

private theorem flatten3 (v0 v1 v2 v3 v4 v5
    v6 v7 v8 v9 v10 v11
    v12 v13 v14 v15 v16 v17
    v18 v19 v20 v21 v22 v23
    v24 v25 v26 v27 v28 v29 : List Row) :
    ([v0, v1, v2, v3, v4, v5,
   v6, v7, v8, v9, v10, v11,
   v12, v13, v14, v15, v16, v17,
   v18, v19, v20, v21, v22, v23,
   v24, v25, v26, v27, v28, v29] : Groups).flatten =
    v0 ++ v1 ++ v2 ++ v3 ++ v4 ++ v5 ++
    v6 ++ v7 ++ v8 ++ v9 ++ v10 ++ v11 ++
    v12 ++ v13 ++ v14 ++ v15 ++ v16 ++ v17 ++
    v18 ++ v19 ++ v20 ++ v21 ++ v22 ++ v23 ++
    v24 ++ v25 ++ v26 ++ v27 ++ v28 ++ v29 := by simp

theorem groups3_eq : groups3.flatten = plan3 :=
  flatten3 group3_00 group3_01 group3_02 group3_03 group3_04 group3_05
    group3_06 group3_07 group3_08 group3_09 group3_10 group3_11
    group3_12 group3_13 group3_14 group3_15 group3_16 group3_17
    group3_18 group3_19 group3_20 group3_21 group3_22 group3_23
    group3_24 group3_25 group3_26 group3_27 group3_28 group3_29

private def path3_000 : Route :=
  (hit 0 0)

private def path3_001 : Route :=
  (hit 0 1)

private def path3_002 : Route :=
  (hit 0 2)

private def path3_003 : Route :=
  (hit 0 3)

private def path3_004 : Route :=
  (hit 0 4)

private def path3_005 : Route :=
  (hit 0 5)

private def path3_006 : Route :=
  (hit 0 6)

private def path3_007 : Route :=
  (hit 0 7)

private def path3_008 : Route :=
  (hit 0 8)

private def path3_009 : Route :=
  (hit 0 9)

private def path3_010 : Route :=
  (hit 0 10)

private def path3_011 : Route :=
  (hit 0 11)

private def path3_012 : Route :=
  (hit 0 12)

private def path3_013 : Route :=
  (hit 0 13)

private def path3_014 : Route :=
  (hit 0 14)

private def path3_015 : Route :=
  (hit 0 15)

private def path3_016 : Route :=
  (hit 0 16)

private def path3_017 : Route :=
  (hit 0 17)

private def path3_018 : Route :=
  (hit 0 18)

private def path3_019 : Route :=
  (hit 0 19)

private def path3_020 : Route :=
  (hit 0 20)

private def path3_021 : Route :=
  (hit 0 21)

private def path3_022 : Route :=
  (hit 0 22)

private def path3_023 : Route :=
  (hit 0 23)

private def path3_024 : Route :=
  (hit 0 24)

private def path3_025 : Route :=
  (hit 0 25)

private def path3_026 : Route :=
  (hit 0 26)

private def path3_027 : Route :=
  (hit 0 27)

private def path3_028 : Route :=
  (hit 0 28)

private def path3_029 : Route :=
  (hit 0 29)

private def path3_030 : Route :=
  (hit 0 30)

private def path3_031 : Route :=
  (hit 0 31)

private def path3_032 : Route :=
  (hit 0 32)

private def path3_033 : Route :=
  (hit 0 33)

private def path3_034 : Route :=
  (hit 0 34)

private def path3_035 : Route :=
  (hit 0 35)

private def path3_036 : Route :=
  (hit 0 36)

private def path3_037 : Route :=
  (hit 0 37)

private def path3_038 : Route :=
  (hit 0 38)

private def path3_039 : Route :=
  (hit 0 39)

private def path3_040 : Route :=
  (hit 0 40)

private def path3_041 : Route :=
  (hit 0 41)

private def path3_042 : Route :=
  (hit 0 42)

private def path3_043 : Route :=
  (hit 0 43)

private def path3_044 : Route :=
  (hit 0 44)

private def path3_045 : Route :=
  (hit 0 45)

private def path3_046 : Route :=
  (hit 0 46)

private def path3_047 : Route :=
  (hit 0 47)

private def path3_048 : Route :=
  (hit 0 48)

private def path3_049 : Route :=
  (hit 0 49)

private def path3_050 : Route :=
  (hit 0 50)

private def path3_051 : Route :=
  (hit 0 51)

private def path3_052 : Route :=
  (hit 0 52)

private def path3_053 : Route :=
  (hit 0 53)

private def path3_054 : Route :=
  (hit 0 54)

private def path3_055 : Route :=
  (hit 0 55)

private def path3_056 : Route :=
  (hit 0 56)

private def path3_057 : Route :=
  (hit 0 57)

private def path3_058 : Route :=
  (hit 0 58)

private def path3_059 : Route :=
  (hit 0 59)

private def path3_060 : Route :=
  (hit 0 60)

private def path3_061 : Route :=
  (hit 0 61)

private def path3_062 : Route :=
  (hit 0 62)

private def path3_063 : Route :=
  (hit 0 63)

private def path3_064 : Route :=
  (hit 0 64)

private def path3_065 : Route :=
  (anyOf (hit 0 65) (splitY (hit 0 66) (hit 0 67)))

private def path3_066 : Route :=
  (anyOf (hit 0 68) (splitY (hit 0 69) (hit 0 70)))

private def path3_067 : Route :=
  (anyOf (hit 0 71) (splitY (anyOf (hit 0 72) (splitY (hit 0 73) (hit 0 74))) (hit 0 75)))

private def path3_068 : Route :=
  (anyOf (hit 0 76) (splitY (anyOf (hit 0 77) (splitY (anyOf (hit 0 78) (splitY (hit 0 79)
  (hit 0 80))) (hit 0 81))) (hit 0 82)))

private def path3_069 : Route :=
  (anyOf (hit 0 83) (splitY (anyOf (hit 0 84) (splitY (anyOf (hit 0 85) (splitY (hit 0 86)
  (anyOf (hit 0 87) (splitY (hit 0 88) (hit 0 89))))) (hit 0 90))) (hit 0 91)))

private def path3_070 : Route :=
  (anyOf (anyOf (hit 0 92) (splitX (splitX (hit 1 8) (anyOf (hit 1 13) (splitY (splitY (hit 1
  14) (hit 1 17)) (hit 1 18)))) (anyOf (hit 1 19) (splitY (hit 1 20) (hit 1 26))))) (splitY
  (splitY (anyOf (anyOf (hit 0 93) (splitX (splitX (hit 1 9) (hit 1 14)) (hit 1 21))) (splitY
  (anyOf (hit 0 94) (splitX (hit 1 2) (hit 1 22))) (anyOf (splitX (splitX (hit 1 10) (hit 1
  15)) (hit 1 23)) (splitY (hit 0 95) (splitX (anyOf (anyOf (hit 1 3) (splitX (hit 1 11) (hit
  1 16))) (splitY (hit 1 4) (hit 1 5))) (hit 1 24)))))) (anyOf (hit 1 0) (splitX (hit 1 6)
  (hit 1 25)))) (anyOf (hit 1 1) (splitX (anyOf (hit 1 7) (splitX (hit 1 12) (hit 1 18)))
  (hit 1 26)))))

private def path3_071 : Route :=
  (anyOf (anyOf (hit 1 27) (splitX (anyOf (anyOf (hit 1 32) (splitX (anyOf (anyOf (hit 1 37)
  (splitX (splitY (splitY (anyOf (anyOf (hit 1 45) (splitX (splitY (hit 1 51) (anyOf (hit 1
  52) (splitX (hit 1 54) (hit 1 55)))) (splitY (hit 1 56) (splitX (hit 1 59) (hit 1 60)))))
  (splitY (hit 1 46) (splitX (hit 1 52) (hit 1 57)))) (anyOf (hit 1 49) (splitX (hit 1 53)
  (hit 1 58)))) (hit 1 50)) (anyOf (splitX (splitY (anyOf (splitX (hit 1 70) (hit 1 73))
  (splitY (splitX (hit 1 71) (hit 1 74)) (hit 1 68))) (hit 1 69)) (anyOf (splitX (splitX (hit
  1 81) (hit 1 84)) (splitX (hit 1 87) (hit 1 90))) (splitY (splitY (hit 1 76) (hit 1 79))
  (hit 1 80)))) (splitY (anyOf (splitX (splitY (splitX (hit 1 71) (hit 1 74)) (hit 1 68))
  (splitY (splitX (splitX (hit 1 82) (hit 1 85)) (splitX (hit 1 88) (hit 1 91))) (hit 1 79)))
  (splitY (anyOf (hit 1 61) (splitX (hit 1 66) (hit 1 76))) (hit 1 64))) (anyOf (hit 1 65)
  (splitX (hit 1 69) (hit 1 80))))))) (splitY (splitY (splitY (hit 1 38) (splitX (hit 1 47)
  (splitX (hit 1 67) (splitY (hit 1 77) (hit 1 78))))) (hit 1 43)) (hit 1 44))) (anyOf (hit 1
  93) (splitY (splitY (anyOf (hit 1 94) (splitY (hit 1 95) (hit 2 0))) (hit 2 3)) (anyOf (hit
  2 4) (splitX (splitY (hit 2 7) (hit 2 8)) (hit 2 10))))))) (splitY (splitY (anyOf (splitX
  (splitY (hit 1 38) (splitY (hit 1 39) (anyOf (splitX (hit 1 48) (hit 1 63)) (splitY (hit 1
  41) (hit 1 42))))) (splitY (hit 1 95) (anyOf (hit 2 0) (splitY (hit 2 1) (hit 2 2)))))
  (splitY (hit 1 34) (splitX (splitY (hit 1 39) (hit 1 40)) (hit 2 0)))) (hit 1 35)) (anyOf
  (hit 1 36) (splitX (hit 1 44) (hit 2 4))))) (anyOf (anyOf (hit 2 11) (splitX (hit 2 20)
  (hit 2 24))) (splitY (splitY (splitY (hit 2 13) (anyOf (splitX (hit 2 22) (hit 2 26))
  (splitY (hit 2 14) (anyOf (anyOf (hit 2 15) (splitX (hit 2 23) (hit 2 27))) (splitY (hit 2
  16) (hit 2 17)))))) (hit 2 18)) (hit 2 19))))) (splitY (anyOf (anyOf (hit 1 28) (splitX
  (splitX (splitY (splitX (splitY (hit 1 46) (splitX (hit 1 52) (splitX (hit 1 59) (hit 1
  60)))) (splitY (hit 1 62) (splitX (splitX (hit 1 72) (hit 1 75)) (splitX (splitX (hit 1 83)
  (hit 1 86)) (splitX (hit 1 89) (hit 1 92)))))) (hit 1 43)) (splitY (splitY (hit 1 95)
  (splitX (splitY (hit 2 5) (hit 2 6)) (hit 2 9))) (hit 2 3))) (splitY (splitX (hit 2 21)
  (hit 2 25)) (hit 2 18)))) (splitY (anyOf (hit 1 29) (splitX (hit 1 33) (hit 2 12))) (hit 1
  30))) (hit 1 31)))

private def path3_072 : Route :=
  (anyOf (anyOf (hit 2 28) (splitX (anyOf (splitX (anyOf (anyOf (hit 2 39) (splitX (anyOf
  (hit 2 45) (splitY (splitY (anyOf (hit 2 46) (splitY (splitX (hit 2 50) (hit 2 56)) (hit 2
  48))) (splitX (hit 2 51) (hit 2 57))) (splitX (anyOf (hit 2 52) (splitY (hit 2 53) (splitX
  (hit 2 54) (hit 2 55)))) (anyOf (hit 2 58) (splitY (hit 2 59) (splitX (hit 2 60) (hit 2
  61))))))) (anyOf (anyOf (hit 2 62) (splitX (splitY (splitY (hit 2 68) (hit 2 69)) (hit 2
  70)) (splitY (splitY (hit 2 74) (hit 2 75)) (hit 2 76)))) (splitY (splitX (anyOf (hit 2 67)
  (splitY (hit 2 68) (hit 2 69))) (anyOf (hit 2 73) (splitY (splitX (hit 2 77) (hit 2 80))
  (hit 2 75)))) (anyOf (hit 2 66) (splitX (splitX (hit 2 71) (hit 2 72)) (splitX (splitX (hit
  2 78) (hit 2 79)) (splitX (hit 2 81) (splitY (hit 2 82) (hit 2 83)))))))))) (splitY (anyOf
  (splitX (splitY (splitY (hit 2 47) (hit 2 48)) (hit 2 49)) (splitY (splitX (hit 2 68) (hit
  2 74)) (hit 2 65))) (splitY (anyOf (splitX (splitY (hit 2 47) (hit 2 48)) (splitY (hit 2
  63) (hit 2 64))) (splitY (hit 2 41) (splitX (hit 2 48) (hit 2 64)))) (hit 2 43))) (hit 2
  44))) (hit 2 84)) (splitY (splitY (splitX (anyOf (hit 2 40) (splitY (hit 2 41) (hit 2 42)))
  (hit 2 85)) (hit 2 37)) (hit 2 38))) (anyOf (hit 2 86) (splitY (anyOf (hit 2 87) (splitY
  (hit 2 88) (hit 2 89))) (hit 2 90))))) (splitY (anyOf (splitX (splitY (hit 2 36) (hit 2
  37)) (hit 2 87)) (splitY (anyOf (hit 2 29) (splitY (hit 2 30) (hit 2 31))) (hit 2 32)))
  (anyOf (hit 2 33) (splitY (hit 2 34) (hit 2 35)))))

private def path3_073 : Route :=
  (anyOf (anyOf (hit 2 91) (splitX (splitX (anyOf (anyOf (hit 3 3) (splitX (anyOf (hit 3 7)
  (splitY (anyOf (hit 3 8) (splitY (hit 3 9) (hit 3 10))) (hit 3 11))) (anyOf (anyOf (hit 3
  12) (splitX (anyOf (hit 3 16) (splitY (hit 3 17) (hit 3 18))) (anyOf (hit 3 19) (splitY
  (hit 3 20) (hit 3 21))))) (splitY (splitY (hit 3 13) (hit 3 14)) (anyOf (hit 3 15) (splitX
  (hit 3 18) (hit 3 21))))))) (splitY (splitY (hit 3 4) (hit 3 5)) (hit 3 6))) (anyOf (hit 3
  22) (splitY (hit 3 23) (hit 3 25)))) (anyOf (hit 3 26) (splitY (hit 3 27) (hit 3 29)))))
  (splitY (anyOf (splitX (splitY (splitX (hit 3 4) (hit 3 24)) (hit 3 2)) (hit 3 27)) (splitY
  (anyOf (anyOf (hit 2 92) (splitX (anyOf (hit 3 1) (splitX (hit 3 4) (hit 3 24))) (hit 3
  28))) (splitY (hit 2 93) (hit 2 94))) (hit 2 95))) (hit 3 0)))

private def path3_074 : Route :=
  (anyOf (anyOf (hit 3 30) (splitX (anyOf (hit 3 38) (splitX (anyOf (anyOf (hit 3 42) (splitX
  (anyOf (hit 3 46) (splitY (anyOf (hit 3 47) (splitY (hit 3 48) (hit 3 49))) (anyOf (hit 3
  50) (splitY (hit 3 51) (hit 3 52))))) (anyOf (anyOf (hit 3 53) (splitX (anyOf (hit 3 58)
  (splitY (anyOf (hit 3 59) (splitY (hit 3 60) (hit 3 61))) (anyOf (hit 3 62) (splitX (hit 3
  64) (splitY (hit 3 66) (hit 3 67)))))) (anyOf (hit 3 68) (splitY (hit 3 69) (hit 3 72)))))
  (splitY (anyOf (splitX (splitY (hit 3 60) (hit 3 61)) (splitY (hit 3 70) (hit 3 71)))
  (splitY (anyOf (hit 3 55) (splitX (hit 3 60) (hit 3 70))) (hit 3 56))) (anyOf (hit 3 57)
  (splitX (splitY (hit 3 63) (splitX (hit 3 65) (hit 3 67))) (splitY (hit 3 73) (hit 3
  74)))))))) (splitY (splitX (hit 3 47) (hit 3 54)) (hit 3 45))) (hit 3 75))) (anyOf (hit 3
  79) (splitY (hit 3 80) (hit 3 84))))) (splitY (splitY (anyOf (anyOf (hit 3 31) (splitX
  (anyOf (splitX (anyOf (splitX (hit 3 48) (hit 3 55)) (splitY (hit 3 43) (hit 3 44))) (hit 3
  76)) (splitY (hit 3 39) (splitX (hit 3 44) (hit 3 77)))) (hit 3 81))) (splitY (hit 3 32)
  (anyOf (anyOf (hit 3 33) (splitX (hit 3 40) (hit 3 82))) (splitY (hit 3 34) (hit 3 35)))))
  (anyOf (hit 3 36) (splitX (hit 3 41) (hit 3 83)))) (anyOf (hit 3 37) (splitX (splitX (hit 3
  45) (hit 3 78)) (hit 3 84)))))

private def path3_075 : Route :=
  (anyOf (anyOf (hit 3 85) (splitX (anyOf (anyOf (hit 3 92) (splitX (splitX (anyOf (hit 4 3)
  (splitY (hit 4 4) (hit 4 7))) (anyOf (anyOf (hit 4 8) (splitX (anyOf (hit 4 13) (splitY
  (splitY (hit 4 15) (hit 4 18)) (anyOf (hit 4 19) (splitY (hit 4 20) (hit 4 21))))) (anyOf
  (splitX (anyOf (hit 4 30) (splitY (anyOf (splitX (splitY (splitY (hit 4 37) (hit 4 38))
  (hit 4 39)) (splitY (splitY (hit 4 49) (hit 4 50)) (hit 4 51))) (splitY (splitX (hit 4 36)
  (hit 4 48)) (splitX (hit 4 39) (hit 4 51)))) (anyOf (hit 4 35) (splitX (splitX (hit 4 42)
  (hit 4 45)) (splitX (hit 4 54) (hit 4 57)))))) (anyOf (hit 4 60) (splitY (anyOf (splitX
  (hit 4 66) (hit 4 69)) (splitY (hit 4 61) (hit 4 62))) (hit 4 63)))) (splitY (splitX
  (splitY (splitX (hit 4 36) (hit 4 48)) (splitX (hit 4 39) (hit 4 51))) (splitY (hit 4 61)
  (hit 4 62))) (splitX (splitX (splitY (hit 4 40) (splitX (hit 4 43) (hit 4 46))) (splitY
  (hit 4 52) (splitX (hit 4 55) (hit 4 58)))) (splitX (hit 4 67) (hit 4 70))))))) (splitY
  (anyOf (splitX (anyOf (hit 4 14) (splitY (hit 4 15) (hit 4 18))) (anyOf (hit 4 26) (splitY
  (splitX (hit 4 31) (hit 4 61)) (splitX (hit 4 34) (hit 4 62))))) (splitY (splitX (anyOf
  (hit 4 15) (splitY (hit 4 16) (hit 4 17))) (anyOf (splitX (splitY (hit 4 32) (hit 4 33))
  (hit 4 61)) (splitY (hit 4 27) (hit 4 28)))) (anyOf (hit 4 11) (splitX (hit 4 18) (splitX
  (hit 4 34) (hit 4 62)))))) (anyOf (hit 4 12) (splitX (anyOf (hit 4 19) (splitY (hit 4 20)
  (anyOf (hit 4 21) (splitX (splitY (hit 4 22) (hit 4 23)) (splitY (hit 4 24) (hit 4 25))))))
  (anyOf (hit 4 29) (splitX (splitY (splitX (hit 4 40) (hit 4 52)) (splitX (splitY (hit 4 41)
  (splitX (hit 4 44) (hit 4 47))) (splitY (hit 4 53) (splitX (hit 4 56) (hit 4 59)))))
  (splitY (hit 4 64) (anyOf (hit 4 65) (splitX (hit 4 68) (hit 4 71))))))))))) (hit 4 72)))
  (splitY (splitX (splitY (splitX (hit 4 5) (hit 4 9)) (hit 4 2)) (hit 4 73)) (hit 4 0)))
  (anyOf (hit 4 78) (splitY (hit 4 79) (hit 4 84))))) (splitY (anyOf (hit 3 86) (splitY
  (anyOf (anyOf (hit 3 87) (splitX (anyOf (splitX (splitX (hit 4 5) (hit 4 9)) (hit 4 74))
  (splitY (hit 3 93) (splitX (anyOf (hit 4 1) (splitX (hit 4 6) (hit 4 10))) (hit 4 75))))
  (hit 4 80))) (splitY (hit 3 88) (anyOf (splitX (anyOf (splitX (hit 4 1) (hit 4 75)) (splitY
  (hit 3 94) (hit 3 95))) (hit 4 81)) (splitY (hit 3 89) (splitX (hit 3 95) (hit 4 82))))))
  (anyOf (hit 3 90) (splitX (splitX (hit 4 2) (hit 4 76)) (hit 4 83))))) (anyOf (hit 3 91)
  (splitX (anyOf (hit 4 0) (splitX (splitX (hit 4 7) (hit 4 12)) (hit 4 77))) (hit 4 84)))))

private def path3_076 : Route :=
  (anyOf (anyOf (hit 4 85) (splitX (anyOf (anyOf (hit 4 90) (splitX (anyOf (splitX (anyOf
  (hit 5 5) (splitY (hit 5 6) (hit 5 11))) (anyOf (splitX (hit 5 15) (splitY (splitX (anyOf
  (hit 5 26) (splitY (hit 5 27) (hit 5 32))) (anyOf (splitX (splitY (splitX (splitY (hit 5
  50) (hit 5 51)) (hit 5 62)) (splitX (hit 5 52) (hit 5 63))) (splitY (splitX (splitY (hit 5
  70) (hit 5 71)) (splitY (hit 5 87) (hit 5 88))) (splitX (splitX (hit 5 76) (hit 5 83))
  (splitX (hit 5 95) (hit 6 7))))) (splitY (anyOf (hit 5 40) (splitX (splitX (splitY (hit 5
  50) (hit 5 51)) (hit 5 62)) (splitX (splitY (hit 5 70) (hit 5 71)) (splitY (splitX (hit 5
  93) (hit 6 5)) (splitX (hit 5 94) (hit 6 6)))))) (anyOf (hit 5 44) (splitX (splitX (hit 5
  52) (hit 5 63)) (splitX (hit 5 72) (hit 5 89))))))) (anyOf (hit 5 25) (splitX (anyOf (hit 5
  33) (splitY (hit 5 34) (hit 5 35))) (splitX (anyOf (splitX (hit 5 53) (hit 5 64)) (splitY
  (splitX (splitX (hit 5 56) (hit 5 59)) (hit 5 65)) (splitX (splitY (splitX (hit 5 57) (hit
  5 60)) (splitX (hit 5 58) (hit 5 61))) (hit 5 66)))) (anyOf (splitX (splitX (hit 5 77) (hit
  5 84)) (splitY (hit 5 90) (hit 5 91))) (splitY (splitX (splitX (splitY (hit 5 78) (splitY
  (hit 5 79) (hit 5 80))) (hit 5 85)) (splitX (splitY (hit 6 0) (splitY (hit 6 1) (hit 6 2)))
  (hit 6 8))) (splitX (splitX (splitY (hit 5 81) (hit 5 82)) (hit 5 86)) (splitX (splitY (hit
  6 3) (hit 6 4)) (hit 6 9)))))))))) (splitY (splitX (anyOf (hit 5 16) (splitY (hit 5 17)
  (hit 5 19))) (splitY (anyOf (hit 5 21) (splitY (splitX (hit 5 28) (hit 5 41)) (hit 5 23)))
  (anyOf (hit 5 24) (splitX (hit 5 32) (hit 5 44))))) (splitX (hit 5 20) (splitX (splitY (hit
  5 34) (anyOf (hit 5 35) (splitX (splitY (hit 5 36) (hit 5 37)) (splitY (hit 5 38) (hit 5
  39))))) (splitY (anyOf (hit 5 46) (splitX (hit 5 49) (hit 5 69))) (splitX (splitX (anyOf
  (hit 5 54) (splitY (hit 5 55) (splitX (hit 5 58) (hit 5 61)))) (hit 5 66)) (splitX (anyOf
  (hit 5 73) (splitY (hit 5 74) (hit 5 75))) (anyOf (hit 5 91) (splitY (hit 5 92) (splitX
  (hit 6 4) (hit 6 10)))))))))))) (splitY (splitY (splitX (hit 5 7) (splitX (hit 5 17)
  (splitY (hit 5 22) (splitX (hit 5 29) (hit 5 42))))) (hit 5 3)) (hit 5 4))) (anyOf (hit 6
  11) (splitY (anyOf (hit 6 12) (splitY (anyOf (hit 6 13) (splitY (hit 6 14) (hit 6 15)))
  (hit 6 17))) (hit 6 18))))) (splitY (anyOf (hit 4 91) (splitX (splitX (splitY (hit 5 7)
  (hit 5 10)) (splitY (splitX (hit 5 17) (splitY (splitX (hit 5 28) (splitX (hit 5 47) (hit 5
  67))) (splitX (splitY (hit 5 30) (hit 5 31)) (splitY (splitX (hit 5 48) (hit 5 68)) (hit 5
  43))))) (splitX (hit 5 19) (hit 5 24)))) (splitY (splitY (hit 6 14) (hit 6 15)) (hit 6
  17)))) (anyOf (hit 4 94) (splitX (splitX (hit 5 11) (splitX (hit 5 20) (splitX (splitY (hit
  5 34) (hit 5 35)) (hit 5 45)))) (hit 6 18))))) (anyOf (hit 6 19) (splitY (anyOf (hit 6 20)
  (splitY (anyOf (hit 6 21) (splitY (hit 6 22) (anyOf (hit 6 23) (splitX (hit 6 27) (hit 6
  28))))) (hit 6 25))) (hit 6 26))))) (splitY (anyOf (splitX (splitY (splitX (splitX (hit 5
  7) (splitY (hit 5 12) (splitX (hit 5 18) (hit 5 23)))) (hit 6 13)) (hit 4 93)) (splitY (hit
  6 21) (hit 6 25))) (splitY (anyOf (splitX (splitX (anyOf (hit 4 95) (splitY (hit 5 0)
  (splitX (hit 5 8) (splitX (hit 5 18) (hit 5 23))))) (hit 6 13)) (hit 6 21)) (splitY (anyOf
  (hit 4 86) (splitX (splitX (hit 5 0) (hit 6 14)) (hit 6 22))) (anyOf (splitX (anyOf (splitX
  (splitY (hit 5 1) (anyOf (hit 5 2) (splitX (hit 5 9) (hit 5 13)))) (hit 6 15)) (splitY (hit
  4 92) (splitX (hit 5 2) (hit 6 16)))) (hit 6 23)) (splitY (hit 4 87) (splitX (splitX (hit 5
  2) (hit 6 16)) (hit 6 24)))))) (anyOf (hit 4 88) (splitX (splitX (splitX (hit 5 10) (hit 5
  14)) (hit 6 17)) (hit 6 25))))) (anyOf (hit 4 89) (splitX (anyOf (hit 4 94) (splitX (anyOf
  (hit 5 4) (splitX (hit 5 11) (splitX (hit 5 20) (hit 5 25)))) (hit 6 18))) (hit 6 26)))))

private def path3_077 : Route :=
  (anyOf (anyOf (hit 6 29) (splitX (anyOf (hit 6 34) (splitX (anyOf (anyOf (hit 6 38) (splitX
  (hit 6 45) (anyOf (anyOf (hit 6 53) (splitX (hit 6 59) (splitY (splitX (hit 6 72) (splitY
  (hit 6 81) (hit 6 84))) (hit 6 71)))) (splitY (splitX (hit 6 60) (splitX (hit 6 72) (splitY
  (hit 6 81) (hit 6 84)))) (splitX (hit 6 66) (splitX (hit 6 78) (splitY (hit 6 85) (hit 6
  86)))))))) (splitY (splitX (hit 6 46) (splitX (hit 6 60) (hit 6 67))) (hit 6 44))) (hit 7
  14))) (anyOf (hit 7 26) (splitY (hit 7 27) (hit 7 36))))) (splitY (anyOf (splitX (splitX
  (splitX (hit 6 46) (splitY (splitX (hit 6 61) (hit 6 68)) (hit 6 58))) (hit 7 15)) (splitY
  (hit 7 28) (hit 7 35))) (splitY (anyOf (splitX (anyOf (splitX (anyOf (splitX (splitY (hit 6
  47) (hit 6 48)) (anyOf (splitX (splitY (hit 6 62) (hit 6 63)) (splitY (splitX (hit 6 73)
  (splitX (hit 6 87) (hit 7 0))) (splitX (hit 6 74) (splitY (splitX (hit 6 88) (hit 7 1))
  (splitX (hit 6 89) (splitY (splitX (hit 7 6) (hit 7 10)) (splitX (hit 7 7) (hit 7
  11)))))))) (splitY (hit 6 54) (splitX (hit 6 63) (splitY (splitX (hit 6 75) (hit 6 82))
  (splitX (hit 6 76) (splitX (hit 6 89) (splitY (hit 7 2) (hit 7 3))))))))) (splitY (hit 6
  39) (splitX (hit 6 48) (splitX (hit 6 63) (splitY (hit 6 69) (splitX (hit 6 76) (hit 6
  83))))))) (splitY (hit 7 16) (anyOf (hit 7 17) (splitY (hit 7 18) (hit 7 19))))) (splitY
  (hit 6 35) (splitX (splitY (hit 6 40) (hit 6 41)) (hit 7 17)))) (splitY (hit 7 29) (anyOf
  (hit 7 30) (splitY (hit 7 31) (anyOf (hit 7 32) (splitY (hit 7 33) (hit 7 34))))))) (splitY
  (anyOf (hit 6 30) (splitX (hit 6 35) (hit 7 29))) (anyOf (splitX (splitX (anyOf (splitX
  (hit 6 48) (splitY (hit 6 55) (splitX (hit 6 64) (hit 6 70)))) (splitY (hit 6 40) (splitX
  (hit 6 49) (splitX (hit 6 64) (hit 6 70))))) (hit 7 17)) (splitY (hit 7 31) (anyOf (hit 7
  32) (splitY (hit 7 33) (hit 7 34))))) (splitY (anyOf (hit 6 31) (splitX (anyOf (hit 6 36)
  (splitX (hit 6 40) (hit 7 18))) (hit 7 31))) (splitX (splitX (anyOf (anyOf (hit 6 41)
  (splitX (hit 6 49) (hit 6 56))) (splitY (hit 6 42) (anyOf (hit 6 43) (splitX (hit 6 50)
  (hit 6 57))))) (hit 7 19)) (hit 7 32)))))) (anyOf (hit 6 32) (splitX (anyOf (hit 6 37)
  (splitX (splitX (hit 6 51) (splitX (hit 6 65) (splitX (hit 6 77) (splitX (splitX (hit 6 90)
  (hit 6 93)) (splitX (hit 7 8) (hit 7 12)))))) (splitY (hit 7 20) (hit 7 21)))) (anyOf (hit
  7 35) (splitX (splitY (hit 7 37) (hit 7 38)) (splitY (splitX (hit 7 43) (splitY (hit 7 50)
  (hit 7 51))) (splitX (splitY (hit 7 44) (hit 7 45)) (splitY (hit 7 52) (hit 7 53))))))))))
  (anyOf (hit 6 33) (splitX (splitX (anyOf (hit 6 44) (splitX (hit 6 52) (splitX (hit 6 66)
  (anyOf (hit 6 71) (splitY (splitX (hit 6 79) (splitX (splitX (hit 6 91) (hit 6 94)) (splitX
  (hit 7 9) (hit 7 13)))) (splitX (hit 6 80) (splitX (splitX (hit 6 92) (hit 6 95)) (splitY
  (hit 7 4) (hit 7 5))))))))) (anyOf (hit 7 22) (splitY (hit 7 23) (splitY (hit 7 24) (hit 7
  25))))) (anyOf (hit 7 36) (splitY (splitX (splitY (hit 7 39) (hit 7 40)) (splitX (splitY
  (hit 7 46) (hit 7 47)) (splitY (splitY (splitX (hit 7 57) (hit 7 61)) (splitX (hit 7 58)
  (hit 7 62))) (splitY (splitX (hit 7 59) (hit 7 63)) (splitX (hit 7 60) (hit 7 64))))))
  (splitX (splitY (hit 7 41) (hit 7 42)) (splitY (splitX (hit 7 48) (hit 7 54)) (splitX (hit
  7 49) (splitY (hit 7 55) (hit 7 56)))))))))))

private def path3_078 : Route :=
  (anyOf (anyOf (hit 7 65) (splitX (anyOf (anyOf (hit 7 69) (splitX (anyOf (anyOf (hit 7 73)
  (splitX (hit 7 84) (hit 7 95))) (splitY (splitX (hit 7 85) (anyOf (hit 8 0) (splitX (hit 8
  6) (anyOf (hit 8 14) (splitY (hit 8 15) (hit 8 20)))))) (anyOf (hit 7 83) (splitX (hit 7
  92) (anyOf (hit 8 5) (splitX (hit 8 13) (splitX (hit 8 26) (splitY (hit 8 30) (hit 8
  31))))))))) (anyOf (hit 8 43) (splitY (hit 8 44) (hit 8 51))))) (splitY (splitX (hit 7 74)
  (hit 8 44)) (hit 7 72))) (hit 8 52))) (splitY (anyOf (splitX (splitY (splitX (hit 7 75)
  (hit 8 45)) (hit 7 71)) (hit 8 53)) (splitY (anyOf (splitX (anyOf (splitX (splitY (hit 7
  76) (splitX (hit 7 87) (splitX (hit 8 8) (splitY (hit 8 17) (splitX (hit 8 23) (splitX (hit
  8 32) (hit 8 36))))))) (hit 8 45)) (splitY (splitX (anyOf (hit 7 76) (splitX (hit 7 86)
  (splitX (hit 8 7) (hit 8 16)))) (hit 8 46)) (splitX (anyOf (splitX (splitY (hit 7 88) (hit
  7 89)) (splitY (splitX (hit 8 9) (hit 8 17)) (splitX (hit 8 10) (splitX (hit 8 23) (splitY
  (hit 8 27) (splitX (splitY (hit 8 33) (hit 8 34)) (splitY (hit 8 37) (splitX (hit 8 38)
  (hit 8 40))))))))) (splitY (splitX (hit 7 88) (splitX (hit 8 9) (hit 8 17))) (splitX (hit 7
  89) (splitX (hit 8 10) (splitY (hit 8 18) (splitX (hit 8 24) (splitY (hit 8 28) (hit 8
  29)))))))) (hit 8 47)))) (anyOf (hit 8 54) (splitY (hit 8 55) (hit 8 56)))) (splitY (anyOf
  (hit 7 66) (splitX (splitX (hit 7 76) (hit 8 46)) (hit 8 55))) (anyOf (splitX (anyOf
  (splitX (splitY (hit 7 77) (splitX (hit 7 89) (anyOf (hit 8 1) (splitX (hit 8 10) (splitY
  (hit 8 18) (splitX (hit 8 24) (splitY (anyOf (hit 8 28) (splitX (hit 8 33) (hit 8 37)))
  (hit 8 29)))))))) (anyOf (hit 8 47) (splitY (hit 8 48) (hit 8 49)))) (splitY (anyOf (hit 7
  70) (splitX (hit 7 77) (hit 8 48))) (splitX (splitY (hit 7 78) (splitX (hit 7 90) (anyOf
  (anyOf (hit 8 2) (splitX (hit 8 11) (hit 8 19))) (splitY (hit 8 3) (hit 8 4))))) (hit 8
  49)))) (anyOf (hit 8 56) (splitY (hit 8 57) (hit 8 58)))) (splitY (splitX (anyOf (hit 7 70)
  (splitX (hit 7 77) (hit 8 48))) (hit 8 57)) (splitX (splitX (splitY (hit 7 78) (anyOf
  (anyOf (hit 7 79) (splitX (hit 7 90) (hit 8 2))) (splitY (hit 7 80) (hit 7 81)))) (hit 8
  49)) (anyOf (hit 8 58) (splitY (hit 8 59) (hit 8 60)))))))) (anyOf (hit 7 67) (splitX
  (splitX (anyOf (hit 7 82) (splitX (hit 7 91) (splitX (hit 8 12) (splitX (hit 8 25) (splitX
  (hit 8 35) (splitX (hit 8 39) (splitX (hit 8 41) (hit 8 42)))))))) (hit 8 50)) (hit 8
  61))))) (anyOf (hit 7 68) (splitX (anyOf (hit 7 72) (splitX (anyOf (hit 7 83) (splitX
  (anyOf (hit 7 92) (splitY (hit 7 93) (hit 7 94))) (anyOf (hit 8 5) (splitX (hit 8 13)
  (splitY (hit 8 21) (hit 8 22)))))) (hit 8 51))) (hit 8 62)))))

private def path3_079 : Route :=
  (anyOf (anyOf (hit 8 63) (splitX (anyOf (anyOf (hit 8 67) (splitX (anyOf (anyOf (hit 8 70)
  (splitX (hit 8 78) (hit 8 91))) (splitY (splitY (splitX (hit 8 80) (splitY (hit 8 93) (hit
  8 94))) (hit 8 76)) (hit 8 77))) (anyOf (hit 9 57) (splitY (splitY (hit 9 59) (hit 9 66))
  (hit 9 67))))) (splitY (splitX (splitX (hit 8 79) (splitY (splitX (hit 9 9) (hit 9 17))
  (hit 9 5))) (hit 9 58)) (splitX (splitX (hit 8 88) (hit 9 6)) (hit 9 67)))) (anyOf (hit 9
  70) (splitY (anyOf (hit 9 71) (splitY (splitY (hit 9 73) (hit 9 74)) (hit 9 79))) (hit 9
  80))))) (splitY (anyOf (splitX (splitX (anyOf (hit 8 71) (splitX (hit 8 79) (splitY (hit 8
  92) (hit 9 5)))) (hit 9 58)) (hit 9 71)) (splitY (anyOf (splitX (anyOf (splitX (hit 8 72)
  (hit 9 59)) (splitY (anyOf (hit 8 68) (splitX (hit 8 73) (hit 9 60))) (splitX (anyOf
  (splitX (hit 8 82) (splitY (hit 8 95) (hit 9 0))) (splitY (splitX (hit 8 83) (splitX (hit 9
  10) (splitX (hit 9 23) (splitX (hit 9 34) (splitY (hit 9 43) (hit 9 44)))))) (splitX (hit 8
  84) (splitY (splitX (hit 9 12) (hit 9 18)) (splitX (hit 9 13) (splitX (hit 9 25) (splitY
  (splitY (hit 9 30) (splitX (hit 9 35) (splitX (hit 9 47) (hit 9 52)))) (splitY (splitX (hit
  9 37) (hit 9 46)) (hit 9 33))))))))) (hit 9 61)))) (anyOf (hit 9 72) (splitY (hit 9 73)
  (hit 9 74)))) (splitY (anyOf (hit 8 64) (splitX (splitX (anyOf (hit 8 73) (splitX (hit 8
  81) (hit 8 93))) (hit 9 60)) (hit 9 73))) (anyOf (splitX (splitX (splitY (hit 8 74) (splitX
  (hit 8 84) (anyOf (splitX (anyOf (hit 9 11) (splitY (hit 9 12) (hit 9 13))) (splitY (hit 9
  18) (splitX (hit 9 25) (splitY (anyOf (hit 9 29) (splitY (hit 9 30) (splitX (splitX (hit 9
  38) (hit 9 40)) (splitX (splitY (hit 9 48) (hit 9 49)) (splitY (hit 9 53) (hit 9 54))))))
  (anyOf (hit 9 31) (splitY (hit 9 32) (hit 9 33))))))) (splitY (anyOf (hit 9 1) (splitX (hit
  9 12) (splitX (hit 9 24) (hit 9 28)))) (splitX (anyOf (hit 9 13) (splitY (hit 9 14) (hit 9
  15))) (anyOf (splitX (hit 9 25) (splitY (hit 9 29) (splitX (hit 9 36) (hit 9 45)))) (splitY
  (splitX (hit 9 26) (splitY (hit 9 30) (splitX (splitX (hit 9 38) (hit 9 40)) (splitX
  (splitY (hit 9 48) (hit 9 49)) (splitY (hit 9 53) (hit 9 54)))))) (splitX (hit 9 27)
  (splitY (splitX (splitX (hit 9 39) (splitY (hit 9 41) (hit 9 42))) (splitX (splitY (hit 9
  50) (hit 9 51)) (splitY (hit 9 55) (hit 9 56)))) (hit 9 33)))))))))) (anyOf (hit 9 61)
  (splitY (hit 9 62) (hit 9 63)))) (anyOf (hit 9 74) (splitY (hit 9 75) (hit 9 76)))) (splitY
  (splitX (splitX (anyOf (hit 8 74) (splitX (hit 8 83) (hit 8 95))) (hit 9 62)) (hit 9 75))
  (splitX (splitX (anyOf (splitX (hit 8 84) (splitY (hit 9 1) (hit 9 2))) (splitY (anyOf (hit
  8 75) (splitX (hit 8 85) (hit 9 1))) (splitX (hit 8 86) (anyOf (hit 9 2) (splitY (anyOf
  (hit 9 3) (splitX (hit 9 14) (hit 9 19))) (anyOf (hit 9 4) (splitX (hit 9 15) (hit 9
  20)))))))) (anyOf (hit 9 63) (splitY (hit 9 64) (hit 9 65)))) (anyOf (hit 9 76) (splitY
  (hit 9 77) (hit 9 78)))))))) (anyOf (hit 8 65) (splitX (splitX (anyOf (hit 8 76) (splitX
  (hit 8 87) (hit 9 5))) (hit 9 66)) (hit 9 79))))) (anyOf (hit 8 66) (splitX (anyOf (hit 8
  69) (splitX (anyOf (hit 8 77) (splitX (anyOf (hit 8 88) (splitY (hit 8 89) (hit 8 90)))
  (anyOf (anyOf (hit 9 6) (splitX (hit 9 16) (splitY (hit 9 21) (hit 9 22)))) (splitY (hit 9
  7) (hit 9 8))))) (anyOf (hit 9 67) (splitY (hit 9 68) (hit 9 69))))) (anyOf (hit 9 80)
  (splitY (hit 9 81) (hit 9 82)))))))

private def path3_080 : Route :=
  (anyOf (anyOf (hit 9 83) (splitX (splitX (anyOf (anyOf (hit 9 91) (splitX (hit 10 3) (anyOf
  (anyOf (hit 10 18) (splitX (hit 10 35) (hit 10 50))) (splitY (hit 10 19) (hit 10 33)))))
  (splitY (splitY (splitX (splitY (hit 10 6) (hit 10 7)) (splitY (hit 10 21) (splitY (hit 10
  22) (hit 10 23)))) (hit 10 1)) (hit 10 2))) (anyOf (hit 11 26) (splitY (splitY (splitY (hit
  11 29) (hit 11 30)) (hit 11 53)) (hit 11 54)))) (anyOf (hit 11 68) (splitY (anyOf (hit 11
  69) (splitY (splitY (hit 11 71) (splitY (hit 11 73) (hit 11 74))) (hit 11 90))) (hit 11
  91))))) (splitY (anyOf (splitX (splitX (anyOf (splitX (anyOf (hit 10 4) (splitY (hit 10 5)
  (hit 10 14))) (splitY (anyOf (hit 10 20) (splitX (hit 10 36) (splitX (hit 10 63) (hit 10
  71)))) (hit 10 32))) (splitY (hit 9 92) (hit 10 1))) (anyOf (hit 11 27) (splitY (anyOf (hit
  11 28) (splitY (hit 11 29) (hit 11 30))) (hit 11 53)))) (anyOf (hit 11 69) (splitY (splitY
  (anyOf (hit 11 71) (splitX (splitY (hit 12 0) (hit 12 1)) (splitY (splitX (hit 12 21) (hit
  12 23)) (splitX (hit 12 22) (hit 12 24))))) (anyOf (hit 11 72) (splitY (splitX (hit 12 2)
  (hit 12 13)) (splitX (hit 12 3) (hit 12 14))))) (anyOf (hit 11 90) (splitX (hit 12 12) (hit
  12 20)))))) (splitY (anyOf (splitX (anyOf (splitX (hit 9 92) (hit 11 28)) (splitY (hit 9
  88) (splitX (hit 9 94) (hit 11 30)))) (anyOf (hit 11 70) (splitY (hit 11 71) (hit 11 72))))
  (splitY (anyOf (hit 9 84) (splitX (anyOf (hit 9 88) (splitX (anyOf (hit 9 93) (splitX (hit
  10 6) (anyOf (hit 10 21) (splitX (hit 10 37) (hit 10 51))))) (hit 11 29))) (hit 11 71)))
  (anyOf (splitX (splitX (splitY (anyOf (hit 9 95) (splitX (hit 10 8) (anyOf (hit 10 22)
  (splitX (hit 10 38) (splitX (hit 10 64) (splitY (hit 10 72) (hit 10 73))))))) (splitX (hit
  10 9) (splitY (anyOf (hit 10 24) (splitX (hit 10 39) (splitX (hit 10 65) (splitY (hit 10
  74) (hit 10 75))))) (anyOf (hit 10 25) (splitX (anyOf (hit 10 40) (splitY (hit 10 41) (hit
  10 44))) (splitY (anyOf (splitX (hit 10 66) (splitY (hit 10 76) (hit 10 77))) (splitY (hit
  10 54) (splitX (hit 10 67) (splitX (splitX (hit 10 85) (splitY (hit 10 88) (hit 10 89)))
  (splitY (hit 10 93) (hit 10 94)))))) (splitX (anyOf (hit 10 68) (splitY (hit 10 69) (hit 10
  70))) (splitY (anyOf (hit 10 78) (splitX (splitX (hit 10 87) (splitY (hit 10 90) (splitX
  (hit 10 91) (hit 10 92)))) (splitY (hit 10 95) (splitX (splitX (hit 11 9) (splitY (hit 11
  13) (splitX (hit 11 14) (splitX (splitY (hit 11 15) (splitX (hit 11 16) (hit 11 17))) (hit
  11 18))))) (splitX (hit 11 23) (hit 11 25)))))) (anyOf (hit 10 79) (splitX (hit 10 84)
  (splitY (hit 11 2) (hit 11 3)))))))))))) (anyOf (hit 11 30) (splitY (hit 11 31) (splitY
  (hit 11 32) (anyOf (hit 11 33) (splitY (hit 11 34) (splitY (hit 11 43) (hit 11 48))))))))
  (splitY (hit 11 73) (anyOf (hit 11 74) (splitY (hit 11 75) (splitY (anyOf (hit 11 77)
  (splitY (hit 11 78) (hit 11 79))) (anyOf (hit 11 82) (splitY (splitX (hit 12 8) (hit 12
  17)) (hit 11 86)))))))) (splitY (anyOf (hit 9 85) (splitX (splitX (anyOf (hit 9 95) (splitX
  (hit 10 8) (anyOf (hit 10 22) (splitX (hit 10 38) (hit 10 52))))) (hit 11 31)) (hit 11
  73))) (anyOf (splitX (splitX (anyOf (splitX (hit 10 9) (splitY (splitX (hit 10 39) (hit 10
  53)) (splitX (splitY (hit 10 41) (hit 10 44)) (splitY (splitX (hit 10 66) (splitY (splitX
  (hit 10 80) (splitX (hit 11 4) (hit 11 19))) (splitX (splitY (splitX (hit 10 86) (hit 10
  88)) (hit 10 82)) (splitY (splitX (splitX (hit 11 7) (splitY (hit 11 10) (hit 11 11)))
  (splitX (hit 11 22) (hit 11 24))) (splitX (splitX (hit 11 8) (hit 11 12)) (hit 11 20))))))
  (splitX (hit 10 68) (splitY (splitX (hit 10 83) (splitX (splitY (hit 11 5) (hit 11 6)) (hit
  11 21))) (splitX (hit 10 84) (hit 11 1)))))))) (splitY (anyOf (hit 10 0) (splitX (hit 10
  10) (hit 10 24))) (splitX (anyOf (hit 10 11) (splitY (hit 10 12) (hit 10 13))) (anyOf
  (splitX (splitY (hit 10 41) (splitY (hit 10 45) (hit 10 46))) (splitY (splitX (hit 10 66)
  (splitY (hit 10 76) (splitX (hit 10 81) (splitY (hit 10 93) (hit 10 94))))) (splitX (hit 10
  68) (splitY (splitX (hit 10 83) (splitY (hit 10 95) (hit 11 0))) (splitX (hit 10 84)
  (splitY (hit 11 2) (hit 11 3))))))) (splitY (anyOf (anyOf (hit 10 26) (splitX (hit 10 41)
  (splitY (hit 10 54) (hit 10 55)))) (splitY (hit 10 27) (splitX (hit 10 43) (hit 10 55))))
  (anyOf (anyOf (hit 10 29) (splitX (hit 10 44) (anyOf (hit 10 56) (splitY (hit 10 57) (hit
  10 58))))) (splitY (splitX (hit 10 45) (hit 10 57)) (splitX (hit 10 46) (hit 10 58)))))))))
  (splitY (hit 11 32) (anyOf (hit 11 33) (splitY (anyOf (hit 11 34) (splitY (hit 11 35)
  (anyOf (hit 11 36) (splitY (splitY (hit 11 37) (hit 11 38)) (anyOf (hit 11 39) (splitY (hit
  11 40) (splitY (hit 11 41) (splitX (splitY (hit 11 59) (splitX (hit 11 61) (hit 11 63)))
  (splitY (hit 11 65) (hit 11 66)))))))))) (anyOf (hit 11 42) (splitY (anyOf (hit 11 43)
  (splitY (hit 11 44) (anyOf (hit 11 45) (splitY (hit 11 46) (hit 11 47))))) (anyOf (hit 11
  48) (splitY (hit 11 49) (anyOf (hit 11 50) (splitY (hit 11 51) (splitY (hit 11 52) (splitX
  (splitY (hit 11 60) (splitX (hit 11 62) (hit 11 64))) (hit 11 67))))))))))))) (splitY (hit
  11 75) (anyOf (hit 11 76) (splitY (anyOf (hit 11 77) (splitY (hit 11 78) (anyOf (hit 11 79)
  (splitY (anyOf (hit 11 80) (splitX (hit 12 4) (hit 12 15))) (anyOf (hit 11 81) (splitX
  (splitY (hit 12 5) (splitY (hit 12 6) (hit 12 7))) (hit 12 16))))))) (anyOf (hit 11 82)
  (splitY (anyOf (anyOf (hit 11 83) (splitX (hit 12 8) (hit 12 17))) (splitY (hit 11 84)
  (anyOf (hit 11 85) (splitX (hit 12 9) (hit 12 18))))) (anyOf (hit 11 86) (splitY (hit 11
  87) (anyOf (splitX (splitY (hit 12 10) (hit 12 11)) (hit 12 19)) (splitY (hit 11 88) (hit
  11 89))))))))))) (splitY (splitX (splitX (splitX (hit 10 10) (hit 10 24)) (hit 11 32)) (hit
  11 75)) (splitX (splitX (splitX (splitY (hit 10 12) (hit 10 13)) (splitY (splitY (anyOf
  (hit 10 27) (splitX (hit 10 42) (hit 10 54))) (anyOf (hit 10 28) (splitX (hit 10 43) (hit
  10 55)))) (splitY (anyOf (hit 10 30) (splitX (hit 10 45) (hit 10 57))) (anyOf (hit 10 31)
  (splitX (hit 10 46) (hit 10 58)))))) (splitY (splitY (hit 11 35) (hit 11 36)) (splitY
  (anyOf (hit 11 43) (splitY (hit 11 44) (hit 11 45))) (hit 11 48)))) (splitY (splitY (hit 11
  78) (hit 11 79)) (splitY (anyOf (hit 11 83) (splitY (hit 11 84) (hit 11 85))) (hit 11
  86)))))))))) (anyOf (hit 9 86) (splitX (anyOf (hit 9 89) (splitX (anyOf (hit 10 1) (splitX
  (hit 10 14) (anyOf (hit 10 32) (splitX (hit 10 47) (hit 10 59))))) (hit 11 53))) (hit 11
  90))))) (anyOf (hit 9 87) (splitX (anyOf (hit 9 90) (splitX (anyOf (hit 10 2) (splitX
  (anyOf (hit 10 15) (splitY (hit 10 16) (hit 10 17))) (anyOf (anyOf (hit 10 33) (splitX (hit
  10 48) (anyOf (hit 10 60) (splitY (hit 10 61) (hit 10 62))))) (splitY (hit 10 34) (splitX
  (hit 10 49) (hit 10 62)))))) (anyOf (hit 11 54) (splitY (hit 11 55) (anyOf (hit 11 56)
  (splitY (hit 11 57) (hit 11 58))))))) (anyOf (hit 11 91) (splitY (hit 11 92) (anyOf (hit 11
  93) (splitY (hit 11 94) (hit 11 95)))))))))

private def path3_081 : Route :=
  (anyOf (anyOf (hit 12 25) (splitX (splitX (anyOf (anyOf (hit 12 32) (splitX (hit 12 41)
  (anyOf (hit 12 66) (splitX (hit 12 77) (hit 13 0))))) (splitY (hit 12 33) (hit 12 39)))
  (hit 14 13)) (hit 14 41))) (splitY (anyOf (splitX (splitX (splitY (anyOf (anyOf (hit 12 34)
  (splitX (hit 12 42) (hit 12 67))) (splitY (hit 12 35) (splitX (splitY (hit 12 45) (hit 12
  46)) (splitY (hit 12 70) (splitX (hit 12 80) (hit 13 3)))))) (hit 12 38)) (anyOf (hit 14
  14) (splitY (splitY (hit 14 16) (splitY (hit 14 18) (hit 14 19))) (hit 14 36)))) (anyOf
  (hit 14 42) (splitY (anyOf (hit 14 43) (splitY (hit 14 44) (splitY (hit 14 48) (hit 14
  51)))) (hit 14 71)))) (splitY (anyOf (splitX (splitX (anyOf (splitX (hit 12 42) (hit 12
  67)) (splitY (hit 12 35) (splitX (hit 12 44) (hit 12 69)))) (hit 14 15)) (anyOf (hit 14 43)
  (splitY (hit 14 44) (hit 14 47)))) (splitY (anyOf (hit 12 26) (splitX (anyOf (hit 12 29)
  (splitX (anyOf (hit 12 35) (splitX (hit 12 43) (anyOf (hit 12 68) (splitX (hit 12 78)
  (anyOf (hit 13 1) (splitX (hit 13 16) (splitX (hit 13 43) (hit 13 67)))))))) (hit 14 16)))
  (anyOf (hit 14 44) (splitY (hit 14 45) (hit 14 46))))) (anyOf (splitX (splitX (splitY
  (anyOf (hit 12 36) (splitX (hit 12 45) (hit 12 70))) (splitX (anyOf (hit 12 46) (splitY
  (hit 12 47) (splitY (hit 12 49) (hit 12 54)))) (anyOf (hit 12 71) (splitY (hit 12 72)
  (splitX (hit 12 82) (splitY (anyOf (hit 13 5) (splitX (hit 13 18) (splitY (hit 13 33) (hit
  13 34)))) (anyOf (hit 13 9) (splitX (hit 13 23) (splitY (splitX (splitX (hit 13 50) (splitY
  (hit 13 55) (hit 13 56))) (splitX (splitY (hit 13 76) (hit 13 77)) (hit 14 8))) (hit 13
  37)))))))))) (anyOf (hit 14 17) (splitY (hit 14 18) (hit 14 19)))) (anyOf (hit 14 47)
  (splitY (hit 14 48) (splitY (hit 14 52) (splitY (hit 14 53) (anyOf (hit 14 60) (splitY (hit
  14 61) (hit 14 66)))))))) (splitY (splitX (splitX (anyOf (hit 12 36) (splitX (hit 12 45)
  (anyOf (hit 12 70) (splitX (hit 12 79) (anyOf (hit 13 2) (splitX (hit 13 17) (hit 13
  32))))))) (hit 14 18)) (anyOf (hit 14 48) (splitY (hit 14 49) (hit 14 50)))) (anyOf (splitX
  (splitX (anyOf (splitX (splitY (hit 12 47) (splitY (splitY (hit 12 50) (splitY (hit 12 52)
  (hit 12 53))) (hit 12 54))) (splitY (splitX (hit 12 81) (hit 13 4)) (splitX (hit 12 82)
  (splitY (splitX (hit 13 18) (splitY (splitX (hit 13 44) (hit 13 68)) (splitX (splitX (hit
  13 49) (splitY (splitX (splitY (hit 13 58) (hit 13 59)) (hit 13 64)) (hit 13 53))) (splitY
  (splitX (splitX (hit 13 80) (splitY (hit 13 85) (splitX (hit 13 92) (hit 14 0)))) (hit 14
  6)) (splitX (hit 13 75) (hit 14 7)))))) (splitX (hit 13 23) (splitY (splitX (splitX (hit 13
  50) (hit 13 54)) (splitX (splitX (hit 13 82) (splitY (hit 13 88) (hit 13 89))) (hit 14 8)))
  (hit 13 37))))))) (splitY (anyOf (hit 12 37) (splitX (hit 12 47) (hit 12 72))) (splitX
  (anyOf (hit 12 48) (splitY (splitY (hit 12 50) (anyOf (hit 12 51) (splitY (hit 12 52) (hit
  12 53)))) (splitY (anyOf (hit 12 55) (splitY (hit 12 56) (hit 12 57))) (splitY (hit 12 59)
  (hit 12 60))))) (anyOf (splitX (splitY (hit 12 83) (splitY (hit 12 87) (hit 12 90)))
  (splitY (splitX (splitY (hit 13 19) (splitY (hit 13 21) (hit 13 22))) (splitY (hit 13 33)
  (splitX (splitX (hit 13 49) (splitY (hit 13 52) (hit 13 53))) (splitX (splitY (splitX (hit
  13 80) (splitY (hit 13 85) (hit 13 86))) (splitX (hit 13 81) (splitY (hit 13 87) (splitX
  (hit 13 93) (splitY (hit 14 1) (hit 14 2)))))) (splitY (hit 14 6) (hit 14 7)))))) (splitX
  (splitY (hit 13 24) (hit 13 26)) (splitY (splitX (splitX (hit 13 50) (splitY (hit 13 55)
  (splitX (splitY (hit 13 60) (hit 13 61)) (hit 13 65)))) (splitX (splitY (hit 13 76) (splitX
  (hit 13 83) (splitY (splitX (hit 13 94) (hit 14 3)) (hit 13 90)))) (splitY (hit 14 9) (hit
  14 10)))) (splitX (splitX (hit 13 51) (splitY (hit 13 57) (splitX (splitY (hit 13 62) (hit
  13 63)) (hit 13 66)))) (splitX (splitY (hit 13 78) (splitX (hit 13 84) (splitY (hit 13 91)
  (splitX (hit 13 95) (splitY (hit 14 4) (hit 14 5)))))) (splitY (hit 14 11) (hit 14
  12)))))))) (splitY (splitX (hit 12 83) (anyOf (hit 13 5) (splitY (hit 13 6) (splitX (hit 13
  20) (splitX (hit 13 45) (splitY (hit 13 70) (hit 13 71))))))) (splitX (hit 12 86) (anyOf
  (hit 13 9) (splitY (splitX (hit 13 24) (splitY (hit 13 35) (hit 13 36))) (splitX (hit 13
  26) (splitY (hit 13 38) (splitX (hit 13 46) (splitX (hit 13 79) (hit 14 12)))))))))))))
  (splitY (hit 14 20) (anyOf (hit 14 21) (splitY (anyOf (hit 14 22) (splitY (hit 14 23)
  (anyOf (hit 14 26) (splitY (hit 14 27) (hit 14 28))))) (anyOf (hit 14 29) (splitY (anyOf
  (hit 14 30) (splitY (hit 14 31) (hit 14 32))) (splitY (hit 14 34) (hit 14 35))))))))
  (splitY (hit 14 52) (splitY (anyOf (hit 14 53) (splitY (hit 14 54) (splitY (anyOf (hit 14
  57) (splitX (hit 14 80) (anyOf (hit 14 84) (splitY (hit 14 85) (splitX (hit 14 88) (hit 14
  91)))))) (anyOf (hit 14 58) (splitY (hit 14 59) (splitX (hit 14 81) (splitX (hit 14 89)
  (splitY (hit 14 92) (hit 14 93))))))))) (anyOf (hit 14 60) (splitY (anyOf (hit 14 61)
  (splitY (hit 14 62) (splitX (hit 14 82) (splitY (hit 14 86) (hit 14 87))))) (anyOf (hit 14
  66) (splitY (hit 14 67) (splitY (hit 14 69) (anyOf (hit 14 70) (splitX (hit 14 83) (splitX
  (hit 14 90) (hit 14 94)))))))))))) (splitY (splitX (splitX (splitX (hit 12 47) (anyOf (hit
  12 72) (splitX (hit 12 81) (hit 13 4)))) (hit 14 20)) (hit 14 52)) (splitX (splitX (anyOf
  (splitX (splitY (hit 12 49) (hit 12 54)) (splitY (splitX (hit 12 83) (hit 13 5)) (splitX
  (hit 12 86) (splitY (hit 13 10) (hit 13 13))))) (splitY (splitX (splitY (hit 12 50) (hit 12
  51)) (splitY (anyOf (hit 12 73) (splitX (hit 12 84) (splitX (hit 13 19) (hit 13 33))))
  (splitX (hit 12 85) (anyOf (splitX (hit 13 20) (splitX (hit 13 45) (hit 13 69))) (splitY
  (hit 13 7) (hit 13 8)))))) (splitX (splitY (anyOf (hit 12 55) (splitY (hit 12 56) (hit 12
  57))) (hit 12 58)) (splitY (splitX (anyOf (hit 12 87) (splitY (hit 12 88) (hit 12 89)))
  (anyOf (hit 13 10) (splitY (hit 13 11) (anyOf (hit 13 12) (splitX (hit 13 25) (hit 13
  36)))))) (splitX (hit 12 90) (splitY (hit 13 14) (hit 13 15))))))) (splitY (anyOf (hit 14
  22) (splitY (anyOf (hit 14 23) (splitY (hit 14 24) (hit 14 25))) (anyOf (hit 14 26) (splitY
  (hit 14 27) (hit 14 28))))) (anyOf (hit 14 29) (splitY (anyOf (hit 14 30) (splitY (hit 14
  31) (hit 14 32))) (hit 14 33))))) (splitY (anyOf (hit 14 53) (splitY (anyOf (hit 14 54)
  (splitY (hit 14 55) (hit 14 56))) (splitY (hit 14 57) (hit 14 58)))) (splitY (anyOf (hit 14
  61) (splitY (hit 14 62) (anyOf (hit 14 63) (splitY (hit 14 64) (hit 14 65))))) (anyOf (hit
  14 66) (splitY (hit 14 67) (hit 14 68)))))))))))) (anyOf (hit 12 27) (splitX (anyOf (hit 12
  30) (splitX (anyOf (hit 12 38) (splitX (hit 12 61) (splitX (hit 12 91) (splitX (hit 13 27)
  (splitX (hit 13 47) (hit 13 72)))))) (hit 14 36))) (anyOf (hit 14 71) (splitY (splitY (hit
  14 72) (hit 14 73)) (hit 14 74))))))) (anyOf (hit 12 28) (splitX (anyOf (hit 12 31) (splitX
  (anyOf (anyOf (hit 12 39) (splitX (anyOf (hit 12 62) (splitY (hit 12 63) (splitY (hit 12
  64) (hit 12 65)))) (anyOf (anyOf (hit 12 74) (splitX (hit 12 92) (splitX (hit 13 28)
  (splitY (hit 13 39) (hit 13 40))))) (splitY (hit 12 75) (anyOf (hit 12 76) (splitX (hit 12
  93) (splitX (hit 13 29) (splitX (hit 13 48) (splitY (hit 13 73) (hit 13 74))))))))))
  (splitY (hit 12 40) (splitX (splitY (hit 12 64) (hit 12 65)) (splitX (splitY (hit 12 94)
  (hit 12 95)) (splitX (splitY (hit 13 30) (hit 13 31)) (splitY (hit 13 41) (hit 13 42)))))))
  (anyOf (hit 14 37) (splitY (hit 14 38) (splitY (hit 14 39) (hit 14 40)))))) (anyOf (hit 14
  75) (splitY (hit 14 76) (anyOf (hit 14 77) (splitY (hit 14 78) (hit 14 79)))))))))

private def path3_082 : Route :=
  (anyOf (anyOf (hit 14 95) (splitX (anyOf (hit 15 4) (splitX (anyOf (anyOf (hit 15 9)
  (splitX (hit 15 18) (anyOf (hit 15 45) (splitX (hit 15 58) (splitY (splitY (hit 15 82) (hit
  15 95)) (hit 16 0)))))) (splitY (splitY (anyOf (hit 15 10) (splitX (hit 15 19) (hit 15
  46))) (hit 15 15)) (hit 15 16))) (hit 16 85))) (anyOf (hit 17 8) (splitY (splitY (hit 17
  10) (hit 17 29)) (hit 17 30))))) (splitY (anyOf (splitX (anyOf (hit 15 5) (splitY (anyOf
  (hit 15 6) (splitX (splitY (hit 15 11) (splitX (hit 15 21) (splitY (hit 15 49) (hit 15
  50)))) (hit 16 86))) (hit 15 8))) (anyOf (hit 17 9) (splitY (hit 17 10) (hit 17 29))))
  (splitY (anyOf (splitX (splitX (splitY (hit 15 11) (anyOf (splitX (anyOf (hit 15 21)
  (splitY (hit 15 22) (hit 15 23))) (anyOf (hit 15 48) (splitY (hit 15 49) (splitY (hit 15
  51) (splitX (hit 15 62) (hit 15 84)))))) (splitY (splitX (hit 15 22) (hit 15 49)) (splitX
  (hit 15 23) (splitY (hit 15 51) (splitX (hit 15 62) (hit 15 84))))))) (anyOf (hit 16 86)
  (splitY (hit 16 87) (hit 16 88)))) (anyOf (hit 17 10) (splitY (hit 17 11) (anyOf (hit 17
  12) (splitY (hit 17 13) (hit 17 14)))))) (splitY (anyOf (hit 15 0) (splitX (anyOf (hit 15
  7) (splitX (anyOf (hit 15 11) (splitX (hit 15 20) (anyOf (hit 15 47) (splitX (hit 15 59)
  (splitX (hit 16 4) (anyOf (hit 16 19) (splitY (hit 16 20) (hit 16 21)))))))) (hit 16 87)))
  (hit 17 11))) (anyOf (splitX (splitX (splitY (hit 15 12) (splitX (hit 15 23) (splitY (hit
  15 51) (splitX (hit 15 62) (splitY (hit 15 85) (splitX (hit 16 12) (splitY (hit 16 30) (hit
  16 33)))))))) (hit 16 88)) (hit 17 12)) (splitY (splitX (splitX (anyOf (hit 15 12) (splitX
  (hit 15 22) (anyOf (hit 15 49) (splitX (hit 15 60) (anyOf (hit 15 83) (splitX (hit 16 5)
  (splitY (hit 16 22) (hit 16 23)))))))) (hit 16 89)) (hit 17 13)) (anyOf (splitX (splitX
  (splitY (splitX (hit 15 24) (hit 15 51)) (splitX (anyOf (hit 15 25) (splitY (hit 15 26)
  (hit 15 33))) (splitY (splitX (hit 15 63) (anyOf (splitX (hit 16 7) (splitY (hit 16 27)
  (splitX (splitY (hit 16 37) (hit 16 38)) (splitY (hit 16 61) (hit 16 62))))) (splitY (hit
  15 86) (hit 15 87)))) (splitX (hit 15 70) (anyOf (hit 15 89) (splitX (hit 16 12) (splitY
  (hit 16 30) (hit 16 33)))))))) (anyOf (hit 16 90) (splitY (hit 16 91) (hit 16 92)))) (anyOf
  (hit 17 14) (splitY (hit 17 15) (hit 17 16)))) (splitY (splitX (splitX (anyOf (hit 15 13)
  (splitX (hit 15 24) (anyOf (hit 15 51) (splitX (hit 15 61) (splitX (hit 16 6) (anyOf (hit
  16 24) (splitY (hit 16 25) (hit 16 26)))))))) (hit 16 91)) (hit 17 15)) (anyOf (splitX
  (splitX (splitY (anyOf (splitX (anyOf (hit 15 26) (splitY (hit 15 27) (anyOf (hit 15 30)
  (splitY (hit 15 31) (hit 15 32))))) (anyOf (splitX (splitY (hit 15 64) (splitY (hit 15 68)
  (hit 15 69))) (splitY (hit 15 86) (splitX (hit 16 9) (splitX (splitY (splitX (hit 16 43)
  (hit 16 48)) (splitX (hit 16 44) (splitX (hit 16 51) (hit 16 56)))) (splitY (splitX (splitX
  (hit 16 68) (hit 16 75)) (hit 16 80)) (splitX (splitX (hit 16 69) (hit 16 76)) (hit 16
  81))))))) (splitY (hit 15 52) (splitX (hit 15 67) (anyOf (hit 15 87) (splitX (hit 16 9)
  (splitY (hit 16 28) (splitX (hit 16 38) (hit 16 62))))))))) (splitY (hit 15 14) (splitX
  (splitY (hit 15 31) (hit 15 32)) (splitX (hit 15 67) (splitX (hit 16 9) (splitY (splitX
  (hit 16 37) (hit 16 61)) (hit 16 29))))))) (anyOf (splitX (splitY (anyOf (hit 15 34)
  (splitY (hit 15 35) (hit 15 36))) (anyOf (hit 15 37) (splitY (hit 15 38) (hit 15 39))))
  (anyOf (splitX (splitY (splitY (hit 15 72) (hit 15 73)) (hit 15 74)) (splitY (splitX (hit
  16 13) (splitY (hit 16 31) (splitX (splitX (hit 16 45) (splitX (splitX (hit 16 54) (hit 16
  55)) (hit 16 57))) (splitX (splitX (hit 16 70) (hit 16 77)) (hit 16 82))))) (splitX (hit 16
  15) (splitX (splitY (hit 16 40) (splitX (hit 16 46) (splitX (splitY (hit 16 52) (hit 16
  53)) (hit 16 58)))) (splitY (hit 16 63) (splitX (splitX (hit 16 71) (hit 16 78)) (hit 16
  83))))))) (splitY (splitX (hit 15 71) (anyOf (hit 15 90) (splitX (hit 16 13) (splitY (hit
  16 31) (hit 16 32))))) (splitX (anyOf (hit 15 74) (splitY (hit 15 75) (hit 15 76))) (anyOf
  (splitX (hit 16 15) (splitY (hit 16 34) (splitX (splitX (hit 16 46) (hit 16 49)) (splitX
  (splitY (hit 16 66) (hit 16 67)) (hit 16 83))))) (splitY (hit 15 93) (hit 15 94)))))))
  (splitY (splitX (splitY (hit 15 35) (hit 15 36)) (splitY (hit 15 53) (splitX (hit 15 73)
  (splitX (hit 16 14) (splitX (hit 16 39) (splitX (splitX (hit 16 70) (hit 16 77)) (hit 16
  82))))))) (splitX (hit 15 37) (splitY (hit 15 54) (splitX (hit 15 76) (hit 15 94)))))))
  (anyOf (hit 16 92) (splitY (hit 16 93) (anyOf (hit 17 0) (splitY (hit 17 1) (hit 17 4))))))
  (splitY (anyOf (hit 17 17) (splitY (hit 17 18) (hit 17 19))) (anyOf (hit 17 22) (splitY
  (anyOf (hit 17 23) (splitY (hit 17 24) (hit 17 25))) (hit 17 26))))) (splitY (splitX
  (splitX (splitY (splitX (anyOf (hit 15 27) (splitY (hit 15 28) (hit 15 29))) (splitX (anyOf
  (hit 15 64) (splitY (hit 15 65) (hit 15 66))) (anyOf (hit 15 86) (splitX (hit 16 8) (splitX
  (splitY (hit 16 35) (hit 16 36)) (splitY (hit 16 59) (hit 16 60))))))) (splitX (splitY (hit
  15 31) (hit 15 32)) (splitX (anyOf (hit 15 67) (splitY (hit 15 68) (hit 15 69))) (splitY
  (anyOf (hit 15 88) (splitX (hit 16 10) (splitX (hit 16 37) (hit 16 61)))) (splitX (hit 16
  11) (hit 16 29)))))) (splitY (hit 16 94) (hit 16 95))) (splitY (hit 17 18) (anyOf (hit 17
  19) (splitY (hit 17 20) (hit 17 21))))) (splitX (splitX (splitY (splitX (anyOf (hit 15 34)
  (splitY (hit 15 35) (hit 15 36))) (anyOf (splitX (hit 15 71) (splitY (hit 15 91) (hit 15
  92))) (splitY (hit 15 53) (splitX (hit 15 73) (hit 15 92))))) (splitX (splitY (hit 15 38)
  (hit 15 39)) (anyOf (splitX (hit 15 74) (splitY (hit 15 93) (hit 15 94))) (splitY (hit 15
  54) (splitX (hit 15 76) (hit 15 94)))))) (splitY (anyOf (hit 17 1) (splitY (hit 17 2) (hit
  17 3))) (hit 17 4))) (splitY (anyOf (hit 17 23) (splitY (hit 17 24) (hit 17 25))) (anyOf
  (hit 17 26) (splitY (hit 17 27) (hit 17 28))))))))))))) (anyOf (hit 15 1) (splitX (splitX
  (anyOf (hit 15 15) (splitX (hit 15 40) (splitX (hit 15 77) (splitX (hit 16 16) (splitX
  (splitX (hit 16 47) (hit 16 50)) (splitX (splitX (splitY (splitY (hit 16 72) (hit 16 73))
  (hit 16 74)) (hit 16 79)) (hit 16 84))))))) (hit 17 5)) (hit 17 29))))) (anyOf (anyOf (hit
  15 2) (splitX (splitX (anyOf (anyOf (hit 15 16) (splitX (hit 15 41) (anyOf (anyOf (hit 15
  55) (splitX (hit 15 78) (splitY (hit 16 1) (hit 16 2)))) (splitY (hit 15 56) (hit 15
  57))))) (splitY (hit 15 17) (splitX (hit 15 42) (splitX (hit 15 79) (splitX (hit 16 17)
  (splitX (splitY (hit 16 41) (hit 16 42)) (splitY (hit 16 64) (hit 16 65)))))))) (hit 17 6))
  (anyOf (hit 17 30) (splitY (hit 17 31) (hit 17 32))))) (splitY (hit 15 3) (splitX (splitX
  (splitX (splitY (hit 15 43) (hit 15 44)) (splitX (splitY (hit 15 80) (hit 15 81)) (splitY
  (hit 16 3) (splitX (hit 16 18) (splitX (hit 16 42) (hit 16 65)))))) (hit 17 7)) (hit 17
  32))))))

private def path3_083 : Route :=
  (anyOf (anyOf (hit 17 33) (splitX (splitX (anyOf (anyOf (hit 17 38) (splitX (hit 17 44)
  (anyOf (hit 17 63) (splitX (hit 17 77) (anyOf (hit 18 10) (splitY (splitY (splitX (hit 18
  41) (hit 18 55)) (hit 18 37)) (hit 18 38))))))) (splitY (anyOf (splitX (hit 17 45) (hit 17
  64)) (splitY (anyOf (splitX (hit 17 46) (anyOf (splitX (hit 17 78) (hit 18 11)) (splitY
  (hit 17 65) (splitX (hit 17 80) (hit 18 15))))) (splitY (hit 17 39) (splitX (hit 17 48)
  (splitY (hit 17 66) (splitX (hit 17 84) (hit 18 19)))))) (hit 17 41))) (anyOf (hit 17 42)
  (splitX (hit 17 61) (anyOf (hit 17 72) (splitX (hit 18 8) (hit 18 38))))))) (anyOf (hit 18
  83) (splitY (anyOf (hit 18 84) (splitY (hit 18 85) (hit 19 4))) (hit 19 5)))) (anyOf (hit
  19 8) (splitY (splitY (anyOf (hit 19 9) (splitY (hit 19 10) (hit 19 11))) (hit 19 28)) (hit
  19 29))))) (splitY (anyOf (hit 17 34) (splitY (anyOf (splitX (splitX (splitY (hit 17 39)
  (splitX (hit 17 48) (splitY (hit 17 66) (splitX (splitY (hit 17 85) (hit 17 86)) (splitY
  (hit 18 20) (splitY (hit 18 23) (hit 18 30))))))) (splitY (hit 18 86) (hit 18 87))) (splitY
  (hit 19 10) (hit 19 11))) (splitY (anyOf (hit 17 35) (splitX (splitX (anyOf (hit 17 39)
  (splitX (hit 17 47) (anyOf (hit 17 65) (splitX (hit 17 79) (anyOf (hit 18 12) (splitY (hit
  18 13) (hit 18 14))))))) (hit 18 86)) (hit 19 10))) (anyOf (splitX (splitX (anyOf (splitX
  (splitY (hit 17 49) (hit 17 50)) (splitY (hit 17 66) (splitY (hit 17 67) (splitX (hit 17
  86) (splitY (hit 18 23) (hit 18 30)))))) (splitY (splitX (hit 17 49) (hit 17 66)) (splitX
  (hit 17 50) (splitY (hit 17 67) (splitX (hit 17 86) (splitY (hit 18 23) (splitX (hit 18 49)
  (hit 18 64)))))))) (hit 18 87)) (anyOf (hit 19 11) (splitY (hit 19 12) (hit 19 13))))
  (splitY (splitX (splitX (splitX (hit 17 49) (anyOf (hit 17 66) (splitX (anyOf (hit 17 81)
  (splitY (hit 17 82) (hit 17 83))) (anyOf (hit 18 16) (splitY (hit 18 17) (hit 18 18))))))
  (hit 18 88)) (hit 19 12)) (anyOf (splitX (splitX (splitY (splitX (hit 17 51) (anyOf (hit 17
  67) (splitX (hit 17 85) (hit 18 20)))) (splitX (hit 17 52) (splitY (splitX (hit 17 87)
  (splitY (hit 18 24) (anyOf (hit 18 25) (splitX (hit 18 46) (hit 18 59))))) (splitX (hit 17
  94) (splitY (hit 18 31) (hit 18 34)))))) (hit 18 89)) (anyOf (hit 19 13) (splitY (hit 19
  14) (hit 19 15)))) (splitY (splitX (splitX (splitX (hit 17 51) (anyOf (hit 17 67) (splitX
  (hit 17 85) (anyOf (anyOf (hit 18 20) (splitX (hit 18 42) (splitY (hit 18 56) (hit 18
  57)))) (splitY (hit 18 21) (hit 18 22)))))) (hit 18 90)) (hit 19 14)) (anyOf (splitX (anyOf
  (splitX (splitY (splitX (hit 17 53) (splitY (anyOf (hit 17 68) (splitX (hit 17 88) (hit 18
  24))) (splitX (anyOf (hit 17 91) (splitY (hit 17 92) (hit 17 93))) (anyOf (anyOf (hit 18
  25) (splitX (splitY (hit 18 47) (hit 18 48)) (splitY (hit 18 60) (hit 18 63)))) (splitY
  (hit 18 26) (hit 18 27)))))) (splitX (hit 17 56) (splitY (splitX (anyOf (hit 17 95) (splitY
  (hit 18 0) (hit 18 1))) (anyOf (hit 18 31) (splitY (hit 18 32) (anyOf (hit 18 33) (splitX
  (hit 18 50) (hit 18 65)))))) (anyOf (splitX (anyOf (hit 18 4) (splitY (hit 18 5) (hit 18
  6))) (anyOf (splitX (hit 18 51) (splitY (hit 18 66) (hit 18 67))) (splitY (hit 18 35)
  (splitX (hit 18 52) (hit 18 67))))) (splitY (hit 17 70) (splitX (hit 18 6) (hit 18
  36))))))) (anyOf (hit 18 91) (splitY (hit 18 92) (hit 18 95)))) (splitY (splitX (splitY
  (splitX (hit 17 54) (hit 17 68)) (splitX (hit 17 55) (splitX (splitY (hit 17 92) (hit 17
  93)) (splitY (splitX (hit 18 47) (hit 18 60)) (hit 18 27))))) (hit 18 92)) (splitX (splitY
  (splitY (hit 17 40) (splitX (hit 17 58) (splitX (splitY (hit 18 2) (hit 18 3)) (splitX (hit
  18 50) (splitX (splitX (hit 18 72) (hit 18 74)) (splitX (hit 18 79) (hit 18 81)))))))
  (splitX (hit 17 59) (splitY (hit 17 70) (splitX (hit 18 6) (hit 18 36))))) (splitY (splitY
  (hit 19 1) (hit 19 2)) (hit 19 3))))) (splitY (anyOf (hit 19 16) (splitY (hit 19 17) (hit
  19 18))) (anyOf (hit 19 21) (splitY (anyOf (hit 19 22) (splitY (hit 19 23) (hit 19 24)))
  (hit 19 25))))) (splitY (anyOf (splitX (splitX (splitY (splitX (hit 17 54) (splitX (splitY
  (hit 17 89) (hit 17 90)) (splitX (splitY (hit 18 44) (hit 18 45)) (splitX (splitY (hit 18
  70) (hit 18 71)) (splitY (hit 18 77) (hit 18 78)))))) (splitX (hit 17 55) (splitY (splitX
  (hit 17 92) (splitX (hit 18 47) (splitY (hit 18 61) (hit 18 62)))) (splitX (hit 17 93)
  (splitY (hit 18 28) (hit 18 29)))))) (splitY (hit 18 93) (hit 18 94))) (splitY (hit 19 17)
  (splitY (hit 19 19) (hit 19 20)))) (splitY (splitX (splitX (splitX (hit 17 54) (splitX (hit
  17 88) (splitX (hit 18 43) (hit 18 58)))) (hit 18 93)) (hit 19 17)) (splitX (splitX (splitX
  (hit 17 55) (splitY (splitX (hit 17 92) (hit 18 26)) (splitX (hit 17 93) (splitY (hit 18
  28) (hit 18 29))))) (hit 18 94)) (hit 19 18)))) (splitX (splitX (splitY (anyOf (splitX (hit
  17 57) (splitY (hit 17 69) (splitX (hit 18 1) (hit 18 33)))) (splitY (hit 17 40) (splitX
  (hit 17 58) (splitX (hit 18 1) (splitX (hit 18 50) (hit 18 65)))))) (splitX (hit 17 59)
  (splitY (hit 17 70) (splitX (hit 18 6) (hit 18 36))))) (splitY (anyOf (hit 19 0) (splitY
  (hit 19 1) (hit 19 2))) (hit 19 3))) (splitY (splitY (hit 19 23) (hit 19 24)) (splitY (hit
  19 26) (hit 19 27)))))))))))) (anyOf (hit 17 36) (splitX (splitX (anyOf (hit 17 41) (splitX
  (hit 17 60) (anyOf (hit 17 71) (splitX (hit 18 7) (splitX (hit 18 53) (splitX (splitX (hit
  18 73) (splitX (hit 18 75) (hit 18 76))) (splitX (hit 18 80) (hit 18 82)))))))) (hit 19 4))
  (hit 19 28))))) (anyOf (anyOf (hit 17 37) (splitX (splitX (anyOf (hit 17 42) (splitX (hit
  17 61) (anyOf (anyOf (hit 17 72) (splitX (hit 18 8) (anyOf (hit 18 38) (splitY (hit 18 39)
  (hit 18 40))))) (splitY (hit 17 73) (hit 17 74))))) (hit 19 5)) (hit 19 29))) (splitY
  (splitX (splitX (hit 17 43) (hit 19 6)) (hit 19 30)) (splitX (splitX (splitX (hit 17 62)
  (anyOf (splitX (hit 18 9) (splitX (hit 18 54) (splitY (hit 18 68) (hit 18 69)))) (splitY
  (hit 17 75) (hit 17 76)))) (hit 19 7)) (hit 19 31))))))

private def path3_084 : Route :=
  (anyOf (anyOf (hit 19 32) (splitX (splitX (anyOf (anyOf (hit 19 34) (splitX (hit 19 41)
  (anyOf (hit 19 61) (splitX (hit 19 73) (anyOf (hit 19 93) (splitY (splitY (splitX (hit 20
  29) (splitX (hit 20 63) (hit 20 65))) (hit 20 23)) (hit 20 24))))))) (splitY (anyOf (hit 19
  35) (splitY (splitX (hit 19 42) (anyOf (hit 19 62) (splitY (hit 19 63) (splitX (hit 19 75)
  (anyOf (hit 20 1) (splitY (hit 20 2) (hit 20 5))))))) (splitX (hit 19 57) (hit 19 69))))
  (anyOf (hit 19 39) (splitX (hit 19 58) (splitX (hit 19 91) (hit 20 24)))))) (anyOf (hit 20
  68) (splitY (anyOf (hit 20 69) (splitY (hit 20 70) (hit 20 85))) (hit 20 86)))) (anyOf (hit
  20 89) (splitY (splitY (anyOf (hit 20 90) (splitY (hit 20 91) (anyOf (hit 20 92) (splitY
  (hit 20 93) (hit 20 94))))) (hit 21 15)) (anyOf (hit 21 16) (splitY (hit 21 17) (hit 21
  18))))))) (splitY (splitY (anyOf (splitX (splitX (anyOf (splitX (splitY (hit 19 43) (hit 19
  44)) (splitY (hit 19 63) (splitY (hit 19 64) (splitX (hit 19 77) (splitY (splitX (hit 20
  30) (hit 20 45)) (splitX (hit 20 31) (hit 20 46))))))) (splitY (splitX (hit 19 43) (hit 19
  63)) (splitX (hit 19 44) (splitY (hit 19 64) (splitX (hit 19 77) (splitY (hit 20 6) (splitX
  (hit 20 31) (splitY (hit 20 47) (hit 20 55))))))))) (splitY (hit 20 71) (anyOf (hit 20 72)
  (splitY (hit 20 73) (hit 20 74))))) (splitY (hit 20 91) (splitY (hit 20 93) (splitY (hit 20
  95) (anyOf (hit 21 0) (splitY (hit 21 1) (hit 21 6))))))) (splitY (splitX (splitX (anyOf
  (hit 19 36) (splitX (hit 19 43) (anyOf (hit 19 63) (splitX (hit 19 74) (anyOf (hit 19 94)
  (splitY (hit 19 95) (hit 20 0))))))) (hit 20 71)) (hit 20 91)) (anyOf (splitX (splitX
  (anyOf (splitX (hit 19 44) (splitY (hit 19 64) (splitY (hit 19 65) (splitX (hit 19 79)
  (splitY (hit 20 9) (hit 20 16)))))) (splitY (splitX (hit 19 45) (splitX (hit 19 76) (hit 20
  2))) (splitX (hit 19 46) (splitY (splitX (hit 19 78) (hit 20 6)) (splitX (hit 19 79)
  (splitY (splitX (hit 20 32) (hit 20 47)) (splitX (hit 20 38) (hit 20 55)))))))) (anyOf (hit
  20 72) (splitY (hit 20 73) (hit 20 74)))) (anyOf (hit 20 92) (splitY (hit 20 93) (splitY
  (hit 20 95) (splitY (hit 21 1) (hit 21 6)))))) (splitY (splitX (splitX (splitX (hit 19 45)
  (anyOf (hit 19 64) (splitX (hit 19 76) (anyOf (hit 20 2) (splitY (hit 20 3) (hit 20 4))))))
  (hit 20 73)) (hit 20 93)) (anyOf (splitX (splitX (splitY (splitX (hit 19 47) (anyOf (hit 19
  65) (splitX (hit 19 78) (hit 20 6)))) (anyOf (splitX (hit 19 48) (splitY (splitX (hit 19
  80) (splitY (hit 20 10) (hit 20 11))) (splitX (hit 19 85) (splitY (hit 20 17) (hit 20
  20))))) (splitY (splitX (hit 19 49) (anyOf (splitX (hit 19 80) (splitY (hit 20 10) (splitY
  (hit 20 12) (hit 20 13)))) (splitY (splitX (hit 19 81) (hit 20 10)) (splitX (hit 19 82)
  (splitX (splitY (hit 20 36) (hit 20 37)) (splitY (hit 20 51) (hit 20 54))))))) (splitX (hit
  19 52) (splitY (splitX (hit 19 86) (anyOf (splitX (hit 20 39) (splitY (hit 20 57) (hit 20
  58))) (splitY (hit 20 18) (hit 20 19)))) (splitX (hit 19 88) (anyOf (splitX (hit 20 41)
  (hit 20 59)) (splitY (hit 20 21) (splitX (hit 20 42) (hit 20 60)))))))))) (anyOf (hit 20
  74) (splitY (hit 20 75) (splitY (hit 20 77) (anyOf (hit 20 80) (splitY (hit 20 81) (hit 20
  84))))))) (splitY (hit 20 95) (anyOf (hit 21 0) (splitY (splitY (hit 21 2) (hit 21 3))
  (splitY (anyOf (hit 21 7) (splitY (hit 21 8) (hit 21 9))) (anyOf (hit 21 12) (splitY (hit
  21 13) (hit 21 14)))))))) (splitY (splitX (splitX (splitX (hit 19 47) (splitX (hit 19 78)
  (anyOf (anyOf (hit 20 6) (splitX (hit 20 30) (hit 20 45))) (splitY (hit 20 7) (hit 20
  8))))) (hit 20 75)) (hit 20 95)) (anyOf (splitX (splitX (splitY (splitX (anyOf (hit 19 49)
  (splitY (hit 19 50) (hit 19 51))) (splitY (hit 19 66) (splitX (hit 19 82) (anyOf (hit 20
  11) (splitY (hit 20 12) (hit 20 13)))))) (anyOf (splitX (hit 19 52) (splitY (splitX (hit 19
  86) (splitX (hit 20 39) (hit 20 56))) (splitX (hit 19 88) (splitY (hit 20 21) (hit 20
  22))))) (splitY (splitX (splitY (hit 19 54) (hit 19 55)) (splitY (hit 19 67) (splitX (hit
  19 87) (splitX (hit 20 40) (splitX (hit 20 64) (splitX (hit 20 66) (hit 20 67)))))))
  (splitX (hit 19 56) (splitX (hit 19 88) (splitY (hit 20 21) (hit 20 22))))))) (anyOf (hit
  20 76) (splitY (splitY (hit 20 78) (hit 20 79)) (splitY (splitY (hit 20 82) (hit 20 83))
  (hit 20 84))))) (splitY (anyOf (hit 21 1) (splitY (hit 21 2) (splitY (hit 21 4) (hit 21
  5)))) (anyOf (hit 21 6) (splitY (splitY (hit 21 8) (splitY (hit 21 10) (hit 21 11)))
  (splitY (hit 21 13) (hit 21 14)))))) (splitY (anyOf (splitX (splitX (splitY (splitX (hit 19
  50) (splitX (hit 19 81) (splitX (splitY (hit 20 34) (hit 20 35)) (splitY (hit 20 49) (hit
  20 50))))) (splitX (hit 19 51) (splitY (splitX (hit 19 83) (splitX (hit 20 36) (splitY (hit
  20 52) (hit 20 53)))) (splitX (hit 19 84) (splitY (hit 20 14) (hit 20 15)))))) (splitY (hit
  20 78) (hit 20 79))) (splitY (hit 21 2) (splitY (hit 21 4) (hit 21 5)))) (splitY (splitX
  (splitX (splitX (hit 19 50) (splitX (hit 19 81) (splitX (hit 20 33) (hit 20 48)))) (hit 20
  78)) (hit 21 2)) (splitX (splitX (splitX (hit 19 51) (splitY (splitX (hit 19 83) (hit 20
  12)) (splitX (hit 19 84) (splitY (hit 20 14) (hit 20 15))))) (hit 20 79)) (hit 21 3))))
  (splitX (splitX (splitY (anyOf (splitX (hit 19 53) (splitY (hit 19 67) (splitX (hit 19 87)
  (hit 20 19)))) (splitY (hit 19 37) (splitX (hit 19 55) (splitX (hit 19 87) (splitX (hit 20
  40) (hit 20 58)))))) (splitX (hit 19 56) (splitY (hit 19 68) (splitX (hit 19 89) (splitX
  (hit 20 42) (hit 20 60)))))) (splitY (anyOf (hit 20 81) (splitY (hit 20 82) (hit 20 83)))
  (hit 20 84))) (splitY (splitY (hit 21 8) (hit 21 9)) (splitY (hit 21 13) (hit 21
  14)))))))))))) (anyOf (hit 19 33) (splitX (splitX (anyOf (hit 19 38) (splitX (hit 19 57)
  (anyOf (hit 19 69) (splitX (hit 19 90) (splitX (hit 20 43) (hit 20 61)))))) (hit 20 85))
  (hit 21 15)))) (anyOf (splitX (splitX (anyOf (anyOf (hit 19 39) (splitX (hit 19 58) (anyOf
  (anyOf (hit 19 70) (splitX (hit 19 91) (anyOf (hit 20 24) (splitY (hit 20 25) (hit 20
  26))))) (splitY (hit 19 71) (hit 19 72))))) (splitY (splitX (hit 19 59) (hit 19 71))
  (splitX (hit 19 60) (splitX (hit 19 92) (splitX (hit 20 44) (hit 20 62)))))) (hit 20 86))
  (hit 21 16)) (splitY (splitX (splitX (hit 19 40) (hit 20 87)) (hit 21 17)) (splitX (splitX
  (splitX (hit 19 60) (splitX (hit 19 92) (splitY (hit 20 27) (hit 20 28)))) (hit 20 88))
  (hit 21 18))))))

private def path3_085 : Route :=
  (anyOf (anyOf (hit 21 19) (splitX (splitX (anyOf (hit 21 25) (splitX (hit 21 32) (splitX
  (hit 21 58) (anyOf (hit 21 76) (splitY (splitY (splitX (hit 22 4) (splitX (hit 22 41) (hit
  22 45))) (hit 21 94)) (hit 21 95)))))) (hit 22 49)) (hit 22 65))) (splitY (anyOf (hit 21
  20) (splitY (anyOf (splitX (splitX (anyOf (anyOf (hit 21 26) (splitX (hit 21 33) (splitY
  (hit 21 51) (splitX (hit 21 60) (splitY (hit 21 78) (hit 21 81)))))) (splitY (splitX (hit
  21 34) (hit 21 51)) (anyOf (hit 21 28) (splitX (hit 21 35) (splitX (hit 21 60) (splitY (hit
  21 78) (splitY (hit 21 82) (hit 21 83)))))))) (hit 22 50)) (anyOf (hit 22 66) (splitY (hit
  22 67) (hit 22 68)))) (splitY (anyOf (hit 21 21) (splitX (splitX (anyOf (hit 21 27) (splitX
  (hit 21 34) (anyOf (hit 21 51) (splitX (hit 21 59) (anyOf (hit 21 77) (splitX (hit 22 5)
  (splitY (hit 22 19) (hit 22 20)))))))) (hit 22 51)) (hit 22 67))) (anyOf (splitX (anyOf
  (splitX (splitX (anyOf (hit 21 35) (splitY (hit 21 36) (hit 21 37))) (splitY (hit 21 52)
  (splitX (hit 21 62) (splitY (hit 21 82) (splitX (hit 22 7) (splitY (hit 22 24) (hit 22
  32))))))) (hit 22 52)) (splitY (splitX (splitX (hit 21 36) (splitX (hit 21 61) (hit 21
  78))) (hit 22 53)) (splitX (splitX (hit 21 37) (splitY (splitX (hit 21 63) (hit 21 82))
  (splitX (hit 21 64) (splitY (splitX (hit 22 8) (hit 22 24)) (hit 21 87))))) (hit 22 54))))
  (anyOf (hit 22 68) (splitY (hit 22 69) (hit 22 70)))) (splitY (splitX (splitX (splitX (hit
  21 36) (splitX (hit 21 61) (anyOf (hit 21 78) (splitY (hit 21 79) (hit 21 80))))) (hit 22
  53)) (hit 22 69)) (anyOf (splitX (splitX (splitY (splitX (hit 21 38) (splitX (hit 21 63)
  (anyOf (hit 21 82) (splitX (hit 22 6) (hit 22 21))))) (anyOf (splitX (anyOf (hit 21 39)
  (splitY (hit 21 40) (splitY (hit 21 44) (hit 21 47)))) (splitY (splitX (hit 21 65) (splitY
  (hit 21 84) (anyOf (hit 21 85) (splitX (hit 22 10) (hit 22 25))))) (splitX (hit 21 68)
  (splitY (anyOf (hit 21 88) (splitX (hit 22 13) (splitX (hit 22 43) (hit 22 47)))) (anyOf
  (hit 21 91) (splitX (hit 22 15) (splitY (hit 22 37) (hit 22 38)))))))) (splitY (splitX (hit
  21 40) (splitX (hit 21 65) (splitY (hit 21 84) (splitX (hit 22 10) (splitY (hit 22 26) (hit
  22 29)))))) (splitX (hit 21 43) (splitY (splitX (hit 21 69) (splitX (hit 22 13) (hit 22
  33))) (splitX (hit 21 71) (splitX (hit 22 15) (hit 22 36)))))))) (anyOf (hit 22 54) (splitY
  (hit 22 55) (hit 22 56)))) (anyOf (hit 22 70) (splitY (hit 22 71) (anyOf (hit 22 72)
  (splitY (hit 22 73) (splitY (hit 22 76) (hit 22 77))))))) (splitY (splitX (splitX (splitX
  (hit 21 38) (splitX (hit 21 63) (anyOf (hit 21 82) (splitX (hit 22 6) (anyOf (hit 22 21)
  (splitY (hit 22 22) (hit 22 23))))))) (hit 22 55)) (hit 22 71)) (anyOf (splitX (splitX
  (anyOf (splitX (splitY (hit 21 40) (hit 21 43)) (splitY (splitX (hit 21 65) (splitY (hit 21
  84) (splitX (hit 22 10) (hit 22 25)))) (splitY (splitX (hit 21 69) (splitX (hit 22 13)
  (splitX (hit 22 43) (hit 22 47)))) (splitX (hit 21 71) (splitY (hit 21 92) (hit 21 93))))))
  (splitY (splitX (splitY (hit 21 41) (hit 21 42)) (splitY (splitX (hit 21 66) (hit 21 84))
  (splitX (hit 21 67) (splitX (hit 22 10) (splitY (hit 22 26) (hit 22 29)))))) (splitY
  (splitX (splitY (hit 21 45) (hit 21 46)) (splitY (hit 21 53) (splitX (hit 21 70) (splitX
  (hit 22 14) (splitX (hit 22 44) (hit 22 48)))))) (splitX (hit 21 47) (splitX (hit 21 71)
  (splitY (hit 21 92) (hit 21 93))))))) (anyOf (hit 22 56) (splitY (hit 22 57) (hit 22 60))))
  (anyOf (hit 22 72) (splitY (splitY (hit 22 74) (hit 22 75)) (splitY (hit 22 76) (hit 22
  77))))) (splitY (anyOf (splitX (splitX (splitY (splitX (hit 21 41) (splitX (hit 21 66)
  (splitX (hit 22 9) (splitX (hit 22 42) (hit 22 46))))) (splitX (hit 21 42) (splitX (hit 21
  67) (splitY (splitX (hit 22 11) (splitY (hit 22 27) (hit 22 28))) (splitX (hit 22 12)
  (splitY (hit 22 30) (hit 22 31))))))) (hit 22 57)) (splitY (hit 22 74) (hit 22 75)))
  (splitY (splitX (splitX (splitX (hit 21 41) (splitX (hit 21 66) (splitX (hit 22 9) (splitX
  (hit 22 42) (hit 22 46))))) (hit 22 58)) (hit 22 74)) (splitX (splitX (splitX (hit 21 42)
  (splitX (hit 21 67) (splitY (hit 21 86) (splitX (hit 22 12) (splitY (hit 22 30) (hit 22
  31)))))) (hit 22 59)) (hit 22 75)))) (splitX (splitX (splitY (anyOf (splitX (hit 21 44)
  (splitX (hit 21 69) (splitY (hit 21 89) (hit 21 90)))) (splitY (hit 21 29) (splitX (hit 21
  46) (splitX (hit 21 70) (splitX (hit 22 14) (splitY (hit 22 34) (hit 22 35))))))) (splitX
  (hit 21 47) (anyOf (splitX (hit 21 71) (splitY (hit 21 92) (splitX (hit 22 16) (hit 22
  38)))) (splitY (hit 21 54) (splitX (hit 21 72) (splitX (hit 22 16) (hit 22 38))))))) (anyOf
  (hit 22 60) (splitY (hit 22 61) (hit 22 62)))) (splitY (hit 22 76) (hit 22 77)))))))))))
  (anyOf (hit 21 22) (splitX (anyOf (hit 21 24) (splitX (anyOf (hit 21 30) (splitX (hit 21
  48) (anyOf (hit 21 55) (splitX (hit 21 73) (hit 21 94))))) (hit 22 63))) (hit 22 78)))))
  (anyOf (hit 21 23) (splitX (splitX (anyOf (splitX (hit 21 49) (anyOf (anyOf (hit 21 56)
  (splitX (hit 21 74) (anyOf (anyOf (hit 21 95) (splitX (hit 22 17) (hit 22 39))) (splitY
  (hit 22 0) (hit 22 1))))) (splitY (hit 21 57) (splitX (hit 21 75) (splitX (hit 22 18) (hit
  22 40)))))) (splitY (hit 21 31) (splitX (hit 21 50) (splitX (hit 21 75) (splitY (hit 22 2)
  (hit 22 3)))))) (hit 22 64)) (hit 22 79)))))

private def path3_086 : Route :=
  (anyOf (anyOf (hit 22 80) (splitX (splitX (splitX (hit 22 95) (splitX (hit 23 29) (splitY
  (hit 23 46) (hit 23 58)))) (hit 24 2)) (hit 24 16))) (splitY (anyOf (hit 22 81) (splitY
  (anyOf (hit 22 82) (splitY (anyOf (hit 22 83) (splitX (splitX (anyOf (hit 22 87) (splitX
  (hit 23 0) (anyOf (hit 23 16) (splitX (hit 23 30) (anyOf (hit 23 47) (splitX (hit 23 61)
  (hit 23 74))))))) (hit 24 3)) (hit 24 17))) (anyOf (anyOf (hit 22 84) (splitX (anyOf
  (splitX (anyOf (splitX (hit 23 1) (splitY (hit 23 17) (splitX (hit 23 32) (splitY (hit 23
  49) (splitX (hit 23 64) (hit 23 80)))))) (splitY (hit 22 88) (anyOf (hit 22 89) (splitX
  (hit 23 3) (hit 23 18))))) (hit 24 4)) (splitY (splitX (hit 22 88) (hit 24 5)) (splitX
  (splitX (hit 23 3) (splitY (hit 23 19) (hit 23 20))) (hit 24 6)))) (hit 24 18))) (splitY
  (splitX (splitX (splitX (hit 23 2) (anyOf (hit 23 17) (splitX (hit 23 31) (anyOf (hit 23
  48) (splitX (hit 23 62) (splitY (hit 23 75) (hit 23 76))))))) (hit 24 5)) (hit 24 19))
  (anyOf (splitX (splitX (splitY (anyOf (hit 22 90) (splitX (hit 23 4) (hit 23 19))) (splitX
  (hit 23 5) (splitY (anyOf (hit 23 21) (splitX (hit 23 34) (splitY (hit 23 50) (hit 23
  51)))) (anyOf (hit 23 23) (splitX (hit 23 39) (splitX (hit 23 69) (splitY (hit 23 85) (hit
  23 87)))))))) (hit 24 6)) (hit 24 20)) (splitY (splitX (splitX (splitX (hit 23 4) (splitX
  (hit 23 33) (anyOf (hit 23 49) (splitX (hit 23 63) (anyOf (hit 23 77) (splitY (hit 23 78)
  (hit 23 79))))))) (hit 24 7)) (hit 24 21)) (anyOf (splitX (splitX (anyOf (splitX (hit 23 5)
  (splitY (splitX (hit 23 34) (splitY (hit 23 50) (splitX (hit 23 66) (splitX (hit 23 92)
  (hit 23 95))))) (splitX (hit 23 39) (splitY (splitX (hit 23 70) (splitX (hit 23 93) (hit 24
  0))) (splitY (hit 23 56) (hit 23 57)))))) (splitY (splitX (hit 23 6) (anyOf (splitX (hit 23
  34) (splitY (hit 23 50) (hit 23 51))) (splitY (hit 23 22) (splitX (hit 23 36) (hit 23
  51))))) (anyOf (splitX (hit 23 9) (splitY (splitX (hit 23 40) (hit 23 54)) (hit 23 25)))
  (splitY (splitX (hit 23 10) (splitX (hit 23 40) (splitX (hit 23 70) (hit 23 85)))) (splitX
  (hit 23 12) (splitX (hit 23 42) (splitY (hit 23 56) (hit 23 57)))))))) (hit 24 8)) (hit 24
  22)) (splitY (anyOf (splitX (splitX (splitY (splitX (hit 23 7) (anyOf (hit 23 22) (splitX
  (hit 23 35) (hit 23 50)))) (splitX (hit 23 8) (anyOf (splitX (hit 23 36) (splitY (hit 23
  52) (hit 23 53))) (splitY (splitX (hit 23 37) (splitX (hit 23 67) (hit 23 82))) (splitX
  (hit 23 38) (splitX (hit 23 68) (splitY (hit 23 83) (hit 23 84)))))))) (hit 24 9)) (hit 24
  23)) (splitY (splitX (splitX (splitX (hit 23 7) (splitX (hit 23 35) (splitX (hit 23 65)
  (hit 23 81)))) (hit 24 10)) (hit 24 24)) (splitX (splitX (splitX (hit 23 8) (splitX (hit 23
  36) (splitY (hit 23 52) (splitX (hit 23 68) (splitY (hit 23 83) (hit 23 84)))))) (hit 24
  11)) (hit 24 25)))) (anyOf (splitX (splitY (splitX (splitY (hit 22 91) (splitX (hit 23 11)
  (splitX (hit 23 41) (hit 23 55)))) (hit 24 12)) (splitX (splitX (hit 23 12) (splitX (hit 23
  42) (splitY (hit 23 56) (hit 23 57)))) (hit 24 13))) (hit 24 26)) (splitY (splitX (splitX
  (anyOf (splitX (hit 23 10) (splitY (hit 23 24) (splitX (hit 23 41) (splitX (hit 23 71) (hit
  23 86))))) (splitY (hit 22 91) (splitX (hit 23 11) (splitX (hit 23 41) (splitX (hit 23 71)
  (hit 23 86)))))) (hit 24 12)) (hit 24 27)) (splitX (splitX (splitX (hit 23 12) (splitY (hit
  23 26) (splitX (hit 23 43) (splitX (hit 23 72) (hit 23 88))))) (hit 24 13)) (hit 24
  28)))))))))))) (anyOf (hit 22 85) (splitX (splitX (anyOf (hit 22 92) (splitX (hit 23 13)
  (hit 23 27))) (hit 24 14)) (hit 24 29))))) (anyOf (hit 22 86) (splitX (splitX (anyOf (anyOf
  (hit 22 93) (splitX (hit 23 14) (anyOf (splitX (hit 23 44) (anyOf (anyOf (hit 23 58)
  (splitX (hit 23 73) (anyOf (anyOf (hit 23 89) (splitX (hit 23 94) (hit 24 1))) (splitY (hit
  23 90) (hit 23 91))))) (splitY (hit 23 59) (hit 23 60)))) (splitY (hit 23 28) (splitX (hit
  23 45) (hit 23 60)))))) (splitY (hit 22 94) (splitX (hit 23 15) (splitX (hit 23 45) (hit 23
  60))))) (hit 24 15)) (hit 24 30)))))

private def path3_087 : Route :=
  (anyOf (hit 24 31) (splitY (splitY (anyOf (hit 24 32) (splitY (anyOf (hit 24 33) (splitX
  (splitX (hit 24 40) (hit 25 10)) (hit 25 24))) (anyOf (hit 24 34) (splitY (anyOf (hit 24
  35) (splitX (splitX (anyOf (hit 24 41) (splitX (hit 24 53) (hit 24 66))) (hit 25 11)) (hit
  25 25))) (anyOf (anyOf (hit 24 36) (splitX (anyOf (splitX (anyOf (hit 24 42) (splitY (hit
  24 43) (splitX (hit 24 55) (splitY (splitX (hit 24 82) (hit 24 90)) (splitX (hit 24 84)
  (hit 24 94)))))) (hit 25 12)) (splitY (hit 24 39) (splitX (hit 24 44) (hit 25 14)))) (hit
  25 26))) (splitY (splitX (splitX (splitX (hit 24 54) (anyOf (hit 24 67) (splitX (hit 24 81)
  (hit 24 89)))) (hit 25 13)) (hit 25 27)) (anyOf (splitX (splitX (splitY (splitX (hit 24 56)
  (splitX (hit 24 82) (splitY (hit 24 91) (hit 24 92)))) (splitX (hit 24 61) (splitY (splitX
  (hit 24 85) (hit 24 95)) (splitX (hit 24 87) (splitY (hit 25 1) (hit 25 2)))))) (hit 25
  14)) (hit 25 28)) (splitY (anyOf (splitX (splitX (anyOf (hit 24 45) (splitY (hit 24 46)
  (anyOf (hit 24 47) (splitX (hit 24 58) (hit 24 69))))) (hit 25 15)) (hit 25 29)) (splitY
  (splitX (splitX (anyOf (hit 24 46) (splitX (hit 24 57) (hit 24 68))) (hit 25 16)) (hit 25
  30)) (splitX (splitX (anyOf (splitX (hit 24 58) (splitY (hit 24 70) (hit 24 71))) (splitY
  (splitX (hit 24 59) (hit 24 70)) (splitX (hit 24 60) (splitX (hit 24 83) (hit 24 93)))))
  (hit 25 17)) (hit 25 31)))) (anyOf (splitX (anyOf (splitX (splitY (hit 24 48) (hit 24 51))
  (hit 25 18)) (splitY (splitX (splitX (hit 24 62) (hit 24 72)) (hit 25 19)) (splitX (splitX
  (hit 24 64) (hit 24 75)) (hit 25 20)))) (hit 25 32)) (splitY (splitX (splitX (anyOf (splitX
  (hit 24 62) (splitY (hit 24 73) (splitX (hit 24 86) (hit 25 0)))) (splitY (hit 24 49)
  (anyOf (hit 24 50) (splitX (hit 24 63) (hit 24 74))))) (hit 25 19)) (hit 25 33)) (splitX
  (splitX (splitX (hit 24 64) (splitY (hit 24 76) (hit 24 77))) (hit 25 20)) (hit 25
  34)))))))))))) (hit 24 37)) (anyOf (hit 24 38) (splitX (splitX (anyOf (hit 24 52) (splitX
  (hit 24 65) (anyOf (anyOf (hit 24 78) (splitX (hit 24 88) (anyOf (anyOf (hit 25 3) (splitX
  (hit 25 6) (anyOf (hit 25 7) (splitX (hit 25 8) (hit 25 9))))) (splitY (hit 25 4) (hit 25
  5))))) (splitY (hit 24 79) (hit 24 80))))) (anyOf (hit 25 21) (splitY (hit 25 22) (hit 25
  23)))) (anyOf (hit 25 35) (splitY (hit 25 36) (hit 25 37)))))))

private def path3_088 : Route :=
  (anyOf (hit 25 38) (splitY (splitY (anyOf (hit 25 39) (splitY (hit 25 40) (anyOf (hit 25
  41) (splitY (anyOf (hit 25 42) (splitX (hit 25 56) (hit 25 91))) (anyOf (hit 25 43) (splitY
  (anyOf (hit 25 44) (splitX (anyOf (hit 25 57) (splitX (hit 25 61) (hit 25 83))) (hit 25
  92))) (anyOf (hit 25 45) (splitY (anyOf (anyOf (hit 25 46) (splitX (splitX (hit 25 62) (hit
  25 84)) (hit 25 93))) (splitY (hit 25 47) (anyOf (anyOf (hit 25 48) (splitX (anyOf (hit 25
  58) (splitX (splitY (hit 25 63) (hit 25 64)) (hit 25 85))) (hit 25 94))) (splitY (hit 25
  49) (splitX (splitX (hit 25 64) (hit 25 86)) (hit 25 95)))))) (anyOf (anyOf (hit 25 50)
  (splitX (splitX (hit 25 65) (hit 25 87)) (hit 26 0))) (splitY (anyOf (splitX (hit 25 59)
  (hit 26 1)) (splitY (hit 25 51) (anyOf (hit 25 52) (splitX (anyOf (hit 25 60) (splitX (hit
  25 66) (hit 25 88))) (hit 26 2))))) (anyOf (hit 25 53) (splitX (splitX (anyOf (hit 25 67)
  (splitY (hit 25 68) (hit 25 69))) (hit 25 89)) (hit 26 3))))))))))))) (hit 25 54)) (anyOf
  (hit 25 55) (splitX (splitX (anyOf (hit 25 70) (splitX (anyOf (hit 25 71) (splitY (hit 25
  72) (hit 25 73))) (anyOf (anyOf (hit 25 74) (splitX (hit 25 77) (anyOf (hit 25 78) (splitX
  (hit 25 79) (splitX (hit 25 80) (splitY (hit 25 81) (hit 25 82))))))) (splitY (hit 25 75)
  (hit 25 76))))) (hit 25 90)) (anyOf (hit 26 4) (splitY (hit 26 5) (hit 26 6)))))))

private def path3_089 : Route :=
  (anyOf (hit 26 7) (splitY (splitY (anyOf (hit 26 8) (splitY (hit 26 9) (anyOf (hit 26 10)
  (splitY (hit 26 11) (anyOf (hit 26 12) (splitY (hit 26 13) (anyOf (hit 26 14) (splitY
  (anyOf (hit 26 15) (splitY (hit 26 16) (hit 26 17))) (anyOf (hit 26 18) (splitY (hit 26 19)
  (hit 26 20))))))))))) (hit 26 21)) (anyOf (anyOf (hit 26 22) (splitX (splitX (hit 26 25)
  (hit 26 26)) (hit 26 27))) (splitY (hit 26 23) (hit 26 24)))))

private def path3_090 : Route :=
  (anyOf (hit 26 28) (splitY (splitY (anyOf (hit 26 29) (splitY (hit 26 30) (anyOf (hit 26
  31) (splitY (hit 26 32) (anyOf (hit 26 33) (splitY (hit 26 34) (splitY (hit 26 35) (anyOf
  (hit 26 36) (splitY (hit 26 37) (hit 26 38)))))))))) (hit 26 39)) (anyOf (hit 26 40)
  (splitY (hit 26 41) (hit 26 42)))))

private def path3_091 : Route :=
  (anyOf (hit 26 43) (splitY (splitY (anyOf (hit 26 44) (splitY (hit 26 45) (anyOf (hit 26
  46) (splitY (hit 26 47) (anyOf (hit 26 48) (splitY (hit 26 49) (anyOf (hit 26 50) (splitY
  (hit 26 51) (hit 26 52))))))))) (hit 26 53)) (hit 26 54)))

private def path3_092 : Route :=
  (anyOf (hit 26 55) (splitY (splitY (anyOf (hit 26 56) (splitY (hit 26 57) (anyOf (hit 26
  58) (splitY (hit 26 59) (anyOf (hit 26 60) (splitY (hit 26 61) (hit 26 62))))))) (hit 26
  63)) (hit 26 64)))

private def path3_093 : Route :=
  (anyOf (hit 26 65) (splitY (splitY (anyOf (hit 26 66) (splitY (hit 26 67) (anyOf (hit 26
  68) (splitY (hit 26 69) (anyOf (hit 26 70) (splitY (hit 26 71) (hit 26 72))))))) (hit 26
  73)) (hit 26 74)))

private def path3_094 : Route :=
  (anyOf (hit 26 75) (splitY (splitY (anyOf (hit 26 76) (splitY (hit 26 77) (anyOf (hit 26
  78) (splitY (hit 26 79) (anyOf (hit 26 80) (splitY (hit 26 81) (hit 26 82))))))) (hit 26
  83)) (hit 26 84)))

private def path3_095 : Route :=
  (anyOf (hit 26 85) (splitY (splitY (anyOf (hit 26 86) (splitY (hit 26 87) (anyOf (hit 26
  88) (splitY (hit 26 89) (anyOf (hit 26 90) (splitY (hit 26 91) (hit 26 92))))))) (hit 26
  93)) (hit 26 94)))

private def path3_096 : Route :=
  (anyOf (hit 26 95) (splitY (splitY (anyOf (hit 27 0) (splitY (hit 27 1) (anyOf (hit 27 2)
  (splitY (hit 27 3) (anyOf (hit 27 4) (splitY (hit 27 5) (hit 27 6))))))) (hit 27 7)) (hit
  27 8)))

private def path3_097 : Route :=
  (anyOf (hit 27 9) (splitY (splitY (anyOf (hit 27 10) (splitY (hit 27 11) (anyOf (hit 27 12)
  (splitY (hit 27 13) (anyOf (hit 27 14) (splitY (hit 27 15) (hit 27 16))))))) (hit 27 17))
  (hit 27 18)))

private def path3_098 : Route :=
  (anyOf (hit 27 19) (splitY (splitY (anyOf (hit 27 20) (splitY (hit 27 21) (anyOf (hit 27
  22) (splitY (hit 27 23) (anyOf (hit 27 24) (splitY (hit 27 25) (hit 27 26))))))) (hit 27
  27)) (hit 27 28)))

private def path3_099 : Route :=
  (anyOf (hit 27 29) (splitY (splitY (anyOf (hit 27 30) (splitY (hit 27 31) (anyOf (hit 27
  32) (splitY (hit 27 33) (hit 27 34))))) (hit 27 35)) (hit 27 36)))

private def path3_100 : Route :=
  (anyOf (hit 27 37) (splitY (splitY (anyOf (hit 27 38) (splitY (hit 27 39) (anyOf (hit 27
  40) (splitY (hit 27 41) (hit 27 42))))) (hit 27 43)) (hit 27 44)))

private def path3_101 : Route :=
  (anyOf (hit 27 45) (splitY (splitY (anyOf (hit 27 46) (splitY (hit 27 47) (anyOf (hit 27
  48) (splitY (hit 27 49) (hit 27 50))))) (hit 27 51)) (hit 27 52)))

private def path3_102 : Route :=
  (anyOf (hit 27 53) (splitY (splitY (anyOf (hit 27 54) (splitY (hit 27 55) (anyOf (hit 27
  56) (splitY (hit 27 57) (hit 27 58))))) (hit 27 59)) (hit 27 60)))

private def path3_103 : Route :=
  (anyOf (hit 27 61) (splitY (splitY (anyOf (hit 27 62) (splitY (hit 27 63) (anyOf (hit 27
  64) (splitY (hit 27 65) (hit 27 66))))) (hit 27 67)) (hit 27 68)))

private def path3_104 : Route :=
  (anyOf (hit 27 69) (splitY (splitY (anyOf (hit 27 70) (splitY (hit 27 71) (anyOf (hit 27
  72) (splitY (hit 27 73) (hit 27 74))))) (hit 27 75)) (hit 27 76)))

private def path3_105 : Route :=
  (anyOf (hit 27 77) (splitY (splitY (anyOf (hit 27 78) (splitY (hit 27 79) (anyOf (hit 27
  80) (splitY (hit 27 81) (hit 27 82))))) (hit 27 83)) (hit 27 84)))

private def path3_106 : Route :=
  (anyOf (hit 27 85) (splitY (splitY (anyOf (hit 27 86) (splitY (hit 27 87) (anyOf (hit 27
  88) (splitY (hit 27 89) (hit 27 90))))) (hit 27 91)) (hit 27 92)))

private def path3_107 : Route :=
  (anyOf (hit 27 93) (splitY (splitY (anyOf (hit 27 94) (splitY (hit 27 95) (hit 28 0))) (hit
  28 1)) (hit 28 2)))

private def path3_108 : Route :=
  (anyOf (hit 28 3) (splitY (splitY (anyOf (hit 28 4) (splitY (hit 28 5) (hit 28 6))) (hit 28
  7)) (hit 28 8)))

private def path3_109 : Route :=
  (anyOf (hit 28 9) (splitY (splitY (anyOf (hit 28 10) (splitY (hit 28 11) (hit 28 12))) (hit
  28 13)) (hit 28 14)))

private def path3_110 : Route :=
  (anyOf (hit 28 15) (splitY (splitY (anyOf (hit 28 16) (splitY (hit 28 17) (hit 28 18)))
  (hit 28 19)) (hit 28 20)))

private def path3_111 : Route :=
  (anyOf (hit 28 21) (splitY (splitY (anyOf (hit 28 22) (splitY (hit 28 23) (hit 28 24)))
  (hit 28 25)) (hit 28 26)))

private def path3_112 : Route :=
  (anyOf (hit 28 27) (splitY (splitY (anyOf (hit 28 28) (splitY (hit 28 29) (hit 28 30)))
  (hit 28 31)) (hit 28 32)))

private def path3_113 : Route :=
  (anyOf (hit 28 33) (splitY (splitY (anyOf (hit 28 34) (splitY (hit 28 35) (hit 28 36)))
  (hit 28 37)) (hit 28 38)))

private def path3_114 : Route :=
  (anyOf (hit 28 39) (splitY (splitY (anyOf (hit 28 40) (splitY (hit 28 41) (hit 28 42)))
  (hit 28 43)) (hit 28 44)))

private def path3_115 : Route :=
  (anyOf (hit 28 45) (splitY (anyOf (hit 28 46) (splitY (anyOf (hit 28 47) (splitY (hit 28
  48) (hit 28 49))) (hit 28 50))) (hit 28 51)))

private def path3_116 : Route :=
  (anyOf (hit 28 52) (splitY (splitY (anyOf (hit 28 53) (splitY (hit 28 54) (hit 28 55)))
  (hit 28 56)) (hit 28 57)))

private def path3_117 : Route :=
  (anyOf (hit 28 58) (splitY (splitY (anyOf (hit 28 59) (splitY (hit 28 60) (hit 28 61)))
  (hit 28 62)) (hit 28 63)))

private def path3_118 : Route :=
  (anyOf (hit 28 64) (splitY (splitY (hit 28 65) (hit 28 66)) (hit 28 67)))

private def path3_119 : Route :=
  (anyOf (hit 28 68) (splitY (anyOf (hit 28 69) (splitY (hit 28 70) (hit 28 71))) (hit 28
  72)))

private def path3_120 : Route :=
  (anyOf (hit 28 73) (splitY (anyOf (hit 28 74) (splitY (hit 28 75) (hit 28 76))) (hit 28
  77)))

private def path3_121 : Route :=
  (anyOf (hit 28 78) (splitY (splitY (hit 28 79) (hit 28 80)) (hit 28 81)))

private def path3_122 : Route :=
  (anyOf (hit 28 82) (splitY (splitY (hit 28 83) (hit 28 84)) (hit 28 85)))

private def path3_123 : Route :=
  (anyOf (hit 28 86) (splitY (anyOf (hit 28 87) (splitY (hit 28 88) (hit 28 89))) (hit 28
  90)))

private def path3_124 : Route :=
  (anyOf (hit 28 91) (splitY (splitY (hit 28 92) (hit 28 93)) (hit 28 94)))

private def path3_125 : Route :=
  (anyOf (anyOf (hit 28 95) (splitX (hit 29 2) (hit 29 4))) (splitY (anyOf (hit 29 0) (splitX
  (hit 29 3) (hit 29 5))) (hit 29 1)))

private def path3_126 : Route :=
  (anyOf (hit 29 6) (splitX (hit 29 7) (hit 29 8)))

private def path3_127 : Route :=
  (hit 29 9)

private def path3_128 : Route :=
  (hit 29 10)

private def path3_129 : Route :=
  (hit 29 11)

private def path3_130 : Route :=
  (hit 29 12)

private def path3_131 : Route :=
  (hit 29 13)

private def path3_132 : Route :=
  (hit 29 14)

private def path3_133 : Route :=
  (hit 29 15)

private def path3_134 : Route :=
  (hit 29 16)

private def path3_135 : Route :=
  (hit 29 17)

private def path3_136 : Route :=
  (hit 29 18)

private def path3_137 : Route :=
  (hit 29 19)

private def path3_138 : Route :=
  (hit 29 20)

private def path3_139 : Route :=
  (hit 29 21)

private def path3_140 : Route :=
  (hit 29 22)

private def path3_141 : Route :=
  (hit 29 23)

private def path3_142 : Route :=
  (hit 29 24)

private def path3_143 : Route :=
  (hit 29 25)

private def path3_144 : Route :=
  (hit 29 26)

private def path3_145 : Route :=
  (hit 29 27)

private def path3_146 : Route :=
  (hit 29 28)

private def path3_147 : Route :=
  (hit 29 29)

private def path3_148 : Route :=
  (hit 29 30)

private def path3_149 : Route :=
  (hit 29 31)

private def path3_150 : Route :=
  (hit 29 32)

private def path3_151 : Route :=
  (hit 29 33)

private def path3_152 : Route :=
  (hit 29 34)

private def path3_153 : Route :=
  (hit 29 35)

private def path3_154 : Route :=
  (hit 29 36)

private def path3_155 : Route :=
  (hit 29 37)

private def path3_156 : Route :=
  (hit 29 38)

private def path3_157 : Route :=
  (hit 29 39)

private def path3_158 : Route :=
  (hit 29 40)

def paths3 (h : ℕ) : Route :=
  [path3_000, path3_001, path3_002, path3_003, path3_004, path3_005,
   path3_006, path3_007, path3_008, path3_009, path3_010, path3_011,
   path3_012, path3_013, path3_014, path3_015, path3_016, path3_017,
   path3_018, path3_019, path3_020, path3_021, path3_022, path3_023,
   path3_024, path3_025, path3_026, path3_027, path3_028, path3_029,
   path3_030, path3_031, path3_032, path3_033, path3_034, path3_035,
   path3_036, path3_037, path3_038, path3_039, path3_040, path3_041,
   path3_042, path3_043, path3_044, path3_045, path3_046, path3_047,
   path3_048, path3_049, path3_050, path3_051, path3_052, path3_053,
   path3_054, path3_055, path3_056, path3_057, path3_058, path3_059,
   path3_060, path3_061, path3_062, path3_063, path3_064, path3_065,
   path3_066, path3_067, path3_068, path3_069, path3_070, path3_071,
   path3_072, path3_073, path3_074, path3_075, path3_076, path3_077,
   path3_078, path3_079, path3_080, path3_081, path3_082, path3_083,
   path3_084, path3_085, path3_086, path3_087, path3_088, path3_089,
   path3_090, path3_091, path3_092, path3_093, path3_094, path3_095,
   path3_096, path3_097, path3_098, path3_099, path3_100, path3_101,
   path3_102, path3_103, path3_104, path3_105, path3_106, path3_107,
   path3_108, path3_109, path3_110, path3_111, path3_112, path3_113,
   path3_114, path3_115, path3_116, path3_117, path3_118, path3_119,
   path3_120, path3_121, path3_122, path3_123, path3_124, path3_125,
   path3_126, path3_127, path3_128, path3_129, path3_130, path3_131,
   path3_132, path3_133, path3_134, path3_135, path3_136, path3_137,
   path3_138, path3_139, path3_140, path3_141, path3_142, path3_143,
   path3_144, path3_145, path3_146, path3_147, path3_148, path3_149,
   path3_150, path3_151, path3_152, path3_153, path3_154, path3_155,
   path3_156, path3_157, path3_158].getD h (hit 0 0)

theorem covered3 : Covered 3 groups3 paths3 := by
  unfold Covered
  decide +kernel

end EdenPrice.Cover01

#print axioms EdenPrice.Cover01.groups3_eq
#print axioms EdenPrice.Cover01.covered3
