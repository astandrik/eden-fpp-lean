import PricePlan2
import PriceCoverage01

namespace EdenPrice.Cover01
open Route
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 180000000

def groups2 : Groups := [group2_00, group2_01, group2_02, group2_03, group2_04, group2_05, group2_06, group2_07, group2_08, group2_09, group2_10, group2_11, group2_12, group2_13]

private theorem flatten2 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 w11 w12 w13 : List Row) :
    ([w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13] : Groups).flatten =
      w0 ++ w1 ++ w2 ++ w3 ++ w4 ++ w5 ++ w6 ++ w7 ++ w8 ++ w9 ++ w10 ++ w11 ++ w12 ++ w13 := by simp

theorem groups2_eq : groups2.flatten = plan2 :=
  flatten2 group2_00 group2_01 group2_02 group2_03 group2_04 group2_05 group2_06 group2_07 group2_08 group2_09 group2_10 group2_11 group2_12 group2_13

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
  (splitX (hit 0 66) (hit 0 67))

private def path2_067 : Route :=
  (splitY (splitY (hit 1 0) (hit 8 72)) (hit 8 74))

private def path2_068 : Route :=
  (splitY (splitY (splitY (hit 5 4) (hit 5 6)) (hit 8 73)) (hit 8 75))

private def path2_069 : Route :=
  (splitX (splitY (splitY (splitX (splitX (hit 1 1) (hit 1 2)) (hit 1 4)) (hit 10 36)) (splitX (hit 10 38) (hit 10 42))) (splitY (splitY (splitX (hit 1 5) (hit 1 6)) (hit 8 76)) (hit 10 43)))

private def path2_070 : Route :=
  (splitX (splitX (splitY (splitY (splitX (splitY (hit 1 25) (hit 1 26)) (splitY (hit 5 5) (splitX (hit 2 56) (hit 5 7)))) (hit 10 37)) (hit 10 39)) (splitY (splitY (splitY (hit 1 32) (splitY (hit 1 30) (hit 2 85))) (hit 8 77)) (hit 10 44))) (splitY (splitY (splitY (hit 1 33) (splitX (splitY (hit 4 60) (splitY (hit 4 62) (hit 5 24))) (splitY (hit 4 61) (splitY (hit 4 63) (hit 5 25))))) (splitX (hit 5 26) (hit 5 27))) (splitX (hit 10 45) (hit 10 46))))

private def path2_071 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 1 38) (hit 1 39)) (splitX (hit 8 82) (hit 8 83))) (hit 10 47)) (splitX (splitY (splitY (splitY (hit 1 36) (hit 1 37)) (hit 10 48)) (hit 10 50)) (splitY (splitY (splitY (hit 2 61) (hit 2 62)) (hit 10 49)) (hit 10 51)))) (splitY (splitY (hit 1 8) (hit 1 10)) (hit 8 78))) (splitY (splitY (hit 1 9) (hit 1 11)) (hit 8 79)))

private def path2_072 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 8 84) (hit 8 88)) (hit 8 90)) (splitX (splitY (splitY (hit 1 7) (hit 8 92)) (splitY (hit 8 93) (hit 11 91))) (splitY (splitY (hit 1 3) (hit 11 37)) (splitY (hit 11 39) (hit 11 94))))) (splitY (splitY (hit 1 12) (hit 1 14)) (splitY (hit 11 28) (splitY (hit 11 30) (hit 12 53))))) (splitY (splitY (splitX (hit 8 86) (hit 8 87)) (hit 8 89)) (hit 8 91)))

private def path2_073 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 1 13) (hit 1 15)) (splitY (hit 11 29) (splitY (hit 11 31) (splitY (hit 12 80) (hit 12 71))))) (splitX (splitY (splitY (hit 8 85) (hit 10 52)) (splitY (hit 11 32) (splitX (hit 1 18) (splitY (hit 11 74) (splitY (hit 12 22) (hit 12 23)))))) (splitY (splitY (splitX (hit 1 16) (hit 10 13)) (hit 11 38)) (splitY (hit 11 36) (splitX (hit 1 19) (hit 10 15)))))) (splitY (splitY (hit 1 20) (hit 1 22)) (hit 10 56))) (splitY (splitY (splitX (hit 1 21) (hit 9 0)) (hit 1 23)) (hit 10 57)))

private def path2_074 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 9 1) (hit 9 2)) (hit 10 58)) (splitX (splitY (splitY (splitY (hit 2 58) (hit 2 59)) (hit 9 3)) (splitX (splitY (hit 12 16) (splitY (hit 12 18) (splitY (hit 13 8) (splitY (hit 12 72) (hit 12 73))))) (splitY (hit 12 17) (splitY (hit 12 19) (splitX (splitY (hit 13 9) (hit 11 58)) (splitY (hit 13 10) (splitY (hit 13 11) (splitY (hit 13 12) (splitY (hit 13 13) (hit 13 14)))))))))) (splitX (splitY (splitY (splitY (hit 1 34) (hit 1 35)) (hit 10 53)) (splitY (hit 11 33) (splitX (splitY (hit 12 76) (splitY (hit 12 78) (hit 12 86))) (splitY (hit 12 77) (splitY (hit 12 79) (splitY (hit 12 74) (hit 12 75))))))) (splitY (splitY (hit 10 14) (hit 8 94)) (splitY (hit 8 95) (splitY (hit 12 24) (hit 12 26))))))) (splitY (splitY (hit 1 17) (hit 9 4)) (hit 9 6))) (splitY (splitY (splitX (hit 1 24) (hit 1 28)) (hit 9 5)) (hit 9 7)))

