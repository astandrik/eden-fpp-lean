import PricePlan1
import PriceCoverage01

namespace EdenPrice.Cover01
open Route
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 180000000

def groups1 : Groups := [group1_00, group1_01, group1_02, group1_03, group1_04, group1_05, group1_06, group1_07, group1_08, group1_09, group1_10, group1_11]

private theorem flatten1 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 w11 : List Row) :
    ([w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11] : Groups).flatten =
      w0 ++ w1 ++ w2 ++ w3 ++ w4 ++ w5 ++ w6 ++ w7 ++ w8 ++ w9 ++ w10 ++ w11 := by simp

theorem groups1_eq : groups1.flatten = plan1 :=
  flatten1 group1_00 group1_01 group1_02 group1_03 group1_04 group1_05 group1_06 group1_07 group1_08 group1_09 group1_10 group1_11

private def path1_000 : Route :=
  (hit 0 0)

private def path1_001 : Route :=
  (hit 0 1)

private def path1_002 : Route :=
  (hit 0 2)

private def path1_003 : Route :=
  (hit 0 3)

private def path1_004 : Route :=
  (hit 0 4)

private def path1_005 : Route :=
  (hit 0 5)

private def path1_006 : Route :=
  (hit 0 6)

private def path1_007 : Route :=
  (hit 0 7)

private def path1_008 : Route :=
  (hit 0 8)

private def path1_009 : Route :=
  (hit 0 9)

private def path1_010 : Route :=
  (hit 0 10)

private def path1_011 : Route :=
  (hit 0 11)

private def path1_012 : Route :=
  (hit 0 12)

private def path1_013 : Route :=
  (hit 0 13)

private def path1_014 : Route :=
  (hit 0 14)

private def path1_015 : Route :=
  (hit 0 15)

private def path1_016 : Route :=
  (hit 0 16)

private def path1_017 : Route :=
  (hit 0 17)

private def path1_018 : Route :=
  (hit 0 18)

private def path1_019 : Route :=
  (hit 0 19)

private def path1_020 : Route :=
  (hit 0 20)

private def path1_021 : Route :=
  (hit 0 21)

private def path1_022 : Route :=
  (hit 0 22)

private def path1_023 : Route :=
  (hit 0 23)

private def path1_024 : Route :=
  (hit 0 24)

private def path1_025 : Route :=
  (hit 0 25)

private def path1_026 : Route :=
  (hit 0 26)

private def path1_027 : Route :=
  (hit 0 27)

private def path1_028 : Route :=
  (hit 0 28)

private def path1_029 : Route :=
  (hit 0 29)

private def path1_030 : Route :=
  (hit 0 30)

private def path1_031 : Route :=
  (hit 0 31)

private def path1_032 : Route :=
  (hit 0 32)

private def path1_033 : Route :=
  (hit 0 33)

private def path1_034 : Route :=
  (hit 0 34)

private def path1_035 : Route :=
  (hit 0 35)

private def path1_036 : Route :=
  (hit 0 36)

private def path1_037 : Route :=
  (hit 0 37)

private def path1_038 : Route :=
  (hit 0 38)

private def path1_039 : Route :=
  (hit 0 39)

private def path1_040 : Route :=
  (hit 0 40)

private def path1_041 : Route :=
  (hit 0 41)

private def path1_042 : Route :=
  (hit 0 42)

private def path1_043 : Route :=
  (hit 0 43)

private def path1_044 : Route :=
  (hit 0 44)

private def path1_045 : Route :=
  (hit 0 45)

private def path1_046 : Route :=
  (hit 0 46)

private def path1_047 : Route :=
  (hit 0 47)

private def path1_048 : Route :=
  (hit 0 48)

private def path1_049 : Route :=
  (hit 0 49)

private def path1_050 : Route :=
  (hit 0 50)

private def path1_051 : Route :=
  (hit 0 51)

private def path1_052 : Route :=
  (hit 0 52)

private def path1_053 : Route :=
  (hit 0 53)

private def path1_054 : Route :=
  (hit 0 54)

private def path1_055 : Route :=
  (hit 0 55)

private def path1_056 : Route :=
  (hit 0 56)

private def path1_057 : Route :=
  (hit 0 57)

private def path1_058 : Route :=
  (hit 0 58)

private def path1_059 : Route :=
  (hit 0 59)

private def path1_060 : Route :=
  (hit 0 60)

private def path1_061 : Route :=
  (hit 0 61)

private def path1_062 : Route :=
  (hit 0 62)

private def path1_063 : Route :=
  (hit 0 63)

private def path1_064 : Route :=
  (splitY (splitY (hit 0 64) (hit 0 68)) (hit 0 69))

private def path1_065 : Route :=
  (splitY (splitY (splitX (hit 0 65) (hit 0 66)) (hit 0 70)) (hit 0 71))

private def path1_066 : Route :=
  (splitY (splitY (splitY (hit 0 72) (hit 0 76)) (hit 0 77)) (hit 0 73))

private def path1_067 : Route :=
  (splitY (splitX (splitY (splitY (splitX (hit 0 74) (hit 0 75)) (hit 0 78)) (hit 0 79)) (splitY (splitY (hit 0 80) (hit 0 81)) (hit 0 82))) (hit 0 67))

