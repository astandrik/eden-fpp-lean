import PricePlan0
import PriceCoverage01

namespace EdenPrice.Cover01
open Route
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 180000000

def groups0 : Groups := [group0_00, group0_01, group0_02, group0_03, group0_04, group0_05, group0_06, group0_07]

private theorem flatten0 (w0 w1 w2 w3 w4 w5 w6 w7 : List Row) :
    ([w0, w1, w2, w3, w4, w5, w6, w7] : Groups).flatten =
      w0 ++ w1 ++ w2 ++ w3 ++ w4 ++ w5 ++ w6 ++ w7 := by simp

theorem groups0_eq : groups0.flatten = plan0 :=
  flatten0 group0_00 group0_01 group0_02 group0_03 group0_04 group0_05 group0_06 group0_07

private def path0_000 : Route :=
  (hit 0 0)

private def path0_001 : Route :=
  (hit 0 1)

private def path0_002 : Route :=
  (hit 0 2)

private def path0_003 : Route :=
  (hit 0 3)

private def path0_004 : Route :=
  (hit 0 4)

private def path0_005 : Route :=
  (hit 0 5)

private def path0_006 : Route :=
  (hit 0 6)

private def path0_007 : Route :=
  (hit 0 7)

private def path0_008 : Route :=
  (hit 0 8)

private def path0_009 : Route :=
  (hit 0 9)

private def path0_010 : Route :=
  (hit 0 10)

private def path0_011 : Route :=
  (hit 0 11)

private def path0_012 : Route :=
  (hit 0 12)

private def path0_013 : Route :=
  (hit 0 13)

private def path0_014 : Route :=
  (hit 0 14)

private def path0_015 : Route :=
  (hit 0 15)

private def path0_016 : Route :=
  (hit 0 16)

private def path0_017 : Route :=
  (hit 0 17)

private def path0_018 : Route :=
  (hit 0 18)

private def path0_019 : Route :=
  (hit 0 19)

private def path0_020 : Route :=
  (hit 0 20)

private def path0_021 : Route :=
  (hit 0 21)

private def path0_022 : Route :=
  (hit 0 22)

private def path0_023 : Route :=
  (hit 0 23)

private def path0_024 : Route :=
  (hit 0 24)

private def path0_025 : Route :=
  (hit 0 25)

private def path0_026 : Route :=
  (hit 0 26)

private def path0_027 : Route :=
  (hit 0 27)

private def path0_028 : Route :=
  (hit 0 28)

private def path0_029 : Route :=
  (hit 0 29)

private def path0_030 : Route :=
  (hit 0 30)

private def path0_031 : Route :=
  (hit 0 31)

private def path0_032 : Route :=
  (hit 0 32)

private def path0_033 : Route :=
  (hit 0 33)

private def path0_034 : Route :=
  (hit 0 34)

private def path0_035 : Route :=
  (hit 0 35)

private def path0_036 : Route :=
  (hit 0 36)

private def path0_037 : Route :=
  (hit 0 37)

private def path0_038 : Route :=
  (hit 0 38)

private def path0_039 : Route :=
  (hit 0 39)

private def path0_040 : Route :=
  (hit 0 40)

private def path0_041 : Route :=
  (hit 0 41)

private def path0_042 : Route :=
  (hit 0 42)

private def path0_043 : Route :=
  (hit 0 43)

private def path0_044 : Route :=
  (hit 0 44)

private def path0_045 : Route :=
  (hit 0 45)

private def path0_046 : Route :=
  (hit 0 46)

private def path0_047 : Route :=
  (hit 0 47)

private def path0_048 : Route :=
  (hit 0 48)

private def path0_049 : Route :=
  (hit 0 49)

private def path0_050 : Route :=
  (hit 0 50)

private def path0_051 : Route :=
  (hit 0 51)

private def path0_052 : Route :=
  (hit 0 52)

private def path0_053 : Route :=
  (hit 0 53)

private def path0_054 : Route :=
  (hit 0 54)

private def path0_055 : Route :=
  (hit 0 55)

private def path0_056 : Route :=
  (hit 0 56)

private def path0_057 : Route :=
  (hit 0 57)

private def path0_058 : Route :=
  (hit 0 58)

private def path0_059 : Route :=
  (hit 0 59)

private def path0_060 : Route :=
  (hit 0 60)