private def path2_075 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 1 40) (hit 1 42)) (hit 9 8)) (hit 10 63)) (splitX (splitY (splitY (splitY (hit 1 41) (hit 9 12)) (hit 9 13)) (hit 10 59)) (splitX (splitY (splitY (splitY (hit 2 57) (splitY (hit 2 84) (hit 2 86))) (hit 9 9)) (splitY (hit 11 34) (splitX (splitY (hit 13 1) (splitY (hit 12 28) (hit 12 30))) (splitY (hit 13 0) (splitY (hit 12 29) (hit 12 31)))))) (splitY (splitY (splitY (hit 2 60) (splitY (hit 2 88) (hit 2 89))) (hit 9 10)) (splitX (splitX (splitY (splitY (hit 11 72) (hit 11 73)) (splitY (hit 11 75) (hit 12 54))) (splitY (hit 11 92) (hit 11 95))) (splitY (splitX (hit 11 93) (hit 12 0)) (splitY (hit 12 85) (splitY (hit 12 84) (hit 12 87))))))))) (splitY (splitY (splitY (hit 1 44) (hit 1 46)) (hit 10 54)) (hit 2 69))) (splitY (splitY (splitY (hit 1 45) (hit 1 47)) (hit 10 55)) (hit 2 70)))

private def path2_076 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 1 48) (hit 2 68)) (hit 1 50)) (hit 2 71)) (splitX (splitY (splitY (splitY (hit 1 49) (hit 1 43)) (hit 1 51)) (hit 11 42)) (splitY (splitY (splitY (hit 2 63) (splitX (hit 9 14) (splitX (splitY (hit 3 92) (hit 3 95)) (splitY (hit 3 93) (splitX (hit 2 90) (hit 2 91)))))) (splitX (hit 9 15) (splitX (hit 9 16) (hit 9 17)))) (splitY (splitX (hit 11 35) (splitX (hit 9 18) (hit 9 19))) (splitY (hit 12 25) (hit 12 27)))))) (splitY (splitY (splitY (hit 2 64) (splitY (hit 1 31) (hit 2 87))) (hit 11 40)) (splitY (hit 11 44) (hit 11 46)))) (splitY (splitY (splitY (hit 2 65) (splitY (hit 4 1) (splitX (hit 4 0) (hit 4 4)))) (splitX (splitY (hit 10 16) (hit 10 18)) (splitX (splitY (hit 10 17) (hit 10 19)) (splitY (splitY (hit 8 62) (hit 8 63)) (splitY (hit 10 40) (hit 10 41)))))) (splitX (splitY (splitY (hit 12 20) (hit 12 21)) (splitY (hit 12 49) (hit 12 50))) (splitX (splitY (splitY (hit 11 84) (splitY (hit 11 85) (hit 11 89))) (splitY (hit 12 48) (hit 12 51))) (splitY (splitX (splitY (splitY (hit 11 76) (hit 11 77)) (splitY (hit 11 78) (hit 11 79))) (splitY (splitY (splitX (hit 11 80) (hit 11 81)) (hit 11 88)) (splitY (splitX (hit 11 82) (splitX (hit 11 83) (splitX (hit 11 86) (hit 11 87)))) (hit 11 90)))) (splitY (hit 13 5) (splitY (hit 13 4) (hit 13 7))))))))

private def path2_077 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 1 52) (splitY (hit 4 2) (hit 4 3))) (hit 9 20)) (splitY (hit 11 45) (hit 11 47))) (splitY (splitY (splitY (hit 2 67) (splitX (splitY (hit 4 7) (hit 4 5)) (splitY (hit 3 94) (splitX (hit 4 6) (splitY (hit 4 64) (splitY (hit 4 67) (splitY (hit 6 88) (hit 6 89)))))))) (splitX (hit 11 41) (splitY (hit 10 28) (hit 10 30)))) (splitY (hit 12 1) (hit 12 3)))) (splitY (splitY (splitY (hit 2 92) (splitY (hit 2 94) (hit 3 89))) (hit 10 64)) (hit 10 66))) (splitY (splitY (splitY (hit 2 93) (splitY (hit 2 95) (splitX (hit 3 90) (hit 3 91)))) (hit 10 65)) (hit 10 67)))

private def path2_078 : Route :=
  (splitX (splitX (splitY (splitX (splitY (splitY (hit 1 56) (splitY (hit 1 57) (splitY (hit 13 2) (hit 13 3)))) (hit 9 21)) (splitY (splitY (hit 2 66) (splitY (splitY (hit 6 47) (hit 6 76)) (splitX (splitY (hit 4 94) (splitY (hit 4 95) (hit 5 41))) (splitY (hit 4 65) (splitX (hit 8 80) (splitY (splitY (hit 5 69) (splitX (hit 5 92) (splitY (hit 6 12) (hit 6 50)))) (splitY (splitY (hit 5 58) (splitX (hit 7 28) (splitX (hit 7 29) (hit 7 30)))) (hit 6 90)))))))) (hit 9 11))) (splitY (hit 12 2) (splitX (hit 9 22) (hit 9 23)))) (splitY (splitY (splitY (hit 1 59) (splitY (hit 1 58) (splitY (hit 4 68) (hit 4 70)))) (hit 9 24)) (splitY (hit 9 26) (hit 12 8)))) (splitY (splitY (splitY (hit 1 60) (splitY (hit 1 62) (splitY (hit 4 69) (hit 4 71)))) (hit 9 25)) (splitY (hit 9 27) (hit 12 9))))