private def path1_068 : Route :=
  (splitX (splitY (splitY (splitX (splitY (hit 0 84) (hit 0 85)) (splitY (hit 0 89) (hit 0 88))) (hit 0 93)) (splitX (hit 0 86) (hit 0 87))) (splitY (splitY (splitY (splitX (hit 0 90) (hit 0 91)) (hit 1 0)) (hit 0 83)) (hit 1 1)))

private def path1_069 : Route :=
  (splitX (splitX (splitY (splitY (splitY (hit 0 92) (splitX (splitY (hit 1 4) (hit 1 5)) (splitY (hit 1 6) (hit 1 7)))) (hit 0 94)) (hit 0 95)) (splitY (splitY (splitY (hit 1 8) (splitY (hit 1 12) (hit 1 9))) (hit 1 14)) (hit 1 13))) (splitY (splitY (splitY (hit 1 80) (splitY (hit 1 81) (splitX (splitY (hit 1 16) (hit 1 17)) (splitX (hit 3 86) (hit 1 20))))) (splitX (hit 1 18) (hit 1 2))) (splitX (hit 1 19) (hit 1 3))))

private def path1_070 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (splitX (splitY (splitY (hit 1 28) (hit 1 32)) (splitY (hit 1 29) (hit 1 33))) (splitX (splitY (splitY (hit 1 30) (hit 1 34)) (splitY (hit 1 31) (hit 1 35))) (splitY (hit 1 37) (hit 1 36)))) (splitY (splitY (hit 1 21) (splitY (hit 1 22) (hit 1 24))) (hit 1 23))) (hit 1 25)) (hit 1 26)) (splitY (splitY (splitY (splitX (splitX (splitY (hit 1 38) (hit 1 64)) (splitY (hit 1 39) (splitY (hit 1 56) (hit 1 57)))) (splitY (splitY (hit 1 48) (hit 1 49)) (splitX (splitY (hit 1 52) (hit 1 53)) (splitX (hit 1 43) (splitY (hit 1 58) (hit 1 59)))))) (splitY (splitY (splitX (hit 1 44) (hit 1 50)) (splitY (hit 1 69) (splitX (hit 1 45) (splitX (hit 1 54) (hit 1 55))))) (splitX (hit 1 46) (hit 1 51)))) (hit 1 70)) (hit 1 71))) (splitY (splitY (splitY (splitY (splitY (hit 1 47) (hit 1 60)) (splitY (hit 1 61) (hit 1 62))) (hit 1 63)) (splitX (splitX (splitY (splitY (hit 1 41) (hit 1 42)) (hit 1 40)) (hit 1 68)) (hit 1 88))) (hit 1 27))) (splitY (splitY (splitX (splitY (splitY (splitX (splitY (hit 1 76) (hit 1 77)) (splitY (hit 1 78) (hit 1 79))) (splitY (hit 1 72) (hit 1 73))) (splitY (hit 1 74) (hit 1 75))) (splitX (splitY (hit 1 84) (splitY (hit 1 85) (hit 1 10))) (splitY (hit 1 86) (splitY (hit 1 87) (hit 2 36))))) (hit 1 89)) (hit 1 91)))

private def path1_071 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 1 82) (hit 1 83)) (splitX (splitX (hit 1 90) (splitY (splitY (hit 1 92) (hit 1 93)) (hit 1 94))) (splitX (hit 1 65) (hit 1 66)))) (splitX (splitY (splitY (hit 2 0) (hit 2 1)) (hit 3 78)) (splitY (hit 2 4) (hit 3 79)))) (splitX (splitY (splitY (splitY (splitX (splitX (hit 1 11) (hit 2 9)) (hit 2 11)) (splitY (hit 1 67) (hit 2 5))) (splitX (splitX (hit 2 8) (hit 2 10)) (splitX (hit 2 12) (splitY (hit 2 29) (hit 2 30))))) (splitY (hit 2 6) (hit 2 7))) (splitY (splitY (splitY (splitX (splitX (splitX (hit 2 20) (splitY (hit 2 24) (splitY (hit 2 25) (hit 2 26)))) (hit 2 22)) (splitX (splitX (splitX (hit 2 28) (splitY (splitY (hit 2 13) (hit 2 14)) (splitY (hit 2 15) (hit 2 32)))) (splitX (hit 2 40) (splitY (splitY (hit 2 37) (hit 2 38)) (splitY (hit 2 39) (hit 2 34))))) (hit 2 42))) (splitY (hit 2 16) (hit 2 17))) (splitX (splitX (hit 2 21) (hit 2 23)) (splitX (splitY (splitX (splitX (hit 2 31) (splitY (hit 2 33) (hit 1 95))) (splitX (hit 2 41) (hit 2 35))) (hit 2 56)) (hit 2 43)))) (splitY (hit 2 18) (hit 2 19))))) (splitY (splitY (hit 2 44) (hit 2 45)) (hit 2 48))) (splitY (splitY (hit 2 49) (hit 2 52)) (hit 2 50)))