private def path0_061 : Route :=
  (hit 0 61)

private def path0_062 : Route :=
  (hit 0 62)

private def path0_063 : Route :=
  (hit 0 63)

private def path0_064 : Route :=
  (hit 0 64)

private def path0_065 : Route :=
  (splitY (hit 6 48) (hit 6 49))

private def path0_066 : Route :=
  (splitY (splitY (hit 2 8) (hit 2 10)) (hit 6 50))

private def path0_067 : Route :=
  (splitY (splitY (splitX (splitX (splitX (hit 2 12) (hit 2 9)) (hit 4 26)) (hit 2 15)) (hit 5 52)) (splitX (hit 6 51) (hit 2 14)))

private def path0_068 : Route :=
  (splitX (splitY (splitY (splitX (splitY (hit 2 49) (splitX (hit 3 40) (hit 3 41))) (splitY (hit 2 52) (hit 2 54))) (hit 6 52)) (hit 6 54)) (splitY (splitY (splitY (hit 3 47) (splitY (hit 4 0) (hit 4 1))) (hit 6 57)) (hit 6 56)))

private def path0_069 : Route :=
  (splitX (splitX (splitY (splitY (splitX (splitY (hit 2 53) (hit 2 55)) (splitY (hit 2 50) (splitX (hit 3 44) (hit 3 42)))) (hit 6 53)) (hit 6 55)) (splitY (splitY (splitY (hit 2 57) (hit 2 58)) (hit 5 57)) (hit 5 56))) (splitY (splitY (splitX (splitY (hit 2 56) (hit 2 59)) (splitX (hit 2 6) (hit 2 7))) (hit 5 58)) (hit 5 59)))

private def path0_070 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 3 45) (hit 3 46)) (hit 6 58)) (hit 6 59)) (splitY (splitY (splitY (hit 2 51) (hit 3 43)) (hit 5 53)) (hit 5 54))) (splitY (splitY (splitY (hit 3 48) (hit 3 50)) (hit 5 64)) (hit 5 66))) (splitY (splitY (splitX (splitY (hit 2 60) (hit 2 62)) (splitX (hit 2 16) (hit 2 17))) (hit 5 68)) (splitX (hit 5 67) (splitX (hit 2 18) (hit 2 19)))))

private def path0_071 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 2 61) (hit 2 63)) (hit 3 53)) (splitY (hit 3 55) (hit 7 57))) (splitY (splitY (splitX (splitY (hit 3 49) (hit 3 51)) (hit 2 11)) (hit 6 60)) (splitX (hit 5 55) (hit 6 62)))) (splitY (splitY (splitY (hit 3 52) (hit 3 56)) (hit 3 54)) (hit 3 58))) (splitY (splitY (splitY (hit 7 68) (splitX (hit 6 64) (hit 7 56))) (hit 7 44)) (splitY (hit 7 46) (splitX (hit 6 65) (hit 7 58)))))

private def path0_072 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 2 66) (splitY (hit 7 12) (hit 7 15))) (hit 7 45)) (splitY (hit 7 47) (hit 7 59))) (splitY (splitY (splitX (splitY (hit 2 64) (splitY (hit 4 85) (hit 4 86))) (splitY (hit 2 65) (splitY (hit 4 4) (hit 4 6)))) (hit 6 61)) (hit 6 63))) (splitY (splitY (splitY (hit 2 68) (hit 2 70)) (hit 5 69)) (hit 6 68))) (splitY (splitY (splitY (splitX (hit 5 60) (hit 5 61)) (hit 3 57)) (hit 5 70)) (splitX (hit 3 59) (splitY (hit 5 62) (hit 5 63)))))

private def path0_073 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 2 69) (hit 2 71)) (hit 5 71)) (splitY (hit 7 48) (hit 7 50))) (splitY (splitY (splitY (hit 2 67) (splitX (splitY (hit 7 13) (hit 7 14)) (splitY (hit 4 5) (hit 4 7)))) (hit 5 65)) (splitY (hit 7 60) (hit 7 62)))) (splitY (splitY (splitY (hit 2 72) (hit 2 73)) (hit 5 74)) (hit 6 69))) (splitY (splitY (splitY (hit 3 60) (hit 3 61)) (hit 5 75)) (hit 6 70)))