private def path2_079 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 1 61) (splitX (hit 1 53) (hit 1 54))) (splitY (splitX (hit 1 63) (splitY (hit 3 60) (hit 6 77))) (splitY (splitY (hit 4 92) (splitY (hit 5 16) (hit 5 18))) (splitX (splitY (hit 5 40) (hit 5 42)) (splitX (splitY (hit 7 0) (splitY (hit 7 2) (hit 7 92))) (splitX (splitY (hit 7 1) (splitY (hit 7 3) (hit 7 93))) (splitY (splitY (hit 5 56) (splitY (splitX (hit 7 32) (splitX (splitX (hit 6 9) (splitX (hit 6 10) (hit 6 13))) (hit 7 33))) (splitY (hit 5 57) (hit 6 58)))) (splitY (splitY (hit 5 59) (splitX (hit 7 34) (splitX (splitX (hit 6 14) (hit 6 15)) (hit 7 35)))) (splitY (hit 8 34) (hit 8 35)))))))))) (splitX (hit 9 28) (splitX (hit 12 4) (hit 12 5)))) (splitX (splitY (hit 9 29) (hit 12 10)) (splitY (hit 9 30) (splitX (hit 12 6) (hit 12 7))))) (splitY (splitY (splitY (hit 3 0) (splitY (hit 4 72) (splitY (hit 4 74) (splitY (splitY (hit 6 64) (splitY (hit 7 76) (splitY (hit 6 65) (splitY (hit 6 67) (hit 6 66))))) (splitY (splitY (hit 8 21) (splitY (hit 7 78) (hit 7 79))) (splitY (hit 7 77) (splitY (hit 9 53) (hit 8 23)))))))) (hit 11 48)) (splitY (hit 11 49) (splitY (hit 8 22) (hit 12 56))))) (splitY (splitY (splitY (splitX (hit 3 1) (hit 1 64)) (splitY (hit 4 73) (splitY (hit 4 75) (splitY (splitY (hit 6 80) (splitX (splitY (hit 6 16) (hit 6 18)) (splitY (hit 6 17) (hit 6 19)))) (splitY (splitY (hit 6 81) (splitX (hit 7 31) (hit 1 67))) (splitX (splitY (hit 6 82) (hit 7 63)) (hit 7 94))))))) (splitX (hit 12 81) (hit 12 82))) (splitY (hit 9 31) (splitY (hit 6 83) (hit 12 57)))))

private def path2_080 : Route :=
  (splitY (splitY (splitY (splitX (splitX (splitX (hit 5 84) (splitX (hit 1 55) (splitY (hit 5 20) (hit 5 21)))) (hit 3 6)) (splitX (hit 1 68) (hit 6 78))) (splitY (splitY (splitX (splitX (hit 3 61) (hit 3 65)) (hit 3 88)) (splitY (hit 3 66) (hit 3 67))) (splitX (splitY (splitX (splitX (hit 5 86) (splitX (hit 12 52) (hit 5 22))) (hit 3 7)) (splitY (splitY (splitY (splitX (hit 3 62) (hit 3 64)) (hit 1 65)) (splitX (splitX (splitY (hit 6 21) (hit 6 22)) (splitX (hit 7 36) (splitX (splitY (hit 6 20) (hit 6 23)) (splitX (splitX (hit 7 40) (splitY (splitY (hit 6 48) (hit 1 69)) (hit 6 51))) (splitX (splitX (hit 7 41) (splitX (splitY (hit 6 36) (hit 6 37)) (splitY (hit 6 52) (hit 6 54)))) (splitY (hit 6 53) (hit 6 55))))))) (splitY (hit 6 39) (hit 6 38)))) (splitX (splitY (splitX (splitY (hit 7 4) (hit 5 87)) (splitY (hit 11 52) (splitX (hit 7 38) (splitX (hit 7 61) (splitX (splitX (hit 7 42) (hit 5 73)) (splitX (splitX (hit 7 43) (splitX (hit 5 74) (hit 7 44))) (hit 7 45))))))) (splitY (hit 12 32) (splitX (hit 8 37) (splitX (hit 9 32) (splitX (hit 9 33) (splitY (hit 9 54) (splitX (splitX (hit 8 60) (hit 10 20)) (splitX (splitX (hit 8 61) (splitX (hit 10 21) (hit 7 46))) (hit 7 47))))))))) (splitY (splitY (hit 7 7) (hit 7 48)) (splitY (hit 8 24) (hit 8 40)))))) (splitY (hit 4 76) (splitY (splitY (splitY (hit 4 78) (hit 7 10)) (splitX (splitY (hit 6 24) (hit 6 26)) (splitX (splitY (hit 6 25) (hit 6 27)) (splitY (hit 6 57) (splitY (hit 10 8) (splitY (hit 6 84) (hit 6 86))))))) (splitY (splitY (hit 7 9) (splitX (hit 7 49) (splitY (hit 7 66) (hit 6 79)))) (splitY (hit 6 46) (splitX (hit 8 41) (splitX (hit 8 42) (hit 8 43)))))))))) (splitX (splitX (splitX (hit 8 26) (splitX (hit 9 34) (splitX (hit 9 35) (splitY (hit 10 29) (hit 10 31))))) (hit 8 27)) (splitX (hit 7 51) (splitY (hit 8 14) (hit 10 32))))) (splitX (splitX (splitY (splitX (hit 7 5) (hit 11 54)) (splitY (hit 12 34) (splitX (hit 12 58) (splitX (hit 12 55) (hit 5 23))))) (splitY (hit 7 6) (splitY (hit 8 25) (hit 12 59)))) (splitY (hit 7 8) (splitY (hit 11 61) (hit 11 62)))))