private def path1_072 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 2 46) (hit 2 47)) (hit 2 51)) (splitX (splitY (splitY (splitY (hit 3 44) (splitY (hit 3 45) (hit 3 46))) (splitY (hit 3 72) (hit 3 73))) (splitY (hit 2 77) (splitX (hit 2 64) (splitY (hit 2 60) (hit 2 61))))) (splitY (splitY (splitY (hit 2 65) (splitX (hit 2 92) (hit 2 68))) (splitX (splitY (hit 3 0) (hit 3 1)) (hit 2 69))) (splitY (hit 2 66) (hit 2 67))))) (splitY (splitY (splitY (hit 2 76) (hit 2 78)) (hit 2 79)) (splitY (hit 2 74) (hit 2 75)))) (splitY (splitY (splitY (hit 3 32) (hit 2 70)) (hit 2 71)) (splitX (splitY (hit 2 72) (hit 2 73)) (hit 2 80))))

private def path1_073 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 3 12) (hit 3 13)) (hit 2 81)) (splitX (splitY (splitY (splitY (hit 2 84) (hit 2 85)) (hit 2 88)) (splitY (hit 2 89) (splitY (hit 2 62) (hit 2 63)))) (splitX (splitY (splitY (splitY (hit 2 86) (hit 2 87)) (hit 2 90)) (splitY (hit 2 91) (splitY (hit 2 57) (splitY (hit 2 58) (hit 2 59))))) (splitY (splitY (splitY (hit 2 93) (hit 2 94)) (splitX (hit 6 54) (splitY (hit 3 2) (hit 3 3)))) (splitY (splitX (hit 2 53) (splitX (hit 2 54) (hit 2 82))) (splitY (splitY (hit 2 95) (hit 3 4)) (splitY (hit 3 5) (hit 3 6)))))))) (splitY (splitY (hit 3 20) (hit 3 21)) (hit 2 83))) (splitY (splitY (splitX (hit 3 22) (hit 3 23)) (hit 3 16)) (hit 3 17)))

private def path1_074 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 3 24) (hit 3 25)) (hit 3 18)) (hit 3 19)) (splitX (splitY (splitY (splitY (hit 3 38) (hit 3 39)) (hit 3 14)) (hit 3 15)) (splitY (splitY (splitX (splitY (splitX (splitX (hit 3 36) (hit 3 37)) (splitY (hit 3 60) (hit 3 61))) (splitY (splitY (hit 3 8) (hit 3 9)) (hit 3 10))) (splitY (splitX (splitY (hit 2 27) (hit 3 62)) (hit 3 47)) (splitY (splitY (splitY (hit 3 40) (hit 3 41)) (hit 5 36)) (hit 5 37)))) (hit 3 28)) (splitY (hit 3 29) (splitY (hit 3 67) (hit 3 64)))))) (splitY (splitY (splitY (hit 3 48) (hit 3 49)) (hit 3 52)) (hit 3 53))) (splitY (splitY (splitY (hit 3 26) (hit 3 27)) (hit 3 54)) (hit 3 55)))

private def path1_075 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 3 50) (hit 3 51)) (hit 3 56)) (hit 3 57)) (splitX (splitY (splitY (splitY (hit 3 33) (splitY (hit 3 34) (hit 3 35))) (hit 3 58)) (hit 3 59)) (splitY (splitY (splitY (splitY (hit 6 28) (hit 3 68)) (splitY (splitY (hit 6 16) (hit 6 17)) (splitX (hit 3 70) (splitX (splitX (splitX (hit 3 11) (hit 3 80)) (splitX (hit 3 82) (hit 3 83))) (splitX (splitY (splitY (hit 3 93) (hit 3 84)) (splitY (hit 3 85) (hit 4 4))) (splitY (splitY (splitX (hit 3 94) (hit 4 0)) (hit 5 40)) (splitY (splitY (splitY (hit 5 41) (splitX (hit 3 95) (hit 4 1))) (splitX (hit 3 92) (splitY (hit 4 2) (hit 4 3)))) (splitX (hit 4 36) (hit 4 6))))))))) (splitX (hit 3 71) (splitX (splitX (splitY (hit 3 74) (hit 3 75)) (hit 3 30)) (splitX (hit 4 5) (splitX (hit 4 37) (hit 4 7)))))) (splitY (splitX (hit 3 69) (splitX (splitX (hit 2 55) (hit 3 31)) (splitY (hit 2 2) (hit 2 3)))) (splitY (hit 3 66) (hit 3 65)))))) (splitY (splitY (splitY (hit 3 88) (splitY (hit 3 89) (hit 3 81))) (hit 4 8)) (splitY (hit 4 25) (hit 4 9)))) (splitY (splitY (splitY (hit 4 12) (splitY (hit 4 13) (splitX (hit 4 16) (hit 4 20)))) (splitX (hit 4 10) (hit 4 21))) (splitX (splitY (hit 4 24) (hit 4 11)) (splitY (splitX (hit 4 27) (hit 4 26)) (splitY (hit 4 22) (hit 4 23))))))