private def path0_074 : Route :=
  (splitX (splitX (splitY (splitY (splitY (hit 3 64) (splitX (hit 2 76) (splitX (hit 2 77) (splitY (hit 4 48) (splitX (hit 4 52) (splitY (hit 4 50) (hit 3 83))))))) (hit 3 66)) (splitX (hit 6 71) (splitY (hit 7 61) (hit 7 63)))) (splitY (splitY (splitY (hit 2 74) (hit 2 75)) (hit 5 80)) (hit 5 81))) (splitY (splitY (splitY (hit 3 62) (hit 3 63)) (hit 6 72)) (hit 6 75)))

private def path0_075 : Route :=
  (splitX (splitY (splitX (splitY (splitY (hit 3 65) (splitX (hit 2 78) (splitX (hit 2 79) (splitY (hit 4 49) (splitY (hit 4 51) (hit 5 29)))))) (hit 3 67)) (splitY (splitY (hit 5 76) (hit 3 68)) (hit 2 82))) (splitY (hit 7 49) (hit 7 51))) (splitY (splitY (splitY (hit 2 80) (splitX (hit 3 69) (hit 3 70))) (hit 2 83)) (hit 5 82)))

private def path0_076 : Route :=
  (splitX (splitX (splitY (splitY (splitY (hit 5 77) (splitY (hit 2 84) (splitX (hit 4 53) (splitX (hit 4 54) (hit 4 55))))) (hit 5 78)) (splitX (hit 6 76) (hit 6 84))) (splitY (splitY (splitY (hit 4 8) (splitY (hit 4 10) (hit 4 56))) (hit 4 58)) (hit 6 77))) (splitY (splitY (splitY (hit 4 9) (splitY (hit 4 11) (hit 4 57))) (hit 4 59)) (hit 6 78)))

private def path0_077 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 2 86) (splitY (hit 2 85) (hit 4 60))) (hit 5 79)) (hit 6 79)) (splitY (splitY (splitY (hit 4 12) (splitY (hit 4 14) (splitX (hit 5 88) (splitX (hit 5 89) (splitY (hit 4 92) (hit 4 94)))))) (hit 2 81)) (splitX (hit 5 83) (hit 6 85)))) (splitY (splitY (splitY (hit 2 88) (splitY (hit 5 85) (hit 5 84))) (hit 5 87)) (hit 5 86))) (splitY (splitY (splitY (hit 2 89) (splitY (hit 2 90) (splitX (hit 4 64) (hit 4 65)))) (hit 6 81)) (hit 6 83)))

private def path0_078 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 4 16) (splitY (hit 4 18) (splitY (hit 5 17) (hit 5 19)))) (hit 6 82)) (hit 6 80)) (splitX (splitY (splitY (splitY (hit 5 72) (splitY (hit 5 73) (hit 4 61))) (hit 6 73)) (hit 4 63)) (splitY (splitY (splitY (hit 4 13) (splitY (hit 4 15) (splitX (hit 4 62) (splitY (hit 4 93) (hit 4 95))))) (hit 6 74)) (splitX (hit 6 86) (hit 6 87))))) (splitY (splitY (splitY (hit 2 92) (splitY (hit 2 95) (splitY (hit 5 0) (hit 5 1)))) (hit 5 90)) (hit 5 91))) (splitY (splitY (splitY (hit 4 20) (splitY (hit 4 21) (splitY (hit 4 23) (splitX (hit 5 2) (hit 5 3))))) (hit 6 88)) (hit 6 91)))

private def path0_079 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 2 93) (splitY (hit 5 20) (splitY (hit 5 21) (hit 5 22)))) (hit 5 23)) (hit 5 10)) (splitX (splitY (splitY (splitY (hit 4 17) (splitY (hit 4 19) (splitY (hit 4 30) (hit 5 92)))) (hit 5 93)) (hit 5 94)) (splitY (splitY (splitY (hit 2 87) (splitY (hit 2 91) (splitY (splitX (hit 5 18) (hit 7 52)) (splitY (splitY (hit 5 36) (hit 5 38)) (splitY (hit 5 34) (hit 6 4)))))) (hit 6 6)) (splitX (hit 5 95) (splitY (hit 7 54) (hit 7 65)))))) (splitY (splitY (splitY (hit 3 0) (splitY (hit 4 22) (hit 4 66))) (hit 6 92)) (hit 6 94))) (splitY (splitY (splitY (hit 3 4) (splitY (hit 3 5) (splitX (hit 4 67) (splitY (hit 5 24) (hit 5 26))))) (hit 3 1)) (hit 3 2)))