private def path2_081 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 3 80) (splitX (hit 5 85) (splitY (hit 2 40) (hit 2 42)))) (splitY (splitX (hit 3 82) (splitX (hit 3 5) (splitY (hit 3 72) (hit 3 74)))) (splitY (splitX (hit 4 77) (splitY (hit 5 0) (hit 5 2))) (splitY (splitY (splitY (splitX (hit 4 79) (hit 11 56)) (hit 1 66)) (splitX (splitY (hit 6 29) (hit 6 30)) (splitX (splitY (hit 6 28) (hit 6 31)) (splitX (hit 7 37) (splitY (splitX (hit 6 56) (splitY (hit 6 49) (hit 1 70))) (splitY (hit 9 52) (splitX (hit 6 59) (splitY (hit 6 85) (hit 6 87))))))))) (splitY (splitX (splitY (hit 7 11) (hit 8 36)) (splitY (hit 11 53) (splitX (hit 7 62) (splitX (hit 7 39) (splitX (splitY (hit 8 67) (hit 7 81)) (splitY (hit 7 73) (hit 7 80))))))) (splitY (hit 12 33) (splitX (hit 8 38) (splitX (hit 9 36) (splitX (hit 9 37) (splitY (hit 9 55) (splitX (hit 7 82) (hit 7 83)))))))))))) (splitX (hit 8 39) (splitX (hit 9 38) (splitX (hit 9 39) (splitX (splitX (hit 9 40) (hit 9 41)) (splitX (splitX (splitY (splitY (hit 10 24) (hit 10 26)) (hit 10 33)) (hit 9 42)) (hit 9 43))))))) (splitY (splitX (hit 11 60) (hit 11 55)) (splitY (hit 12 35) (splitX (hit 11 63) (splitY (hit 11 57) (hit 11 59)))))) (splitY (splitY (splitY (hit 1 72) (splitY (hit 1 74) (splitY (hit 5 61) (splitY (splitY (hit 5 60) (hit 5 93)) (splitY (splitY (hit 5 62) (hit 7 50)) (hit 7 95)))))) (hit 9 44)) (splitY (hit 9 46) (hit 12 12)))) (splitY (splitY (splitY (hit 1 73) (splitY (hit 1 75) (splitY (hit 5 88) (splitY (splitY (hit 5 75) (hit 5 90)) (splitY (splitY (hit 5 89) (hit 7 60)) (hit 5 91)))))) (hit 9 45)) (splitY (hit 9 47) (hit 12 11))))

private def path2_082 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 3 2) (splitX (hit 3 81) (splitY (hit 2 41) (hit 2 43)))) (splitY (splitX (hit 4 80) (splitY (hit 3 73) (splitX (hit 3 83) (hit 3 75)))) (splitY (splitX (hit 4 82) (splitY (hit 5 1) (hit 5 3))) (splitY (splitY (splitY (hit 5 76) (hit 5 78)) (splitX (hit 6 0) (splitX (splitY (hit 6 60) (hit 6 61)) (splitY (splitY (hit 6 68) (hit 1 71)) (splitY (hit 6 70) (hit 7 68)))))) (splitX (splitY (splitY (hit 5 72) (hit 7 54)) (hit 6 1)) (splitY (splitY (hit 8 20) (splitX (splitY (hit 7 64) (hit 7 87)) (splitY (hit 8 65) (hit 7 70)))) (splitY (hit 12 39) (splitX (hit 8 44) (splitX (hit 8 48) (hit 8 45)))))))))) (splitX (hit 11 50) (splitX (hit 12 83) (splitX (hit 7 18) (splitY (splitY (hit 10 25) (hit 10 27)) (hit 10 34)))))) (splitX (splitY (hit 11 51) (hit 12 14)) (splitY (hit 12 36) (splitY (hit 12 60) (hit 12 62))))) (splitY (splitY (splitY (hit 1 76) (splitY (hit 3 9) (splitY (hit 1 78) (splitY (splitY (hit 7 12) (hit 8 0)) (splitY (splitY (hit 7 14) (hit 9 48)) (hit 8 1)))))) (hit 9 50)) (hit 11 43))) (splitY (splitY (splitY (hit 3 8) (splitY (hit 3 10) (splitY (hit 3 11) (splitY (splitY (hit 7 13) (splitX (hit 5 94) (hit 8 4))) (splitY (splitY (hit 7 15) (hit 9 49)) (splitX (hit 6 3) (hit 8 5))))))) (hit 9 51)) (hit 10 70)))