private def path1_076 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 4 14) (splitY (hit 4 15) (hit 4 17))) (hit 4 18)) (hit 4 19)) (splitY (splitY (splitY (hit 4 28) (splitX (splitY (hit 4 40) (hit 4 33)) (splitY (hit 1 15) (splitX (hit 4 34) (splitY (hit 4 70) (splitY (hit 3 87) (splitY (hit 4 71) (hit 4 68)))))))) (splitX (hit 4 35) (splitX (hit 4 32) (hit 4 69)))) (splitY (hit 4 52) (hit 4 53)))) (splitY (splitY (splitY (hit 4 56) (splitY (hit 4 46) (hit 4 47))) (hit 4 48)) (hit 4 49))) (splitY (splitY (splitY (hit 4 80) (splitY (hit 4 42) (hit 4 43))) (hit 4 41)) (hit 4 81)))

private def path1_077 : Route :=
  (splitX (splitX (splitY (splitY (splitX (splitY (hit 4 57) (splitY (hit 4 58) (splitY (hit 4 60) (hit 4 61)))) (splitY (hit 4 29) (splitY (hit 4 30) (splitX (hit 8 34) (splitX (hit 8 35) (splitY (hit 4 64) (splitY (splitY (hit 4 65) (hit 4 66)) (splitY (splitY (hit 4 67) (hit 5 8)) (hit 5 9))))))))) (hit 4 54)) (splitY (hit 4 55) (splitX (hit 4 59) (hit 4 31)))) (splitY (splitY (splitY (hit 4 44) (splitY (hit 4 45) (splitY (hit 4 72) (hit 4 76)))) (hit 4 77)) (splitY (hit 4 88) (hit 4 89)))) (splitY (splitY (splitY (hit 4 73) (splitY (hit 4 74) (splitY (hit 4 75) (hit 4 50)))) (hit 4 51)) (splitX (hit 4 82) (hit 4 83))))

private def path1_078 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 4 84) (splitY (hit 4 85) (splitY (hit 4 92) (splitY (hit 5 2) (hit 4 78))))) (hit 4 79)) (splitY (hit 4 90) (hit 4 91))) (splitY (splitY (splitY (splitX (hit 4 86) (hit 5 4)) (splitY (splitX (hit 4 87) (hit 5 5)) (splitY (hit 4 93) (splitX (splitY (hit 5 3) (hit 4 38)) (splitX (hit 7 88) (splitY (splitX (hit 5 0) (hit 5 1)) (splitY (hit 5 10) (hit 5 11)))))))) (hit 4 94)) (splitY (hit 4 95) (splitX (hit 4 39) (hit 5 6))))) (splitY (splitY (splitY (hit 5 12) (splitY (hit 5 13) (splitY (hit 5 24) (splitY (splitY (hit 5 25) (splitY (hit 5 16) (hit 5 17))) (splitY (splitY (hit 5 18) (hit 5 19)) (hit 5 20)))))) (hit 5 33)) (splitY (hit 5 28) (splitY (hit 5 29) (hit 5 32))))) (splitY (splitY (splitY (hit 5 14) (splitY (hit 5 15) (splitY (hit 5 26) (splitY (splitY (hit 5 27) (splitX (hit 5 21) (hit 7 89))) (splitX (splitY (hit 5 22) (hit 5 23)) (hit 7 90)))))) (hit 5 34)) (splitY (hit 5 30) (splitY (hit 5 31) (hit 5 35)))))

private def path1_079 : Route :=
  (splitY (splitY (splitY (splitX (splitX (splitX (hit 5 44) (splitX (hit 5 68) (splitX (hit 6 72) (hit 5 72)))) (hit 5 46)) (hit 5 84)) (splitY (splitY (splitY (hit 3 42) (hit 3 43)) (splitX (splitY (hit 3 90) (hit 3 91)) (hit 5 85))) (splitX (splitX (splitY (splitX (hit 5 45) (splitX (hit 5 60) (hit 5 62))) (splitY (splitY (splitY (hit 5 42) (hit 5 43)) (splitX (hit 5 56) (splitX (hit 5 57) (splitY (hit 5 64) (hit 5 65))))) (splitX (splitY (splitY (hit 5 49) (hit 5 48)) (hit 5 52)) (splitX (splitY (hit 5 58) (hit 5 59)) (splitX (hit 6 73) (splitY (splitY (hit 5 73) (hit 5 74)) (hit 5 75))))))) (splitY (hit 5 47) (splitY (splitY (hit 5 76) (hit 5 77)) (splitY (splitY (hit 6 12) (hit 6 13)) (hit 5 54))))) (splitY (hit 5 86) (splitY (splitY (splitY (hit 5 87) (hit 5 88)) (splitY (hit 5 89) (hit 5 90))) (splitY (splitY (hit 5 91) (splitX (hit 6 76) (hit 7 40))) (splitY (hit 6 10) (hit 6 11)))))))) (splitX (splitX (splitX (hit 5 53) (splitX (hit 5 61) (hit 5 63))) (hit 5 55)) (hit 4 62))) (splitX (splitX (splitX (splitY (hit 5 80) (splitY (hit 5 50) (hit 5 51))) (splitY (hit 5 81) (splitX (hit 5 69) (splitY (hit 5 66) (hit 5 67))))) (splitY (hit 6 57) (hit 6 58))) (splitY (hit 4 63) (splitY (hit 6 0) (hit 6 1)))))