private def path0_080 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 3 7) (splitY (hit 3 6) (hit 4 70))) (hit 6 93)) (hit 6 95)) (splitX (splitY (splitY (splitY (hit 2 94) (splitY (hit 5 9) (splitY (hit 5 8) (hit 6 0)))) (hit 6 89)) (hit 5 11)) (splitX (splitY (splitY (splitY (hit 4 24) (splitY (hit 4 25) (splitX (hit 4 68) (hit 4 69)))) (hit 6 90)) (hit 4 27)) (splitY (splitY (splitY (hit 4 28) (splitY (hit 4 29) (splitY (hit 7 53) (splitY (splitY (hit 5 37) (hit 5 39)) (splitY (hit 3 21) (hit 6 5)))))) (hit 6 7)) (splitY (hit 7 55) (hit 7 66)))))) (splitY (splitY (splitY (hit 3 8) (splitY (hit 3 10) (hit 4 71))) (hit 6 20)) (hit 6 22))) (splitY (splitY (splitY (hit 3 9) (splitY (hit 3 11) (splitX (hit 4 76) (splitY (hit 5 25) (hit 5 27))))) (hit 6 21)) (hit 3 3)))

private def path0_081 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 3 13) (splitY (hit 3 14) (hit 4 77))) (hit 4 79)) (hit 6 23)) (splitX (splitY (splitY (splitY (hit 7 1) (splitY (hit 6 3) (splitY (hit 5 16) (hit 6 1)))) (hit 6 8)) (hit 6 10)) (splitX (splitY (splitY (splitY (hit 5 6) (splitY (hit 5 4) (splitY (hit 5 32) (splitY (hit 5 35) (hit 5 33))))) (hit 6 9)) (hit 6 11)) (splitY (splitY (splitY (hit 5 7) (splitY (hit 5 5) (splitX (splitY (hit 4 31) (splitX (hit 5 30) (splitY (hit 5 41) (hit 5 43)))) (splitX (splitX (hit 4 72) (hit 4 73)) (splitX (hit 4 74) (hit 4 75)))))) (hit 7 2)) (splitY (hit 7 0) (hit 7 3)))))) (splitY (splitY (splitY (hit 3 12) (splitY (hit 3 15) (hit 4 80))) (hit 7 6)) (hit 7 7))) (splitY (splitY (splitY (hit 4 32) (splitX (hit 3 72) (splitX (hit 3 73) (hit 3 71)))) (hit 4 33)) (hit 7 8)))

private def path0_082 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 4 34) (splitY (hit 6 12) (hit 4 81))) (hit 6 14)) (hit 7 10)) (splitX (splitY (splitY (splitY (hit 4 35) (splitY (hit 6 13) (hit 4 84))) (hit 6 15)) (hit 7 9)) (splitY (splitX (splitY (splitY (hit 3 18) (splitY (hit 3 19) (hit 4 87))) (hit 3 16)) (splitY (splitY (hit 4 41) (splitY (hit 6 16) (splitY (hit 6 17) (splitY (splitY (hit 5 44) (hit 5 45)) (splitY (hit 5 46) (hit 5 47)))))) (hit 4 42))) (splitY (hit 7 64) (hit 7 67))))) (splitY (splitY (splitY (hit 3 17) (hit 5 48)) (hit 3 22)) (hit 7 11))) (splitY (splitY (splitY (hit 3 20) (splitX (hit 3 74) (splitX (hit 3 75) (hit 3 80)))) (hit 3 23)) (hit 4 2)))

private def path0_083 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 5 49) (hit 5 50)) (hit 5 51)) (hit 4 3)) (splitX (splitY (splitY (splitY (hit 4 36) (splitY (hit 4 37) (hit 4 38))) (hit 7 4)) (hit 7 5)) (splitY (splitY (splitY (hit 4 40) (splitX (splitY (hit 6 18) (hit 4 78)) (splitY (hit 5 13) (splitY (hit 5 14) (splitX (splitX (hit 6 2) (hit 5 31)) (splitY (hit 5 42) (hit 5 40))))))) (hit 4 43)) (splitX (hit 6 19) (hit 7 21))))) (splitY (splitY (hit 2 20) (hit 6 24)) (hit 6 26))) (splitY (splitY (splitX (hit 2 21) (splitY (hit 3 76) (hit 3 78))) (hit 6 25)) (hit 6 27)))