private def path2_083 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 1 77) (splitY (hit 4 87) (splitY (hit 1 79) (splitY (splitY (hit 7 16) (hit 8 2)) (splitY (splitY (hit 7 17) (hit 7 52)) (hit 8 3)))))) (hit 7 19)) (hit 10 71)) (splitY (splitY (splitY (splitX (hit 3 3) (splitY (hit 2 32) (hit 2 34))) (splitY (splitX (hit 4 81) (splitY (hit 3 63) (hit 6 40))) (splitY (splitX (hit 4 83) (splitY (hit 5 12) (hit 5 14))) (splitY (splitY (splitY (hit 5 77) (hit 5 79)) (splitX (hit 6 2) (splitY (splitY (hit 6 69) (hit 6 42)) (splitY (hit 6 71) (hit 7 69))))) (splitY (splitY (hit 7 20) (splitX (hit 7 53) (splitY (hit 8 66) (hit 7 71)))) (splitY (hit 8 28) (splitX (hit 8 49) (splitX (hit 8 52) (hit 8 55))))))))) (splitX (hit 8 51) (splitX (hit 8 53) (hit 8 54)))) (splitY (hit 12 37) (splitY (hit 12 61) (hit 12 63))))) (splitY (splitY (splitY (hit 1 80) (splitY (hit 1 82) (splitY (hit 5 66) (splitY (splitY (hit 5 67) (hit 6 4)) (splitY (splitY (hit 7 56) (hit 6 6)) (hit 9 56)))))) (hit 7 58)) (hit 9 58))) (splitY (splitY (splitY (hit 1 81) (splitY (hit 1 83) (splitY (hit 4 88) (splitY (splitY (hit 4 89) (splitY (hit 4 90) (hit 4 91))) (splitY (splitY (hit 7 57) (splitY (hit 7 65) (hit 7 67))) (splitX (hit 9 57) (hit 8 8))))))) (hit 7 59)) (splitX (hit 9 59) (hit 8 9))))

private def path2_084 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 3 13) (splitX (hit 3 12) (splitY (hit 2 33) (hit 2 35)))) (splitY (splitX (hit 3 14) (splitX (hit 3 15) (splitY (hit 6 44) (hit 6 41)))) (splitY (splitX (hit 5 64) (splitY (hit 5 13) (hit 5 15))) (splitY (splitY (splitY (hit 5 80) (hit 5 82)) (splitX (hit 6 5) (splitX (hit 5 95) (splitY (splitY (hit 6 45) (hit 6 43)) (splitY (hit 6 72) (hit 6 74)))))) (splitY (splitY (hit 7 21) (splitX (hit 6 7) (splitX (hit 7 55) (splitY (hit 7 74) (hit 7 75))))) (splitX (hit 8 11) (splitX (hit 9 60) (splitY (hit 8 32) (splitX (hit 8 50) (hit 8 46)))))))))) (splitX (hit 8 69) (splitX (hit 9 61) (hit 8 33)))) (splitX (hit 8 10) (splitY (hit 11 67) (splitY (hit 11 65) (hit 12 64))))) (splitY (splitY (splitY (hit 3 16) (splitY (hit 3 17) (splitY (hit 3 18) (splitY (hit 3 19) (splitY (hit 6 91) (hit 8 12)))))) (hit 10 72)) (hit 10 73))) (splitY (splitY (splitY (hit 1 84) (splitY (hit 1 85) (splitY (hit 1 86) (splitY (splitY (hit 1 87) (hit 6 8)) (splitY (hit 10 79) (hit 6 11)))))) (hit 10 76)) (hit 5 34)))

private def path2_085 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 2 36) (hit 2 37)) (splitY (hit 2 39) (hit 3 68))) (splitY (splitY (splitY (hit 3 70) (hit 2 46)) (splitY (hit 3 84) (hit 3 86))) (splitY (splitY (splitY (hit 5 8) (hit 5 9)) (splitY (hit 5 17) (hit 5 19))) (splitX (splitX (splitX (splitY (hit 5 44) (splitY (hit 5 46) (hit 9 62))) (splitY (splitY (splitY (hit 5 81) (hit 5 83)) (splitX (hit 8 6) (splitX (hit 8 7) (splitY (hit 5 70) (splitY (hit 6 73) (hit 6 75)))))) (splitY (splitY (hit 8 68) (splitY (hit 7 84) (hit 7 85))) (splitY (hit 7 86) (splitY (hit 8 71) (hit 10 22)))))) (hit 5 28)) (splitX (hit 5 29) (hit 8 81)))))) (splitX (splitX (splitX (hit 9 63) (hit 8 70)) (hit 9 64)) (hit 9 65))) (splitX (splitX (splitX (hit 10 74) (splitX (hit 10 75) (splitY (hit 12 13) (hit 12 15)))) (hit 9 66)) (hit 9 67)))