private def path1_080 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 5 82) (splitX (hit 6 25) (splitY (hit 6 84) (hit 7 0)))) (splitY (splitX (hit 5 83) (splitY (hit 6 18) (hit 6 19))) (splitY (splitX (hit 6 55) (splitY (hit 6 20) (hit 6 21))) (splitY (splitY (splitY (hit 6 4) (hit 6 5)) (splitX (hit 5 78) (splitX (hit 6 26) (splitX (hit 7 2) (splitY (hit 8 12) (hit 8 13)))))) (splitX (splitY (splitY (hit 6 14) (hit 6 15)) (hit 5 79)) (splitY (splitY (hit 6 22) (splitX (hit 6 48) (splitY (hit 7 1) (hit 6 32)))) (splitX (hit 6 49) (splitY (hit 6 33) (hit 6 86))))))))) (splitX (hit 3 76) (splitX (hit 6 24) (splitX (hit 5 94) (splitY (splitY (hit 6 38) (hit 6 36)) (hit 6 37)))))) (splitY (splitX (hit 3 77) (hit 6 23)) (splitY (hit 6 6) (splitY (hit 6 7) (hit 3 7))))) (splitY (splitY (splitY (hit 6 42) (splitY (hit 6 43) (splitY (hit 6 44) (splitY (splitY (hit 6 45) (hit 7 8)) (splitY (hit 7 9) (hit 6 50)))))) (hit 7 12)) (hit 7 13))) (splitY (splitY (splitY (hit 3 63) (splitY (hit 6 39) (splitY (hit 6 46) (splitY (splitY (hit 6 47) (hit 6 53)) (splitY (splitY (hit 6 56) (hit 6 60)) (hit 6 68)))))) (hit 6 69)) (splitY (hit 6 63) (hit 6 59))))

private def path1_081 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 6 40) (splitY (hit 6 41) (splitY (hit 6 64) (splitY (splitY (hit 6 65) (hit 6 30)) (splitY (splitY (hit 6 31) (hit 6 61)) (hit 6 88)))))) (hit 6 89)) (splitY (hit 6 62) (hit 5 70))) (splitY (splitY (splitY (splitX (hit 7 4) (splitY (hit 6 85) (hit 6 70))) (splitY (splitX (hit 7 5) (splitY (hit 7 48) (hit 7 49))) (splitY (splitY (hit 7 32) (hit 7 33)) (splitY (splitY (splitY (hit 6 81) (hit 6 80)) (splitX (hit 6 29) (splitY (splitY (hit 6 71) (hit 6 92)) (splitY (hit 6 93) (hit 7 52))))) (splitY (splitY (hit 7 36) (splitX (hit 6 77) (splitY (hit 7 53) (hit 6 34)))) (splitX (hit 6 78) (splitY (hit 6 35) (hit 6 87)))))))) (splitX (hit 6 79) (splitX (hit 7 56) (splitY (hit 6 8) (hit 6 9))))) (splitY (hit 7 37) (splitY (hit 7 45) (hit 7 44))))) (splitY (splitY (splitY (hit 7 6) (splitY (hit 7 7) (splitY (hit 6 66) (splitY (splitY (hit 6 67) (hit 7 10)) (splitY (hit 7 11) (hit 6 51)))))) (hit 7 14)) (hit 7 15))) (splitY (splitY (splitY (hit 6 27) (splitY (hit 7 16) (splitY (hit 7 17) (splitY (splitY (hit 7 28) (hit 7 29)) (splitY (splitX (hit 7 24) (hit 7 23)) (hit 7 20)))))) (hit 7 21)) (hit 7 22)))

private def path1_082 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 6 3) (splitY (hit 7 18) (splitY (hit 7 19) (splitY (splitY (hit 8 64) (hit 7 30)) (splitY (splitY (hit 7 72) (hit 7 73)) (hit 8 68)))))) (hit 8 69)) (hit 7 31)) (splitY (splitY (splitY (splitX (hit 7 64) (splitX (hit 7 3) (hit 7 76))) (splitY (splitX (hit 7 65) (splitY (hit 7 50) (hit 7 51))) (splitY (splitY (hit 7 34) (hit 7 35)) (splitY (splitY (splitY (hit 6 82) (hit 6 83)) (splitX (hit 7 66) (splitY (splitY (hit 7 54) (hit 6 94)) (splitY (hit 6 95) (hit 7 55))))) (splitY (splitY (hit 7 38) (splitY (hit 7 41) (hit 7 42))) (splitX (hit 6 90) (splitY (hit 7 57) (hit 7 58)))))))) (splitX (hit 6 91) (hit 7 59))) (splitY (hit 7 39) (splitY (hit 7 43) (hit 6 2))))) (splitY (splitY (splitY (hit 7 92) (splitY (hit 7 68) (splitY (hit 7 63) (splitY (splitY (hit 7 60) (hit 8 0)) (splitY (hit 8 1) (hit 7 93)))))) (hit 7 25)) (hit 7 69))) (splitY (splitY (splitY (hit 7 77) (splitY (hit 7 70) (splitY (hit 7 61) (splitY (splitY (hit 7 62) (splitX (hit 7 67) (hit 7 80))) (splitY (splitY (hit 7 74) (hit 7 75)) (hit 7 78)))))) (hit 7 79)) (hit 7 71)))