private def path0_084 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 3 77) (hit 3 79)) (hit 7 16)) (hit 7 18)) (splitY (splitY (splitY (hit 3 24) (splitX (hit 3 81) (splitY (hit 7 20) (splitX (hit 4 82) (splitX (splitX (hit 4 83) (hit 4 88)) (splitX (hit 4 89) (hit 4 90))))))) (hit 3 26)) (splitX (hit 4 39) (hit 7 22)))) (splitX (hit 0 65) (hit 0 66))) (splitY (splitY (splitX (hit 6 66) (hit 6 67)) (hit 7 17)) (hit 7 19)))

private def path0_085 : Route :=
  (splitX (splitX (splitY (splitY (splitX (hit 2 22) (splitX (hit 2 23) (splitY (hit 3 25) (splitX (hit 3 82) (splitY (hit 5 12) (splitY (hit 5 15) (hit 5 28))))))) (hit 3 27)) (hit 7 23)) (hit 0 68)) (splitX (hit 0 69) (splitX (hit 0 70) (hit 0 71))))

private def path0_086 : Route :=
  (splitY (splitY (splitX (splitX (splitX (hit 2 24) (splitY (hit 4 45) (splitY (hit 4 47) (hit 4 91)))) (hit 2 28)) (hit 2 29)) (hit 6 28)) (hit 6 30))

private def path0_087 : Route :=
  (splitY (splitY (splitX (splitX (splitY (hit 4 46) (hit 4 44)) (hit 2 31)) (hit 2 30)) (hit 6 29)) (hit 6 31))

private def path0_088 : Route :=
  (splitY (splitY (splitX (splitY (hit 3 28) (hit 3 30)) (hit 2 25)) (hit 7 24)) (hit 7 26))

private def path0_089 : Route :=
  (splitY (splitY (splitX (splitY (hit 3 29) (hit 3 31)) (hit 2 32)) (hit 7 25)) (hit 7 27))

private def path0_090 : Route :=
  (splitY (splitY (splitX (splitY (hit 3 84) (hit 3 86)) (hit 2 33)) (hit 6 32)) (hit 6 34))

private def path0_091 : Route :=
  (splitY (splitY (splitX (splitX (hit 2 26) (hit 2 36)) (hit 2 37)) (hit 6 33)) (hit 6 35))

private def path0_092 : Route :=
  (splitY (splitY (splitX (splitX (hit 2 27) (hit 2 38)) (hit 2 39)) (hit 7 28)) (hit 7 30))

private def path0_093 : Route :=
  (splitY (splitY (splitY (hit 3 85) (hit 3 87)) (hit 7 29)) (hit 7 31))

private def path0_094 : Route :=
  (splitY (splitY (splitY (hit 3 32) (hit 3 34)) (hit 6 36)) (hit 6 38))

private def path0_095 : Route :=
  (splitY (splitY (splitY (hit 3 33) (hit 3 35)) (hit 6 37)) (hit 6 39))

private def path0_096 : Route :=
  (splitY (splitY (splitY (hit 3 88) (hit 3 90)) (hit 7 32)) (hit 7 34))

private def path0_097 : Route :=
  (splitY (splitY (splitY (hit 3 89) (hit 3 91)) (hit 7 33)) (hit 7 35))

private def path0_098 : Route :=
  (splitY (splitY (splitY (hit 3 36) (hit 3 38)) (hit 7 36)) (hit 7 38))

private def path0_099 : Route :=
  (splitY (splitY (splitY (hit 3 37) (hit 3 39)) (hit 7 37)) (hit 7 39))

private def path0_100 : Route :=
  (splitY (splitY (splitY (hit 3 92) (hit 3 93)) (hit 3 94)) (hit 3 95))

private def path0_101 : Route :=
  (splitX (splitX (splitX (hit 0 67) (hit 0 72)) (hit 0 73)) (hit 0 76))

private def path0_102 : Route :=
  (splitX (splitX (splitX (hit 0 77) (hit 0 74)) (hit 0 78)) (hit 0 80))

private def path0_103 : Route :=
  (splitX (splitX (splitX (hit 0 81) (hit 0 75)) (hit 0 82)) (hit 0 84))