private def path2_086 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 2 48) (hit 2 38)) (splitY (hit 2 49) (hit 3 69))) (splitY (splitY (splitY (hit 3 71) (hit 2 47)) (splitY (hit 3 85) (hit 3 87))) (splitX (splitX (splitY (splitY (hit 2 72) (hit 5 10)) (splitX (splitY (hit 6 94) (hit 5 43)) (splitX (splitY (hit 5 45) (splitY (hit 5 47) (hit 10 68))) (splitY (splitY (hit 5 68) (splitY (hit 5 71) (hit 7 88))) (splitY (splitY (hit 7 22) (hit 7 23)) (splitY (hit 8 56) (hit 8 47))))))) (splitY (hit 5 32) (hit 5 33))) (splitY (hit 5 65) (splitX (hit 5 30) (hit 5 31)))))) (splitX (splitX (splitX (hit 10 77) (hit 10 78)) (hit 10 80)) (hit 10 81))) (splitX (splitX (splitY (hit 11 64) (splitY (hit 11 66) (hit 12 65))) (hit 10 82)) (hit 10 83)))

private def path2_087 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 2 50) (hit 2 55)) (splitY (hit 2 51) (hit 2 52))) (splitY (splitX (splitX (splitY (hit 3 76) (hit 3 78)) (hit 7 90)) (hit 4 85)) (splitY (splitY (hit 2 53) (splitY (hit 1 27) (hit 4 66))) (splitY (splitX (splitX (splitX (hit 6 95) (splitY (hit 6 32) (splitY (hit 6 34) (hit 7 89)))) (hit 5 48)) (hit 5 49)) (splitY (splitX (splitY (hit 5 63) (splitY (hit 8 64) (splitY (hit 6 62) (hit 6 63)))) (hit 5 35)) (splitY (hit 8 57) (splitY (hit 8 13) (splitY (hit 8 58) (hit 8 59))))))))) (splitY (hit 8 15) (hit 10 35))) (splitX (splitX (splitY (hit 12 40) (splitY (hit 12 42) (hit 12 66))) (hit 5 50)) (hit 5 51)))

private def path2_088 : Route :=
  (splitY (splitY (splitY (splitY (hit 2 44) (hit 2 45)) (splitY (splitY (hit 3 77) (hit 3 79)) (splitY (splitY (hit 2 54) (hit 5 11)) (splitY (splitX (splitX (splitY (hit 6 33) (splitY (hit 6 35) (hit 7 91))) (hit 6 92)) (hit 6 93)) (splitY (splitY (hit 5 54) (splitY (hit 7 72) (hit 9 72))) (splitY (hit 9 73) (splitY (hit 9 74) (hit 10 23)))))))) (hit 9 75)) (splitY (hit 12 41) (splitY (hit 12 43) (hit 12 67))))

private def path2_089 : Route :=
  (splitY (splitY (splitY (hit 4 84) (splitY (hit 4 86) (splitY (hit 9 68) (splitX (splitX (splitX (hit 4 93) (splitY (hit 7 24) (splitY (splitY (hit 7 26) (hit 8 16)) (hit 8 18)))) (hit 5 36)) (splitX (hit 5 37) (hit 5 38)))))) (hit 9 70)) (hit 9 71))

private def path2_090 : Route :=
  (splitY (splitY (splitY (hit 3 20) (splitY (hit 3 22) (splitY (hit 9 69) (splitX (splitY (hit 7 25) (splitY (splitY (hit 7 27) (hit 8 17)) (hit 8 19))) (hit 5 39))))) (hit 10 84)) (hit 10 86))

private def path2_091 : Route :=
  (splitY (splitY (splitY (hit 3 21) (splitY (hit 3 23) (splitY (hit 5 52) (splitY (hit 5 53) (splitY (splitY (hit 5 55) (hit 3 4)) (hit 10 69)))))) (hit 10 85)) (hit 10 87))

private def path2_092 : Route :=
  (splitY (splitY (splitY (hit 1 88) (splitY (hit 1 90) (splitX (splitX (splitX (hit 4 8) (splitX (hit 4 12) (hit 4 13))) (hit 4 9)) (hit 4 10)))) (hit 10 88)) (hit 10 90))

private def path2_093 : Route :=
  (splitY (splitY (splitY (hit 1 89) (splitY (hit 1 91) (splitX (splitX (splitX (hit 4 11) (hit 4 14)) (hit 4 16)) (hit 4 17)))) (hit 10 89)) (hit 10 91))

private def path2_094 : Route :=
  (splitY (splitY (splitY (hit 3 24) (splitY (hit 3 26) (splitX (splitX (hit 4 15) (hit 4 18)) (hit 4 19)))) (hit 9 76)) (hit 8 29))

private def path2_095 : Route :=
  (splitY (splitY (splitY (hit 3 25) (splitY (hit 3 27) (splitX (splitX (hit 4 20) (hit 4 24)) (hit 4 25)))) (hit 9 77)) (hit 8 30))

private def path2_096 : Route :=
  (splitY (splitY (splitY (hit 1 92) (splitY (hit 1 94) (splitX (splitX (hit 4 21) (hit 4 26)) (hit 4 27)))) (hit 9 78)) (hit 8 31))