private def path1_083 : Route :=
  (splitY (splitY (splitY (splitX (splitX (splitX (hit 7 94) (splitX (hit 8 4) (hit 8 8))) (hit 8 40)) (hit 6 74)) (splitY (splitY (splitY (hit 7 81) (hit 8 28)) (splitY (hit 8 29) (hit 7 84))) (splitY (splitY (splitY (hit 7 85) (hit 7 86)) (splitY (hit 7 87) (hit 5 7))) (splitX (splitX (splitY (splitY (splitY (hit 8 36) (hit 8 37)) (splitX (hit 8 2) (splitX (hit 8 5) (splitX (hit 6 52) (splitY (hit 8 14) (hit 8 15)))))) (splitX (splitY (hit 8 3) (hit 7 95)) (splitX (splitY (hit 8 6) (hit 8 7)) (splitY (splitY (hit 8 9) (hit 8 10)) (splitY (hit 8 11) (hit 5 95)))))) (hit 8 18)) (splitY (hit 8 22) (hit 8 23)))))) (splitX (splitX (splitX (hit 7 26) (hit 7 27)) (hit 8 41)) (hit 6 75))) (splitX (splitX (splitY (hit 8 38) (splitY (hit 7 46) (hit 7 47))) (hit 8 19)) (hit 8 24)))

private def path1_084 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 8 25) (hit 8 26)) (splitY (hit 8 27) (hit 7 82))) (splitY (splitY (splitY (hit 7 83) (hit 8 30)) (splitY (hit 8 31) (hit 7 91))) (splitX (splitX (splitY (splitY (hit 8 33) (hit 8 32)) (splitX (hit 8 16) (splitX (splitY (hit 8 20) (hit 8 21)) (splitY (splitY (hit 8 65) (splitY (hit 8 44) (hit 8 45))) (splitY (splitY (hit 8 46) (hit 8 47)) (splitY (hit 5 92) (hit 5 93))))))) (hit 8 60)) (hit 5 38)))) (splitY (hit 8 52) (hit 8 53))) (splitX (splitX (splitX (hit 8 17) (splitY (hit 8 39) (hit 5 71))) (hit 8 61)) (hit 5 39)))

private def path1_085 : Route :=
  (splitY (splitY (splitX (splitX (splitY (splitY (hit 8 56) (hit 8 57)) (splitY (splitY (hit 8 82) (hit 8 83)) (splitX (hit 8 62) (splitX (hit 8 48) (splitY (hit 8 88) (splitX (hit 8 66) (splitY (splitY (hit 8 67) (hit 8 89)) (splitY (hit 8 90) (hit 8 91))))))))) (splitY (hit 8 42) (hit 8 50))) (splitY (hit 8 76) (splitY (hit 8 43) (hit 8 87)))) (splitY (hit 8 54) (hit 8 55))) (splitX (splitX (splitX (hit 8 63) (splitY (hit 8 72) (hit 8 73))) (hit 8 51)) (hit 8 77)))

private def path1_086 : Route :=
  (splitY (splitY (splitY (splitY (hit 8 58) (hit 8 59)) (splitY (splitY (hit 8 80) (hit 8 81)) (splitX (splitX (splitX (hit 8 86) (splitX (hit 9 12) (splitX (hit 8 49) (splitY (hit 8 92) (splitY (hit 9 4) (splitY (hit 9 5) (hit 8 95))))))) (hit 8 84)) (hit 8 85)))) (hit 9 1)) (splitY (hit 9 2) (splitY (hit 8 70) (hit 8 71))))

private def path1_087 : Route :=
  (splitY (splitY (splitY (hit 8 75) (splitX (splitX (splitY (hit 9 13) (splitY (hit 8 93) (splitY (hit 9 6) (splitY (hit 9 7) (hit 8 94))))) (hit 9 9)) (hit 9 10))) (hit 9 3)) (splitY (hit 9 0) (hit 8 74)))

private def path1_088 : Route :=
  (splitY (splitY (splitY (hit 9 16) (splitX (splitX (splitY (hit 9 14) (hit 9 15)) (hit 9 8)) (hit 9 11))) (hit 9 17)) (hit 8 78))

private def path1_089 : Route :=
  (splitY (splitY (splitY (hit 9 18) (splitX (splitX (hit 9 20) (hit 9 40)) (hit 9 41))) (hit 9 19)) (hit 8 79))

private def path1_090 : Route :=
  (splitY (splitY (splitY (hit 9 21) (splitY (hit 9 24) (hit 9 25))) (hit 9 28)) (hit 9 29))

private def path1_091 : Route :=
  (splitY (splitY (splitY (hit 9 32) (splitY (hit 9 26) (hit 9 27))) (hit 9 30)) (hit 9 31))