private def path0_104 : Route :=
  (splitX (splitX (splitX (hit 0 85) (hit 0 79)) (hit 0 86)) (hit 0 88))

private def path0_105 : Route :=
  (splitX (splitX (splitX (hit 0 89) (hit 0 83)) (hit 0 90)) (hit 0 92))

private def path0_106 : Route :=
  (splitX (splitX (splitX (hit 0 93) (hit 0 87)) (hit 0 94)) (hit 1 0))

private def path0_107 : Route :=
  (splitX (splitX (splitX (hit 1 1) (hit 0 91)) (hit 1 2)) (hit 1 4))

private def path0_108 : Route :=
  (splitX (splitX (splitX (hit 1 5) (hit 0 95)) (hit 1 6)) (hit 1 8))

private def path0_109 : Route :=
  (splitX (splitX (splitX (hit 1 9) (hit 1 3)) (hit 1 10)) (hit 1 12))

private def path0_110 : Route :=
  (splitX (splitX (splitX (hit 1 13) (hit 1 7)) (hit 1 14)) (hit 1 16))

private def path0_111 : Route :=
  (splitX (splitX (splitX (hit 1 17) (hit 1 11)) (hit 1 18)) (hit 1 20))

private def path0_112 : Route :=
  (splitX (splitX (splitX (hit 1 21) (hit 1 15)) (hit 1 22)) (hit 1 24))

private def path0_113 : Route :=
  (splitX (splitX (splitX (hit 1 25) (hit 1 19)) (hit 1 26)) (hit 1 28))

private def path0_114 : Route :=
  (splitX (splitX (splitX (hit 1 29) (hit 1 23)) (hit 1 30)) (hit 1 32))

private def path0_115 : Route :=
  (splitX (splitX (splitX (hit 1 33) (hit 1 27)) (hit 1 34)) (hit 1 36))

private def path0_116 : Route :=
  (splitX (splitX (splitX (hit 1 37) (hit 1 31)) (hit 1 38)) (hit 1 40))

private def path0_117 : Route :=
  (splitX (splitX (splitX (hit 1 41) (hit 1 35)) (hit 1 44)) (hit 1 45))

private def path0_118 : Route :=
  (splitX (splitX (splitX (hit 1 46) (hit 1 39)) (hit 1 47)) (hit 1 48))

private def path0_119 : Route :=
  (splitX (splitX (splitX (hit 1 49) (splitX (hit 1 42) (hit 1 43))) (hit 1 50)) (hit 1 51))

private def path0_120 : Route :=
  (splitY (splitY (splitX (splitX (hit 2 34) (hit 2 35)) (hit 2 40)) (hit 6 40)) (hit 6 43))

private def path0_121 : Route :=
  (splitY (splitY (splitX (splitX (splitX (hit 2 41) (hit 2 44)) (hit 2 42)) (hit 2 43)) (hit 6 44)) (hit 6 46))

private def path0_122 : Route :=
  (splitY (splitY (splitX (splitX (splitY (hit 6 41) (hit 6 42)) (hit 2 46)) (hit 2 48)) (hit 6 45)) (hit 6 47))

private def path0_123 : Route :=
  (splitX (splitX (splitX (hit 1 52) (splitY (splitX (hit 2 13) (splitY (hit 2 45) (hit 2 47))) (hit 7 42))) (hit 1 56)) (splitX (hit 1 57) (hit 1 58)))

private def path0_124 : Route :=
  (splitX (splitX (splitX (hit 1 59) (splitX (hit 1 53) (splitX (hit 1 54) (splitX (hit 1 55) (hit 1 60))))) (hit 1 64)) (hit 1 65))

private def path0_125 : Route :=
  (splitX (splitX (splitX (hit 1 66) (splitX (hit 1 61) (splitX (hit 1 62) (hit 1 63)))) (hit 1 68)) (hit 1 69))

private def path0_126 : Route :=
  (splitX (splitX (splitX (hit 1 70) (splitX (hit 1 67) (hit 1 72))) (hit 1 71)) (hit 1 73))

private def path0_127 : Route :=
  (splitY (splitY (hit 7 40) (hit 7 41)) (hit 7 43))

private def path0_128 : Route :=
  (hit 1 74)

private def path0_129 : Route :=
  (hit 1 75)