private def path2_097 : Route :=
  (splitY (splitY (splitY (hit 1 93) (splitY (hit 1 95) (splitX (splitX (hit 4 22) (hit 4 23)) (hit 4 28)))) (hit 9 79)) (hit 3 34))

private def path2_098 : Route :=
  (splitY (splitY (splitY (hit 3 28) (splitY (hit 3 30) (splitX (hit 4 32) (hit 4 29)))) (hit 9 80)) (hit 9 82))

private def path2_099 : Route :=
  (splitY (splitY (splitY (hit 3 29) (splitY (hit 3 31) (splitX (hit 4 33) (hit 4 30)))) (hit 9 81)) (hit 9 83))

private def path2_100 : Route :=
  (splitY (splitY (splitY (hit 2 0) (splitY (hit 2 2) (splitX (hit 4 34) (hit 4 31)))) (hit 10 92)) (hit 10 94))

private def path2_101 : Route :=
  (splitY (splitY (splitY (hit 2 1) (splitY (hit 2 3) (splitX (hit 4 35) (hit 11 0)))) (hit 10 93)) (hit 10 95))

private def path2_102 : Route :=
  (splitY (splitY (splitY (hit 3 33) (splitX (splitY (hit 4 36) (hit 4 38)) (hit 10 60))) (hit 3 32)) (hit 3 35))

private def path2_103 : Route :=
  (splitY (splitY (splitY (hit 2 7) (splitX (splitY (hit 4 37) (hit 4 39)) (hit 10 61))) (hit 2 5)) (hit 11 2))

private def path2_104 : Route :=
  (splitY (splitY (splitY (hit 2 4) (splitX (splitY (hit 3 37) (hit 3 36)) (hit 10 62))) (hit 2 6)) (hit 11 3))

private def path2_105 : Route :=
  (splitY (splitY (splitY (hit 9 84) (splitX (splitY (hit 3 38) (hit 3 39)) (hit 2 73))) (hit 9 85)) (hit 9 87))

private def path2_106 : Route :=
  (splitY (splitY (splitY (hit 9 88) (splitX (splitY (hit 4 40) (hit 4 42)) (hit 2 74))) (hit 9 86)) (hit 9 90))

private def path2_107 : Route :=
  (splitY (splitY (splitY (hit 9 89) (splitX (splitY (hit 4 41) (hit 4 43)) (hit 2 75))) (hit 11 5)) (hit 9 91))

private def path2_108 : Route :=
  (splitY (splitY (splitY (hit 2 8) (splitY (hit 2 10) (hit 11 1))) (hit 11 6)) (hit 11 7))

private def path2_109 : Route :=
  (splitY (splitY (splitY (hit 2 9) (splitY (hit 2 11) (hit 4 44))) (hit 4 47)) (hit 11 11))

private def path2_110 : Route :=
  (splitY (splitY (splitY (hit 3 40) (splitY (hit 3 42) (hit 4 45))) (hit 4 46)) (hit 11 8))

private def path2_111 : Route :=
  (splitY (splitY (splitY (hit 3 41) (splitY (hit 3 43) (hit 9 92))) (hit 9 94)) (hit 11 9))

private def path2_112 : Route :=
  (splitY (splitY (splitY (hit 2 12) (splitY (hit 2 14) (hit 9 93))) (hit 9 95)) (hit 11 10))

private def path2_113 : Route :=
  (splitY (splitY (splitY (hit 2 13) (splitY (hit 2 15) (hit 4 49))) (hit 4 48)) (hit 11 12))

private def path2_114 : Route :=
  (splitY (splitY (splitY (hit 3 44) (splitY (hit 3 46) (hit 4 50))) (hit 4 51)) (hit 11 13))

private def path2_115 : Route :=
  (splitY (splitY (splitY (hit 3 45) (splitY (hit 3 47) (hit 10 0))) (hit 10 2)) (hit 11 14))

private def path2_116 : Route :=
  (splitY (splitY (splitY (hit 2 16) (splitY (hit 2 18) (hit 10 1))) (hit 10 3)) (hit 11 15))

private def path2_117 : Route :=
  (splitY (splitY (splitY (hit 2 17) (splitY (hit 2 19) (hit 10 10))) (hit 11 4)) (hit 11 17))

private def path2_118 : Route :=
  (splitY (splitY (splitY (hit 3 48) (splitY (hit 3 50) (hit 4 53))) (hit 4 54)) (hit 11 18))

private def path2_119 : Route :=
  (splitY (splitY (splitY (hit 3 49) (splitY (hit 3 51) (hit 10 4))) (hit 10 6)) (hit 11 19))

private def path2_120 : Route :=
  (splitY (splitY (splitY (hit 2 20) (splitY (hit 2 22) (hit 10 5))) (hit 10 7)) (splitY (hit 11 69) (hit 11 68)))

private def path2_121 : Route :=
  (splitY (splitY (splitY (hit 2 21) (splitY (hit 2 23) (hit 4 52))) (hit 4 55)) (splitY (hit 11 70) (splitY (hit 11 71) (hit 12 68))))

private def path2_122 : Route :=
  (splitY (splitY (splitY (hit 3 52) (splitX (splitY (hit 4 56) (hit 4 58)) (hit 2 76))) (hit 3 54)) (splitY (hit 12 44) (splitY (splitX (hit 12 38) (hit 2 77)) (splitY (hit 12 47) (splitX (hit 2 78) (hit 2 79))))))