private def path1_092 : Route :=
  (splitY (splitY (splitY (hit 9 33) (splitY (hit 9 34) (hit 9 35))) (hit 9 36)) (hit 9 37))

private def path1_093 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 22) (hit 9 23)) (hit 9 44)) (hit 9 38)) (hit 9 39))

private def path1_094 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 48) (hit 9 49)) (hit 9 45)) (hit 9 54)) (hit 9 55))

private def path1_095 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 50) (hit 9 51)) (hit 9 46)) (hit 9 52)) (hit 9 53))

private def path1_096 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 60) (hit 9 61)) (hit 9 42)) (hit 9 56)) (hit 9 57))

private def path1_097 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 62) (hit 9 63)) (hit 9 47)) (hit 9 58)) (hit 9 59))

private def path1_098 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 66) (hit 9 67)) (hit 9 69)) (hit 9 43)) (hit 9 68))

private def path1_099 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 64) (hit 9 65)) (hit 9 76)) (hit 9 70)) (hit 9 71))

private def path1_100 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 80) (hit 9 81)) (hit 9 77)) (hit 9 74)) (hit 9 75))

private def path1_101 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 82) (hit 9 83)) (hit 9 78)) (hit 9 72)) (hit 9 73))

private def path1_102 : Route :=
  (splitY (splitY (splitX (splitY (hit 9 88) (hit 9 89)) (hit 9 79)) (hit 9 84)) (hit 9 85))

private def path1_103 : Route :=
  (splitY (splitY (splitY (hit 9 90) (hit 9 91)) (hit 9 86)) (hit 9 87))

private def path1_104 : Route :=
  (splitY (splitY (splitY (hit 9 92) (hit 9 93)) (hit 10 0)) (hit 10 1))

private def path1_105 : Route :=
  (splitY (splitY (splitY (hit 9 94) (hit 9 95)) (hit 10 2)) (hit 10 3))

private def path1_106 : Route :=
  (splitY (splitY (splitY (hit 10 4) (hit 10 5)) (hit 10 8)) (hit 10 9))

private def path1_107 : Route :=
  (splitY (splitY (splitY (hit 10 6) (hit 10 7)) (hit 10 10)) (hit 10 11))

private def path1_108 : Route :=
  (splitY (splitY (splitY (hit 10 12) (hit 10 13)) (hit 10 16)) (hit 10 17))

private def path1_109 : Route :=
  (splitY (splitY (splitY (hit 10 14) (hit 10 15)) (hit 10 18)) (hit 10 19))

private def path1_110 : Route :=
  (splitY (splitY (splitY (hit 10 20) (hit 10 21)) (hit 10 24)) (hit 10 25))

private def path1_111 : Route :=
  (splitY (splitY (splitY (hit 10 22) (hit 10 23)) (hit 10 26)) (hit 10 27))

private def path1_112 : Route :=
  (splitY (splitY (splitY (hit 10 28) (hit 10 29)) (hit 10 32)) (hit 10 33))

private def path1_113 : Route :=
  (splitY (splitY (splitY (hit 10 30) (hit 10 31)) (hit 10 34)) (hit 10 35))

private def path1_114 : Route :=
  (splitY (splitY (splitY (hit 10 36) (hit 10 37)) (hit 10 40)) (hit 10 41))

private def path1_115 : Route :=
  (splitY (splitY (splitY (hit 10 38) (hit 10 39)) (hit 10 42)) (hit 10 43))

private def path1_116 : Route :=
  (splitY (splitY (splitY (hit 10 44) (hit 10 45)) (hit 10 48)) (hit 10 49))

private def path1_117 : Route :=
  (splitY (splitY (splitX (splitY (hit 10 46) (hit 10 47)) (hit 10 52)) (hit 10 50)) (hit 10 51))

private def path1_118 : Route :=
  (splitY (splitY (splitX (splitY (hit 10 57) (hit 10 72)) (hit 10 53)) (hit 10 60)) (hit 10 61))

private def path1_119 : Route :=
  (splitY (splitY (splitY (hit 10 58) (splitY (hit 10 59) (hit 10 56))) (hit 10 62)) (hit 10 63))

private def path1_120 : Route :=
  (splitY (splitY (splitY (hit 11 4) (splitY (hit 10 64) (hit 10 65))) (hit 10 76)) (hit 10 77))

private def path1_121 : Route :=
  (splitY (splitY (splitY (hit 10 68) (splitX (splitX (hit 10 73) (hit 10 74)) (hit 10 75))) (hit 10 69)) (splitY (hit 10 70) (hit 10 71)))

private def path1_122 : Route :=
  (splitY (splitY (splitY (hit 11 5) (splitX (splitY (hit 10 66) (hit 10 67)) (hit 10 82))) (hit 10 78)) (splitX (splitX (hit 10 79) (hit 10 80)) (hit 10 83)))

private def path1_123 : Route :=
  (splitY (splitY (splitY (hit 10 88) (splitY (hit 10 84) (splitY (hit 10 85) (hit 10 86)))) (hit 10 87)) (hit 10 81))

private def path1_124 : Route :=
  (splitY (splitY (splitX (splitX (splitY (hit 10 92) (hit 10 93)) (hit 10 54)) (hit 10 55)) (hit 11 0)) (hit 11 1))