private def path0_130 : Route :=
  (hit 1 76)

private def path0_131 : Route :=
  (hit 1 77)

private def path0_132 : Route :=
  (hit 1 78)

private def path0_133 : Route :=
  (hit 1 79)

private def path0_134 : Route :=
  (hit 1 80)

private def path0_135 : Route :=
  (hit 1 81)

private def path0_136 : Route :=
  (hit 1 82)

private def path0_137 : Route :=
  (hit 1 83)

private def path0_138 : Route :=
  (hit 1 84)

private def path0_139 : Route :=
  (hit 1 85)

private def path0_140 : Route :=
  (hit 1 86)

private def path0_141 : Route :=
  (hit 1 87)

private def path0_142 : Route :=
  (hit 1 88)

private def path0_143 : Route :=
  (hit 1 89)

private def path0_144 : Route :=
  (hit 1 90)

private def path0_145 : Route :=
  (hit 1 91)

private def path0_146 : Route :=
  (hit 1 92)

private def path0_147 : Route :=
  (hit 1 93)

private def path0_148 : Route :=
  (hit 1 94)

private def path0_149 : Route :=
  (hit 1 95)

private def path0_150 : Route :=
  (hit 2 0)

private def path0_151 : Route :=
  (hit 2 1)

private def path0_152 : Route :=
  (hit 2 2)

private def path0_153 : Route :=
  (hit 2 3)

private def path0_154 : Route :=
  (hit 2 4)

private def path0_155 : Route :=
  (hit 2 5)

def paths0 (h : ℕ) : Route :=
  [path0_000, path0_001, path0_002, path0_003, path0_004, path0_005, path0_006, path0_007, path0_008, path0_009, path0_010, path0_011, path0_012, path0_013, path0_014, path0_015, path0_016, path0_017, path0_018, path0_019, path0_020, path0_021, path0_022, path0_023, path0_024, path0_025, path0_026, path0_027, path0_028, path0_029, path0_030, path0_031, path0_032, path0_033, path0_034, path0_035, path0_036, path0_037, path0_038, path0_039, path0_040, path0_041, path0_042, path0_043, path0_044, path0_045, path0_046, path0_047, path0_048, path0_049, path0_050, path0_051, path0_052, path0_053, path0_054, path0_055, path0_056, path0_057, path0_058, path0_059, path0_060, path0_061, path0_062, path0_063, path0_064, path0_065, path0_066, path0_067, path0_068, path0_069, path0_070, path0_071, path0_072, path0_073, path0_074, path0_075, path0_076, path0_077, path0_078, path0_079, path0_080, path0_081, path0_082, path0_083, path0_084, path0_085, path0_086, path0_087, path0_088, path0_089, path0_090, path0_091, path0_092, path0_093, path0_094, path0_095, path0_096, path0_097, path0_098, path0_099, path0_100, path0_101, path0_102, path0_103, path0_104, path0_105, path0_106, path0_107, path0_108, path0_109, path0_110, path0_111, path0_112, path0_113, path0_114, path0_115, path0_116, path0_117, path0_118, path0_119, path0_120, path0_121, path0_122, path0_123, path0_124, path0_125, path0_126, path0_127, path0_128, path0_129, path0_130, path0_131, path0_132, path0_133, path0_134, path0_135, path0_136, path0_137, path0_138, path0_139, path0_140, path0_141, path0_142, path0_143, path0_144, path0_145, path0_146, path0_147, path0_148, path0_149, path0_150, path0_151, path0_152, path0_153, path0_154, path0_155].getD h (hit 0 0)

theorem covered0 : Covered 0 groups0 paths0 := by
  unfold Covered
  decide +kernel

end EdenPrice.Cover01
#print axioms EdenPrice.Cover01.groups0_eq
#print axioms EdenPrice.Cover01.covered0

namespace EdenPrice
open Cover01
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 3000000

theorem certified_of_plan0 (A : ℕ → ℕ → ℤ)
    (tests : ∀ row ∈ plan0, ∀ k < 156, row.2.2.2.testBit k = true →
      BlockBound 0 A row.1 row.2.1 k row.2.2.1) : Certified g01 0 A := by
  apply certified_of_coverage 0 A groups0 paths0 covered0
  rw [groups0_eq]
  exact tests

end EdenPrice
#print axioms EdenPrice.certified_of_plan0