private def path2_123 : Route :=
  (splitY (splitY (splitY (hit 3 53) (splitX (splitY (hit 4 57) (hit 4 59)) (hit 11 16))) (hit 3 55)) (splitY (hit 12 45) (splitY (hit 12 46) (splitX (hit 12 69) (hit 12 70)))))

private def path2_124 : Route :=
  (splitY (splitY (splitY (hit 2 24) (splitX (splitY (hit 10 11) (hit 10 9)) (hit 13 6))) (hit 2 25)) (hit 2 27))

private def path2_125 : Route :=
  (splitY (splitY (splitX (splitX (splitY (hit 2 28) (hit 2 30)) (hit 11 24)) (hit 10 12)) (hit 2 26)) (hit 11 20))

private def path2_126 : Route :=
  (splitY (splitY (splitY (hit 3 56) (splitY (hit 3 58) (hit 2 82))) (hit 2 80)) (hit 11 21))

private def path2_127 : Route :=
  (splitY (splitY (splitY (hit 3 57) (splitY (hit 3 59) (hit 2 83))) (hit 2 81)) (hit 11 22))

private def path2_128 : Route :=
  (splitY (splitY (splitY (hit 2 29) (hit 2 31)) (hit 1 29)) (hit 11 23))

private def path2_129 : Route :=
  (splitY (splitY (hit 11 25) (hit 11 26)) (hit 11 27))

private def path2_130 : Route :=
  (hit 0 68)

private def path2_131 : Route :=
  (hit 0 69)

private def path2_132 : Route :=
  (hit 0 70)

private def path2_133 : Route :=
  (hit 0 71)

private def path2_134 : Route :=
  (hit 0 72)

private def path2_135 : Route :=
  (hit 0 73)

private def path2_136 : Route :=
  (hit 0 74)

private def path2_137 : Route :=
  (hit 0 75)

private def path2_138 : Route :=
  (hit 0 76)

private def path2_139 : Route :=
  (hit 0 77)

private def path2_140 : Route :=
  (hit 0 78)

private def path2_141 : Route :=
  (hit 0 79)

private def path2_142 : Route :=
  (hit 0 80)

private def path2_143 : Route :=
  (hit 0 81)

private def path2_144 : Route :=
  (hit 0 82)

private def path2_145 : Route :=
  (hit 0 83)

private def path2_146 : Route :=
  (hit 0 84)

private def path2_147 : Route :=
  (hit 0 85)

private def path2_148 : Route :=
  (hit 0 86)

private def path2_149 : Route :=
  (hit 0 87)

private def path2_150 : Route :=
  (hit 0 88)

private def path2_151 : Route :=
  (hit 0 89)

private def path2_152 : Route :=
  (hit 0 90)

private def path2_153 : Route :=
  (hit 0 91)

private def path2_154 : Route :=
  (hit 0 92)

private def path2_155 : Route :=
  (hit 0 93)

private def path2_156 : Route :=
  (hit 0 94)

private def path2_157 : Route :=
  (hit 0 95)

def paths2 (h : ℕ) : Route :=
  [path2_000, path2_001, path2_002, path2_003, path2_004, path2_005, path2_006, path2_007, path2_008, path2_009, path2_010, path2_011, path2_012, path2_013, path2_014, path2_015, path2_016, path2_017, path2_018, path2_019, path2_020, path2_021, path2_022, path2_023, path2_024, path2_025, path2_026, path2_027, path2_028, path2_029, path2_030, path2_031, path2_032, path2_033, path2_034, path2_035, path2_036, path2_037, path2_038, path2_039, path2_040, path2_041, path2_042, path2_043, path2_044, path2_045, path2_046, path2_047, path2_048, path2_049, path2_050, path2_051, path2_052, path2_053, path2_054, path2_055, path2_056, path2_057, path2_058, path2_059, path2_060, path2_061, path2_062, path2_063, path2_064, path2_065, path2_066, path2_067, path2_068, path2_069, path2_070, path2_071, path2_072, path2_073, path2_074, path2_075, path2_076, path2_077, path2_078, path2_079, path2_080, path2_081, path2_082, path2_083, path2_084, path2_085, path2_086, path2_087, path2_088, path2_089, path2_090, path2_091, path2_092, path2_093, path2_094, path2_095, path2_096, path2_097, path2_098, path2_099, path2_100, path2_101, path2_102, path2_103, path2_104, path2_105, path2_106, path2_107, path2_108, path2_109, path2_110, path2_111, path2_112, path2_113, path2_114, path2_115, path2_116, path2_117, path2_118, path2_119, path2_120, path2_121, path2_122, path2_123, path2_124, path2_125, path2_126, path2_127, path2_128, path2_129, path2_130, path2_131, path2_132, path2_133, path2_134, path2_135, path2_136, path2_137, path2_138, path2_139, path2_140, path2_141, path2_142, path2_143, path2_144, path2_145, path2_146, path2_147, path2_148, path2_149, path2_150, path2_151, path2_152, path2_153, path2_154, path2_155, path2_156, path2_157].getD h (hit 0 0)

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
#print axioms EdenPrice.certified_of_plan2