private def path1_125 : Route :=
  (splitY (splitY (splitY (hit 10 89) (splitY (hit 10 90) (hit 10 91))) (hit 11 2)) (hit 11 3))

private def path1_126 : Route :=
  (splitY (splitY (splitY (hit 11 6) (splitY (hit 11 8) (hit 11 9))) (hit 11 10)) (hit 11 7))

private def path1_127 : Route :=
  (splitY (splitY (splitY (hit 10 94) (hit 10 95)) (hit 11 11)) (hit 11 12))

private def path1_128 : Route :=
  (splitY (splitY (hit 11 13) (hit 11 14)) (hit 11 15))

private def path1_129 : Route :=
  (hit 11 16)

private def path1_130 : Route :=
  (hit 11 17)

private def path1_131 : Route :=
  (hit 11 18)

private def path1_132 : Route :=
  (hit 11 19)

private def path1_133 : Route :=
  (hit 11 20)

private def path1_134 : Route :=
  (hit 11 21)

private def path1_135 : Route :=
  (hit 11 22)

private def path1_136 : Route :=
  (hit 11 23)

private def path1_137 : Route :=
  (hit 11 24)

private def path1_138 : Route :=
  (hit 11 25)

private def path1_139 : Route :=
  (hit 11 26)

private def path1_140 : Route :=
  (hit 11 27)

private def path1_141 : Route :=
  (hit 11 28)

private def path1_142 : Route :=
  (hit 11 29)

private def path1_143 : Route :=
  (hit 11 30)

private def path1_144 : Route :=
  (hit 11 31)

private def path1_145 : Route :=
  (hit 11 32)

private def path1_146 : Route :=
  (hit 11 33)

private def path1_147 : Route :=
  (hit 11 34)

private def path1_148 : Route :=
  (hit 11 35)

private def path1_149 : Route :=
  (hit 11 36)

private def path1_150 : Route :=
  (hit 11 37)

private def path1_151 : Route :=
  (hit 11 38)

private def path1_152 : Route :=
  (hit 11 39)

private def path1_153 : Route :=
  (hit 11 40)

private def path1_154 : Route :=
  (hit 11 41)

private def path1_155 : Route :=
  (hit 11 42)

private def path1_156 : Route :=
  (hit 11 43)

def paths1 (h : ℕ) : Route :=
  [path1_000, path1_001, path1_002, path1_003, path1_004, path1_005, path1_006, path1_007, path1_008, path1_009, path1_010, path1_011, path1_012, path1_013, path1_014, path1_015, path1_016, path1_017, path1_018, path1_019, path1_020, path1_021, path1_022, path1_023, path1_024, path1_025, path1_026, path1_027, path1_028, path1_029, path1_030, path1_031, path1_032, path1_033, path1_034, path1_035, path1_036, path1_037, path1_038, path1_039, path1_040, path1_041, path1_042, path1_043, path1_044, path1_045, path1_046, path1_047, path1_048, path1_049, path1_050, path1_051, path1_052, path1_053, path1_054, path1_055, path1_056, path1_057, path1_058, path1_059, path1_060, path1_061, path1_062, path1_063, path1_064, path1_065, path1_066, path1_067, path1_068, path1_069, path1_070, path1_071, path1_072, path1_073, path1_074, path1_075, path1_076, path1_077, path1_078, path1_079, path1_080, path1_081, path1_082, path1_083, path1_084, path1_085, path1_086, path1_087, path1_088, path1_089, path1_090, path1_091, path1_092, path1_093, path1_094, path1_095, path1_096, path1_097, path1_098, path1_099, path1_100, path1_101, path1_102, path1_103, path1_104, path1_105, path1_106, path1_107, path1_108, path1_109, path1_110, path1_111, path1_112, path1_113, path1_114, path1_115, path1_116, path1_117, path1_118, path1_119, path1_120, path1_121, path1_122, path1_123, path1_124, path1_125, path1_126, path1_127, path1_128, path1_129, path1_130, path1_131, path1_132, path1_133, path1_134, path1_135, path1_136, path1_137, path1_138, path1_139, path1_140, path1_141, path1_142, path1_143, path1_144, path1_145, path1_146, path1_147, path1_148, path1_149, path1_150, path1_151, path1_152, path1_153, path1_154, path1_155, path1_156].getD h (hit 0 0)

theorem covered1 : Covered 1 groups1 paths1 := by
  unfold Covered
  decide +kernel

end EdenPrice.Cover01
#print axioms EdenPrice.Cover01.groups1_eq
#print axioms EdenPrice.Cover01.covered1

namespace EdenPrice
open Cover01
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 3000000

theorem certified_of_plan1 (A : ℕ → ℕ → ℤ)
    (tests : ∀ row ∈ plan1, ∀ k < 156, row.2.2.2.testBit k = true →
      BlockBound 1 A row.1 row.2.1 k row.2.2.1) : Certified g01 1 A := by
  apply certified_of_coverage 1 A groups1 paths1 covered1
  rw [groups1_eq]
  exact tests

end EdenPrice
#print axioms EdenPrice.certified_of_plan1
