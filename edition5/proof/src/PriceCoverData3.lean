import PricePlan3
import PriceRoute01

namespace EdenPrice.Cover01
open Route
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 180000000

def groups3 : Groups := [group3_00, group3_01, group3_02, group3_03, group3_04, group3_05, group3_06, group3_07, group3_08, group3_09, group3_10, group3_11, group3_12, group3_13, group3_14, group3_15, group3_16]

private theorem flatten3 (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 w11 w12 w13 w14 w15 w16 : List Row) :
    ([w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16] : Groups).flatten =
      w0 ++ w1 ++ w2 ++ w3 ++ w4 ++ w5 ++ w6 ++ w7 ++ w8 ++ w9 ++ w10 ++ w11 ++ w12 ++ w13 ++ w14 ++ w15 ++ w16 := by simp

theorem groups3_eq : groups3.flatten = plan3 :=
  flatten3 group3_00 group3_01 group3_02 group3_03 group3_04 group3_05 group3_06 group3_07 group3_08 group3_09 group3_10 group3_11 group3_12 group3_13 group3_14 group3_15 group3_16

private def path3_000 : Route :=
  (splitY (splitY (hit 0 28) (hit 0 31)) (hit 12 49))

private def path3_001 : Route :=
  (splitY (splitY (hit 10 0) (hit 10 1)) (hit 10 2))

private def path3_002 : Route :=
  (splitY (splitY (hit 12 52) (hit 0 36)) (hit 12 54))

private def path3_003 : Route :=
  (splitY (splitY (hit 12 53) (hit 0 37)) (hit 12 55))

private def path3_004 : Route :=
  (splitY (splitY (hit 0 32) (hit 0 33)) (hit 14 68))

private def path3_005 : Route :=
  (splitY (splitY (hit 0 38) (hit 0 39)) (hit 14 69))

private def path3_006 : Route :=
  (splitY (splitY (hit 10 6) (hit 10 4)) (hit 12 56))

private def path3_007 : Route :=
  (splitY (splitY (hit 10 7) (hit 10 5)) (hit 12 57))

private def path3_008 : Route :=
  (splitY (splitY (hit 0 34) (hit 0 35)) (hit 12 58))

private def path3_009 : Route :=
  (splitY (splitY (hit 10 8) (hit 10 9)) (hit 12 59))

private def path3_010 : Route :=
  (splitY (splitY (hit 0 46) (hit 0 44)) (hit 12 60))

private def path3_011 : Route :=
  (splitY (splitY (hit 0 47) (hit 0 45)) (hit 12 61))

private def path3_012 : Route :=
  (splitY (splitY (hit 0 40) (hit 0 41)) (hit 12 62))

private def path3_013 : Route :=
  (splitY (splitY (hit 10 10) (hit 10 11)) (hit 12 63))

private def path3_014 : Route :=
  (splitY (splitY (hit 10 14) (hit 10 12)) (hit 12 64))

private def path3_015 : Route :=
  (splitY (splitY (hit 10 15) (hit 10 13)) (hit 12 65))

private def path3_016 : Route :=
  (splitY (splitY (hit 0 42) (hit 0 43)) (hit 12 66))

private def path3_017 : Route :=
  (splitY (splitY (hit 10 16) (hit 10 17)) (hit 12 67))

private def path3_018 : Route :=
  (splitY (splitY (hit 0 54) (hit 0 52)) (hit 12 68))

private def path3_019 : Route :=
  (splitY (splitY (hit 0 55) (hit 0 53)) (hit 12 69))

private def path3_020 : Route :=
  (splitY (splitY (hit 0 48) (hit 0 49)) (hit 12 70))

private def path3_021 : Route :=
  (splitY (splitY (hit 10 18) (hit 10 19)) (hit 12 71))

private def path3_022 : Route :=
  (splitY (splitY (hit 10 22) (hit 10 20)) (hit 12 72))

private def path3_023 : Route :=
  (splitY (splitY (hit 10 23) (hit 10 21)) (hit 12 73))

private def path3_024 : Route :=
  (splitY (splitY (hit 0 50) (hit 0 51)) (hit 12 74))

private def path3_025 : Route :=
  (splitY (splitY (hit 10 24) (hit 10 25)) (hit 12 75))

private def path3_026 : Route :=
  (splitY (splitY (hit 10 28) (hit 0 60)) (hit 10 30))

private def path3_027 : Route :=
  (splitY (splitY (hit 10 29) (hit 0 61)) (hit 10 31))

private def path3_028 : Route :=
  (splitY (splitY (hit 0 56) (hit 0 57)) (hit 12 80))

private def path3_029 : Route :=
  (splitY (splitY (hit 10 26) (hit 10 27)) (hit 12 81))

private def path3_030 : Route :=
  (splitY (splitY (hit 12 76) (hit 0 62)) (hit 12 78))

private def path3_031 : Route :=
  (splitY (splitY (hit 12 77) (hit 0 63)) (hit 12 79))

private def path3_032 : Route :=
  (splitY (splitY (hit 0 58) (hit 0 59)) (hit 12 82))

private def path3_033 : Route :=
  (splitY (splitY (hit 10 32) (hit 10 33)) (hit 12 83))

private def path3_034 : Route :=
  (splitY (splitY (hit 10 36) (hit 0 68)) (hit 10 38))

private def path3_035 : Route :=
  (splitY (splitY (hit 10 37) (hit 0 69)) (hit 10 39))

private def path3_036 : Route :=
  (splitY (splitY (hit 0 64) (hit 0 65)) (hit 12 88))

private def path3_037 : Route :=
  (splitY (splitY (hit 10 34) (hit 10 35)) (hit 12 89))

private def path3_038 : Route :=
  (splitY (splitY (hit 12 84) (hit 0 70)) (hit 12 86))

private def path3_039 : Route :=
  (splitY (splitY (hit 12 85) (hit 0 71)) (hit 12 87))

private def path3_040 : Route :=
  (splitY (splitY (hit 0 66) (hit 0 67)) (hit 12 90))

private def path3_041 : Route :=
  (splitY (splitY (hit 10 40) (hit 10 41)) (hit 12 91))

private def path3_042 : Route :=
  (splitY (splitY (hit 10 44) (hit 0 76)) (hit 10 46))

private def path3_043 : Route :=
  (splitY (splitY (hit 10 45) (hit 0 77)) (hit 10 47))

private def path3_044 : Route :=
  (splitY (splitY (hit 0 72) (hit 0 73)) (hit 13 0))

private def path3_045 : Route :=
  (splitY (splitY (hit 10 42) (hit 10 43)) (hit 13 1))

private def path3_046 : Route :=
  (splitY (splitY (hit 12 92) (hit 0 78)) (hit 12 94))

private def path3_047 : Route :=
  (splitY (splitY (hit 12 93) (hit 0 79)) (hit 12 95))

private def path3_048 : Route :=
  (splitY (splitY (hit 0 74) (hit 0 75)) (hit 13 2))

private def path3_049 : Route :=
  (splitY (splitY (hit 10 48) (hit 10 49)) (hit 13 3))

private def path3_050 : Route :=
  (splitY (splitY (hit 10 52) (hit 0 84)) (hit 10 54))

private def path3_051 : Route :=
  (splitY (splitY (hit 10 53) (hit 0 85)) (hit 10 55))

private def path3_052 : Route :=
  (splitY (splitY (hit 0 80) (hit 0 81)) (hit 13 8))

private def path3_053 : Route :=
  (splitY (splitY (hit 10 50) (hit 10 51)) (hit 13 9))

private def path3_054 : Route :=
  (splitY (splitY (hit 13 4) (hit 0 86)) (hit 13 6))

private def path3_055 : Route :=
  (splitY (splitY (hit 13 5) (hit 0 87)) (hit 13 7))

private def path3_056 : Route :=
  (splitY (splitY (hit 0 82) (hit 0 83)) (hit 13 10))

private def path3_057 : Route :=
  (splitY (splitY (hit 10 56) (hit 10 57)) (hit 13 11))

private def path3_058 : Route :=
  (splitY (splitY (hit 10 60) (hit 0 92)) (hit 10 62))

private def path3_059 : Route :=
  (splitY (splitY (hit 10 61) (hit 0 93)) (hit 10 63))

private def path3_060 : Route :=
  (splitY (splitY (hit 0 88) (hit 0 89)) (hit 13 16))

private def path3_061 : Route :=
  (splitY (splitY (hit 10 58) (hit 10 59)) (hit 13 17))

private def path3_062 : Route :=
  (splitY (splitY (hit 13 12) (hit 0 94)) (hit 13 14))

private def path3_063 : Route :=
  (splitY (splitY (hit 13 13) (hit 0 95)) (hit 13 15))

private def path3_064 : Route :=
  (splitY (splitY (hit 0 90) (hit 0 91)) (hit 13 18))

private def path3_065 : Route :=
  (splitY (splitY (hit 10 64) (hit 10 66)) (hit 13 19))

private def path3_066 : Route :=
  (splitY (splitY (hit 10 65) (hit 10 67)) (hit 10 70))

private def path3_067 : Route :=
  (splitY (splitY (hit 10 68) (hit 10 69)) (hit 10 71))

private def path3_068 : Route :=
  (splitY (splitY (splitX (hit 1 0) (hit 1 1)) (hit 13 20)) (hit 13 22))

private def path3_069 : Route :=
  (splitY (splitY (splitY (hit 1 28) (splitX (hit 2 68) (hit 2 69))) (hit 13 21)) (hit 13 23))

private def path3_070 : Route :=
  (splitX (splitX (splitY (splitY (splitY (hit 1 29) (hit 1 30)) (hit 1 31)) (hit 10 73)) (splitY (splitY (splitY (hit 1 32) (hit 10 72)) (hit 1 34)) (hit 10 74))) (splitY (splitY (splitY (hit 13 24) (splitX (hit 2 70) (hit 2 71))) (hit 13 26)) (hit 13 27)))

private def path3_071 : Route :=
  (splitX (splitX (splitX (splitY (splitX (splitY (splitY (hit 1 33) (splitY (hit 4 16) (hit 4 18))) (hit 1 35)) (splitY (splitY (hit 13 25) (splitX (splitY (hit 4 17) (hit 4 19)) (hit 2 72))) (hit 1 37))) (hit 10 75)) (splitX (splitY (splitY (splitX (splitY (hit 2 62) (splitY (hit 3 84) (hit 3 4))) (splitY (hit 2 63) (splitY (hit 3 6) (hit 3 5)))) (hit 13 28)) (hit 13 29)) (splitY (splitY (splitY (hit 1 36) (splitX (splitY (hit 3 7) (splitX (hit 4 84) (hit 4 85))) (splitX (splitY (hit 4 20) (hit 4 22)) (splitY (hit 4 21) (hit 4 23))))) (hit 1 38)) (hit 1 39)))) (splitY (splitY (splitY (hit 1 40) (splitY (hit 3 8) (hit 3 10))) (hit 10 80)) (splitY (hit 10 82) (hit 14 14)))) (splitY (splitY (splitY (hit 1 41) (splitX (hit 2 73) (hit 2 74))) (hit 1 43)) (hit 13 32)))

private def path3_072 : Route :=
  (splitX (splitX (splitX (splitX (splitY (splitY (hit 1 4) (hit 1 6)) (splitY (hit 10 83) (splitY (hit 15 20) (hit 15 21)))) (splitY (splitY (hit 1 5) (hit 1 7)) (splitX (hit 13 33) (hit 13 34)))) (splitX (splitY (splitY (hit 12 24) (hit 12 25)) (splitY (hit 12 26) (hit 12 27))) (splitY (splitY (splitX (hit 1 2) (hit 1 3)) (hit 14 84)) (splitY (hit 14 86) (hit 14 87))))) (splitY (splitY (hit 1 8) (hit 1 10)) (hit 13 35))) (splitY (splitY (hit 1 9) (hit 1 11)) (hit 13 36)))

private def path3_073 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 10 84) (hit 10 81)) (hit 13 37)) (splitY (splitY (hit 10 88) (hit 10 89)) (splitX (hit 13 30) (hit 13 31)))) (splitY (splitY (hit 1 12) (hit 1 14)) (hit 13 38))) (splitY (splitY (splitX (hit 10 86) (hit 10 87)) (hit 10 92)) (hit 13 39)))

private def path3_074 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 1 13) (hit 1 15)) (splitY (hit 10 94) (hit 14 15))) (splitX (splitY (splitY (hit 10 85) (hit 14 16)) (splitY (hit 14 18) (splitX (hit 15 48) (hit 15 49)))) (splitY (splitY (splitX (hit 1 16) (hit 13 40)) (hit 14 85)) (splitX (hit 1 17) (hit 13 43))))) (splitY (splitY (hit 1 20) (hit 11 2)) (hit 11 0))) (splitY (splitY (splitX (hit 1 21) (hit 1 22)) (hit 11 3)) (hit 11 1)))

private def path3_075 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 1 23) (hit 10 93)) (hit 13 44)) (splitX (splitY (splitY (splitY (hit 10 77) (hit 2 76)) (hit 2 78)) (splitY (hit 1 19) (splitX (splitY (hit 15 24) (hit 15 26)) (splitY (hit 15 25) (hit 15 27))))) (splitX (splitX (splitY (splitY (splitY (hit 10 76) (hit 2 75)) (hit 14 17)) (splitY (hit 14 19) (splitY (hit 15 30) (splitX (hit 15 56) (hit 15 80))))) (splitY (splitY (splitY (hit 1 44) (hit 2 77)) (hit 2 79)) (splitY (hit 14 20) (splitY (hit 14 22) (splitX (hit 15 58) (hit 15 59)))))) (splitY (splitY (hit 13 41) (hit 10 90)) (splitY (hit 10 91) (splitY (hit 15 28) (hit 15 22))))))) (splitY (splitY (splitY (hit 10 78) (hit 11 4)) (hit 11 6)) (hit 13 45))) (splitY (splitY (splitX (hit 13 42) (hit 1 24)) (hit 1 18)) (hit 13 46)))

private def path3_076 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 10 79) (hit 11 5)) (hit 11 7)) (hit 13 48)) (splitX (splitY (splitY (splitY (hit 1 45) (hit 1 47)) (hit 11 8)) (hit 13 47)) (splitX (splitY (splitY (splitY (hit 1 46) (splitY (hit 4 24) (hit 4 26))) (hit 11 9)) (splitY (hit 10 95) (splitY (hit 15 61) (splitX (hit 15 57) (hit 15 60))))) (splitX (splitX (splitY (splitY (splitY (hit 1 48) (splitY (hit 4 25) (hit 4 27))) (hit 11 10)) (splitX (splitY (hit 14 21) (splitY (hit 14 23) (hit 15 64))) (splitY (hit 14 88) (splitY (hit 15 31) (hit 15 65))))) (splitY (splitY (splitY (hit 2 80) (hit 2 82)) (hit 2 89)) (splitY (hit 14 89) (hit 14 90)))) (splitX (splitY (splitY (splitY (hit 2 81) (hit 2 83)) (splitX (hit 11 11) (hit 14 24))) (splitX (splitY (splitY (hit 14 64) (splitY (hit 14 66) (hit 14 80))) (splitY (hit 14 82) (hit 15 66))) (splitY (hit 14 26) (hit 14 91)))) (splitX (splitY (splitY (splitY (hit 1 49) (hit 1 50)) (hit 2 90)) (splitY (splitY (hit 14 65) (splitY (hit 14 67) (hit 14 81))) (splitY (hit 14 83) (hit 15 67)))) (splitY (splitY (splitY (hit 1 42) (hit 1 51)) (hit 14 25)) (splitY (hit 14 27) (hit 14 92))))))))) (splitY (splitY (splitY (hit 1 52) (hit 2 85)) (hit 1 54)) (hit 13 49))) (splitY (splitY (splitY (hit 1 53) (splitX (hit 2 86) (hit 2 87))) (hit 1 55)) (hit 13 50)))

private def path3_077 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 11 17) (hit 14 34)) (hit 14 35)) (hit 13 51)) (splitX (splitY (splitY (splitY (hit 2 88) (hit 11 12)) (hit 2 91)) (hit 11 18)) (splitY (splitY (splitY (splitY (hit 2 54) (hit 2 55)) (splitX (hit 11 13) (splitX (splitY (hit 3 9) (hit 3 11)) (splitY (hit 3 16) (splitX (hit 4 28) (splitX (hit 11 20) (hit 4 29))))))) (splitX (hit 11 15) (splitX (splitX (hit 11 25) (hit 4 30)) (splitX (hit 4 31) (hit 11 26))))) (splitX (splitY (hit 11 14) (hit 14 93)) (splitY (splitX (splitX (hit 11 24) (hit 3 18)) (splitY (hit 14 78) (hit 14 79))) (splitY (hit 15 62) (hit 15 63))))))) (splitY (splitY (splitY (hit 1 56) (splitY (hit 1 57) (hit 14 28))) (splitY (hit 4 32) (hit 4 33))) (splitY (hit 14 29) (splitY (hit 15 33) (hit 15 54))))) (splitY (splitY (splitY (hit 3 13) (splitY (hit 3 15) (splitX (hit 12 42) (hit 1 26)))) (splitX (splitY (hit 12 40) (hit 12 43)) (splitX (splitY (hit 12 41) (splitY (hit 9 82) (hit 12 48))) (splitY (splitX (hit 12 28) (hit 12 29)) (splitY (hit 9 83) (hit 15 32)))))) (splitX (splitY (splitY (hit 14 76) (hit 14 77)) (splitY (hit 15 34) (hit 15 55))) (splitX (splitY (splitY (hit 12 50) (hit 10 3)) (splitY (hit 12 51) (hit 15 68))) (splitY (splitX (splitY (splitY (hit 12 30) (hit 14 74)) (splitY (hit 14 72) (hit 15 52))) (splitY (splitY (hit 12 31) (hit 14 75)) (splitY (hit 14 73) (hit 15 53)))) (splitY (hit 15 35) (splitX (hit 15 69) (hit 15 70))))))))

private def path3_078 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 1 58) (splitY (hit 1 25) (hit 1 27))) (hit 14 32)) (splitY (hit 14 33) (hit 14 94))) (splitX (splitY (splitY (splitY (hit 11 16) (splitY (hit 11 22) (hit 11 23))) (hit 11 21)) (hit 11 19)) (splitY (splitY (splitY (hit 3 12) (splitY (hit 3 17) (splitX (hit 4 36) (splitY (hit 3 78) (splitX (splitX (hit 5 56) (hit 5 57)) (splitX (hit 5 58) (hit 5 59))))))) (splitX (hit 11 36) (splitX (hit 11 27) (splitY (hit 9 81) (hit 12 34))))) (splitY (hit 3 19) (hit 14 95))))) (splitY (splitY (splitY (hit 1 62) (splitY (hit 1 60) (hit 4 37))) (hit 13 52)) (hit 13 54))) (splitY (splitY (splitY (hit 1 63) (splitY (hit 1 61) (splitX (hit 4 38) (hit 4 39)))) (hit 13 53)) (hit 13 55)))

private def path3_079 : Route :=
  (splitX (splitX (splitY (splitX (splitY (splitY (hit 1 59) (splitY (hit 3 25) (splitY (hit 3 26) (hit 11 28)))) (hit 11 30)) (splitY (splitY (hit 3 14) (splitY (splitY (hit 3 80) (hit 3 82)) (splitY (splitY (hit 5 44) (hit 5 52)) (splitX (splitY (hit 5 78) (hit 7 66)) (splitX (splitY (hit 5 79) (hit 7 67)) (splitY (splitY (hit 9 40) (splitX (splitX (hit 6 45) (hit 6 48)) (splitX (splitX (hit 6 46) (hit 6 49)) (splitX (hit 6 47) (hit 6 50))))) (splitY (splitY (hit 7 92) (splitX (hit 5 21) (splitX (hit 8 16) (hit 8 17)))) (hit 9 41)))))))) (hit 5 53))) (splitY (hit 14 30) (splitX (hit 11 29) (hit 5 54)))) (splitY (splitY (splitY (hit 1 64) (splitY (hit 3 20) (splitY (hit 3 22) (hit 11 32)))) (hit 11 34)) (splitY (hit 15 0) (hit 15 2)))) (splitY (splitY (splitY (hit 1 65) (splitY (hit 3 21) (splitY (hit 3 23) (hit 11 33)))) (hit 11 35)) (splitY (hit 15 1) (hit 15 3))))

private def path3_080 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 1 68) (splitX (hit 1 66) (hit 1 67))) (splitY (splitX (hit 4 90) (splitY (hit 3 81) (hit 3 83))) (splitY (splitY (hit 5 45) (splitY (hit 5 47) (hit 5 46))) (splitX (splitY (hit 12 3) (hit 7 69)) (splitX (splitY (hit 5 82) (splitY (hit 5 80) (hit 9 42))) (splitX (splitY (hit 5 83) (splitY (hit 5 81) (hit 9 43))) (splitY (splitY (splitY (hit 14 36) (hit 14 37)) (splitY (splitY (hit 6 92) (splitX (hit 7 4) (splitX (splitX (hit 7 20) (hit 7 5)) (hit 7 21)))) (splitX (hit 7 6) (splitX (splitX (hit 7 22) (hit 7 7)) (hit 7 23))))) (splitY (splitY (hit 7 93) (splitX (splitX (hit 8 18) (splitX (hit 8 20) (hit 8 21))) (splitX (splitX (hit 8 19) (splitX (hit 8 24) (splitX (splitX (splitY (hit 6 88) (hit 8 76)) (hit 8 22)) (hit 8 25)))) (splitX (hit 8 26) (hit 8 23))))) (splitY (hit 7 94) (splitY (hit 8 15) (hit 9 74))))))))))) (splitX (hit 12 2) (splitX (hit 11 31) (hit 5 55)))) (splitX (splitY (hit 6 34) (hit 15 4)) (splitY (hit 14 31) (splitX (hit 15 5) (hit 15 6))))) (splitY (splitY (splitY (hit 1 72) (splitY (hit 3 24) (splitY (hit 3 27) (splitY (splitY (hit 8 13) (splitY (splitY (hit 7 17) (hit 7 19)) (splitY (hit 7 40) (splitY (hit 7 42) (splitY (hit 7 58) (splitX (splitY (hit 7 64) (hit 7 65)) (hit 9 25))))))) (splitY (splitY (hit 7 59) (splitY (hit 7 16) (hit 8 77))) (splitY (hit 9 28) (splitY (hit 9 30) (splitY (hit 11 72) (splitX (splitX (hit 9 80) (hit 9 88)) (hit 9 92)))))))))) (hit 11 74)) (splitY (hit 15 36) (splitY (hit 15 38) (hit 15 74))))) (splitY (splitY (splitY (splitX (splitY (hit 3 0) (hit 3 1)) (splitX (hit 1 73) (splitX (hit 1 74) (hit 1 75)))) (splitY (splitX (hit 3 2) (hit 4 88)) (splitY (splitX (hit 3 3) (hit 4 91)) (splitY (splitY (hit 8 14) (splitX (splitY (hit 6 72) (splitY (hit 7 41) (splitY (hit 7 43) (hit 11 44)))) (splitY (hit 6 76) (hit 6 77)))) (splitY (splitY (hit 7 80) (splitX (hit 8 28) (hit 8 29))) (splitX (splitY (hit 9 29) (splitY (hit 9 31) (hit 9 67))) (hit 6 51))))))) (splitX (hit 11 75) (hit 8 30))) (splitY (hit 15 37) (splitY (hit 15 39) (hit 15 71)))))

private def path3_081 : Route :=
  (splitY (splitY (splitY (splitX (splitX (splitX (hit 6 28) (splitX (hit 1 69) (splitY (hit 2 40) (hit 2 42)))) (hit 1 70)) (splitX (hit 1 76) (hit 7 45))) (splitY (splitY (splitX (splitX (hit 4 0) (hit 3 85)) (hit 4 92)) (splitY (hit 4 8) (hit 4 10))) (splitX (splitY (splitX (splitX (hit 6 29) (splitX (hit 1 71) (hit 3 79))) (hit 3 86)) (splitY (splitY (splitY (splitX (splitX (hit 6 30) (hit 6 33)) (hit 6 31)) (hit 4 94)) (splitX (splitX (splitY (hit 6 79) (hit 6 78)) (splitX (hit 6 52) (splitX (splitY (hit 6 89) (hit 6 91)) (splitX (splitX (hit 8 34) (splitY (splitY (hit 6 93) (hit 7 8)) (hit 7 24))) (splitX (splitX (hit 8 35) (splitY (splitY (hit 6 94) (splitX (hit 7 56) (hit 7 9))) (splitX (hit 9 76) (splitX (hit 7 25) (hit 9 77))))) (splitY (hit 6 90) (hit 1 77))))))) (splitY (hit 7 28) (hit 7 30)))) (splitX (splitY (splitX (splitY (hit 8 67) (hit 7 34)) (splitY (hit 4 86) (splitX (hit 6 54) (splitX (hit 8 27) (splitX (splitY (hit 7 10) (hit 8 78)) (splitX (splitX (hit 8 36) (splitY (splitX (hit 8 59) (hit 7 11)) (hit 8 79))) (hit 8 37))))))) (splitY (hit 4 3) (splitX (hit 9 44) (splitX (hit 11 40) (splitX (hit 11 41) (splitY (hit 12 32) (splitX (splitX (hit 9 75) (hit 7 27)) (splitX (splitX (hit 9 72) (splitX (hit 9 78) (splitX (hit 7 26) (hit 9 79)))) (hit 9 73))))))))) (splitY (splitY (hit 4 87) (hit 8 56)) (splitY (hit 8 6) (hit 9 48)))))) (splitY (hit 4 93) (splitY (splitY (splitY (hit 7 84) (hit 4 95)) (splitX (splitY (hit 6 80) (hit 1 78)) (splitY (splitX (hit 6 81) (splitX (hit 6 82) (hit 6 83))) (splitY (hit 7 47) (splitX (hit 1 79) (splitY (hit 6 95) (hit 11 45))))))) (splitY (splitY (hit 7 86) (splitY (hit 8 58) (splitX (hit 8 89) (hit 8 90)))) (splitY (hit 7 95) (splitX (hit 9 3) (splitX (hit 11 46) (hit 11 47)))))))))) (splitX (splitX (splitX (hit 9 46) (splitX (hit 11 42) (splitX (hit 11 43) (splitY (hit 12 33) (hit 12 35))))) (hit 9 50)) (splitX (hit 8 31) (splitY (hit 12 45) (hit 12 44))))) (splitX (splitX (splitY (splitX (hit 14 40) (hit 6 35)) (splitY (hit 14 38) (splitX (hit 14 43) (splitX (hit 15 75) (hit 15 72))))) (splitY (hit 15 76) (splitY (hit 14 39) (hit 15 78)))) (splitY (hit 15 77) (splitY (hit 8 7) (hit 15 79)))))

private def path3_082 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 3 28) (splitX (hit 6 73) (splitY (hit 2 41) (hit 2 43)))) (splitY (splitX (hit 3 29) (splitX (hit 4 89) (splitY (hit 4 1) (hit 4 2)))) (splitY (splitX (hit 3 87) (splitY (hit 5 50) (hit 5 51))) (splitY (splitY (splitY (splitX (hit 7 85) (hit 6 32)) (hit 6 44)) (splitX (splitY (hit 7 29) (hit 7 31)) (splitX (splitY (hit 6 75) (hit 7 32)) (splitX (hit 6 53) (splitY (splitY (hit 7 44) (splitX (hit 7 57) (hit 7 18))) (splitY (hit 7 46) (splitX (splitY (hit 7 60) (hit 7 62)) (splitY (hit 7 61) (hit 7 63))))))))) (splitY (splitX (splitY (hit 7 87) (hit 8 57)) (splitY (hit 7 88) (splitX (hit 7 35) (splitX (hit 6 55) (splitX (splitY (hit 8 80) (hit 8 82)) (splitX (splitX (hit 8 40) (hit 8 38)) (hit 11 52))))))) (splitY (hit 15 40) (splitX (hit 9 49) (splitX (hit 9 45) (splitX (hit 9 2) (splitY (hit 14 70) (splitY (hit 14 71) (splitX (hit 9 89) (splitX (hit 9 90) (hit 9 91)))))))))))))) (splitX (hit 9 51) (splitX (hit 9 47) (splitX (hit 11 48) (splitX (splitX (hit 11 53) (hit 11 54)) (splitX (splitX (splitY (splitY (hit 12 38) (hit 12 36)) (hit 4 34)) (hit 8 39)) (hit 11 55))))))) (splitY (splitX (hit 14 41) (hit 7 90)) (splitY (hit 15 42) (splitX (hit 14 42) (splitY (hit 16 0) (hit 16 1)))))) (splitY (splitY (splitY (hit 1 80) (splitY (hit 1 82) (splitY (hit 5 0) (splitY (splitY (hit 5 2) (hit 6 56)) (splitY (splitY (hit 7 81) (hit 6 14)) (hit 6 58)))))) (hit 11 49)) (splitY (hit 8 4) (hit 15 7)))) (splitY (splitY (splitY (hit 1 81) (splitY (hit 1 83) (splitY (hit 5 1) (splitY (splitY (hit 5 3) (splitX (hit 6 57) (hit 9 4))) (splitY (splitY (hit 7 82) (hit 6 15)) (splitX (hit 6 59) (hit 9 7))))))) (hit 11 50)) (splitY (hit 15 8) (hit 15 10))))

private def path3_083 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 3 30) (splitX (hit 6 74) (splitY (hit 2 52) (hit 2 56)))) (splitY (splitX (hit 3 31) (splitY (hit 5 32) (splitX (hit 8 5) (hit 2 58)))) (splitY (splitX (hit 8 44) (splitY (hit 5 33) (hit 5 35))) (splitY (splitY (splitY (hit 6 36) (hit 6 38)) (splitX (hit 9 5) (splitX (splitY (hit 6 6) (hit 8 32)) (splitY (splitY (hit 7 0) (hit 7 2)) (splitX (hit 9 52) (splitY (hit 7 50) (hit 7 51))))))) (splitX (splitY (splitY (hit 7 83) (hit 8 46)) (hit 9 8)) (splitY (splitY (hit 7 89) (splitX (splitY (hit 8 60) (hit 8 62)) (splitY (hit 8 81) (hit 8 83)))) (splitY (hit 15 41) (splitX (hit 8 33) (splitX (hit 9 53) (hit 9 60)))))))))) (splitX (hit 11 51) (splitX (hit 11 57) (splitX (hit 11 58) (splitY (splitY (hit 12 39) (hit 12 37)) (hit 4 35)))))) (splitX (splitY (hit 15 9) (hit 15 11)) (splitY (hit 7 91) (splitY (hit 15 43) (hit 15 73))))) (splitY (splitY (splitY (hit 1 84) (splitY (hit 1 86) (splitY (hit 5 4) (splitY (splitY (hit 5 6) (hit 6 60)) (splitY (splitY (hit 6 62) (hit 8 41)) (hit 9 9)))))) (hit 11 60)) (hit 11 62))) (splitY (splitY (splitY (hit 1 85) (splitY (hit 1 87) (splitY (hit 5 5) (splitY (splitY (hit 5 7) (splitX (hit 7 38) (hit 7 39))) (splitY (splitY (hit 6 66) (hit 8 42)) (splitX (hit 9 10) (hit 9 11))))))) (hit 11 61)) (hit 11 63)))

private def path3_084 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 3 32) (splitY (hit 3 34) (splitY (hit 6 12) (splitY (splitY (hit 6 13) (hit 6 61)) (splitY (splitY (hit 6 63) (hit 8 43)) (hit 9 12)))))) (hit 9 14)) (hit 9 15)) (splitY (splitY (splitY (splitX (hit 3 33) (splitY (hit 2 53) (hit 2 57))) (splitY (splitX (hit 3 35) (splitY (hit 5 22) (hit 2 59))) (splitY (splitX (hit 8 45) (splitY (hit 5 34) (hit 5 23))) (splitY (splitY (splitY (hit 6 37) (hit 6 39)) (splitX (hit 9 6) (splitY (splitY (hit 7 1) (hit 7 3)) (splitY (hit 7 48) (hit 7 49))))) (splitY (splitY (hit 9 35) (splitX (hit 8 47) (splitY (hit 8 61) (hit 8 63)))) (splitY (hit 9 39) (splitX (hit 9 54) (splitX (hit 11 56) (hit 9 61))))))))) (splitX (hit 13 59) (splitX (hit 11 59) (hit 9 63)))) (splitY (hit 9 33) (splitY (hit 9 38) (hit 15 82))))) (splitY (splitY (splitY (hit 1 88) (splitY (hit 1 90) (splitY (hit 6 16) (splitY (splitY (hit 6 18) (hit 1 94)) (splitY (splitY (hit 8 2) (hit 8 0)) (hit 11 64)))))) (hit 9 13)) (hit 11 67))) (splitY (splitY (splitY (hit 1 89) (splitY (hit 1 91) (splitY (hit 6 17) (splitY (splitY (hit 6 19) (splitY (hit 6 7) (hit 7 33))) (splitY (splitY (hit 6 67) (splitY (hit 8 68) (hit 9 24))) (splitX (hit 11 65) (hit 13 60))))))) (hit 13 56)) (splitX (hit 11 66) (hit 13 61))))

private def path3_085 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 1 93) (splitX (hit 1 92) (splitY (hit 2 44) (hit 2 46)))) (splitY (splitX (hit 6 64) (splitX (hit 8 48) (splitY (hit 4 4) (hit 4 6)))) (splitY (splitX (hit 6 65) (splitY (hit 5 48) (hit 5 49))) (splitY (splitY (splitY (hit 6 40) (hit 6 42)) (splitX (hit 1 95) (splitX (hit 8 49) (splitY (splitY (hit 7 12) (hit 7 14)) (splitY (hit 7 52) (hit 7 53)))))) (splitX (splitY (splitY (hit 8 3) (hit 8 1)) (hit 9 20)) (splitY (splitY (hit 9 32) (splitX (hit 8 50) (splitY (hit 14 49) (hit 9 36)))) (splitX (hit 8 51) (splitY (hit 9 37) (splitX (hit 9 55) (hit 9 62)))))))))) (splitX (hit 13 57) (splitX (hit 13 58) (hit 9 17)))) (splitX (hit 13 62) (splitY (hit 9 34) (splitY (hit 15 44) (hit 15 46))))) (splitY (splitY (splitY (hit 3 37) (splitY (hit 5 8) (splitY (hit 3 38) (splitY (splitY (hit 6 20) (hit 6 68)) (splitY (hit 6 69) (hit 11 68)))))) (hit 11 70)) (hit 13 63))) (splitY (splitY (splitY (hit 3 36) (splitY (hit 5 9) (splitY (hit 3 39) (splitY (splitY (hit 5 10) (hit 5 11)) (splitY (splitX (hit 6 70) (hit 6 71)) (hit 13 64)))))) (hit 13 65)) (hit 13 66)))

private def path3_086 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 3 88) (hit 3 89)) (splitY (hit 2 60) (hit 2 61))) (splitY (splitY (splitY (hit 3 90) (hit 3 91)) (splitY (hit 4 9) (hit 4 11))) (splitY (splitY (splitY (hit 5 40) (hit 5 41)) (splitY (hit 5 42) (hit 5 43))) (splitX (splitX (splitY (splitY (splitY (hit 6 41) (hit 6 43)) (splitX (hit 7 72) (splitX (hit 7 73) (splitY (splitY (hit 7 13) (hit 7 15)) (splitY (hit 7 54) (hit 7 55)))))) (splitX (splitY (hit 7 75) (hit 11 69)) (splitY (splitY (hit 14 48) (splitY (hit 14 50) (hit 9 64))) (splitY (hit 9 65) (splitY (hit 9 68) (hit 9 66)))))) (splitY (hit 7 68) (hit 7 70))) (splitX (hit 5 60) (splitX (hit 5 61) (hit 5 62))))))) (splitX (splitX (splitX (hit 11 71) (hit 9 71)) (hit 9 16)) (hit 7 78))) (splitX (splitX (splitX (hit 13 67) (splitY (hit 14 51) (splitY (hit 15 45) (hit 15 47)))) (hit 9 18)) (hit 9 19)))

private def path3_087 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 2 48) (hit 2 50)) (splitY (hit 2 64) (hit 2 66))) (splitY (splitY (splitY (hit 3 92) (hit 3 94)) (splitY (hit 4 12) (hit 4 14))) (splitY (splitX (splitX (splitY (hit 5 36) (hit 5 38)) (hit 5 12)) (hit 5 13)) (splitY (splitX (splitX (splitX (hit 7 77) (splitX (hit 5 88) (splitY (hit 6 84) (splitY (hit 6 86) (hit 14 44))))) (hit 5 14)) (hit 5 15)) (splitY (splitX (splitX (splitX (hit 7 76) (splitY (hit 8 64) (splitY (hit 8 65) (hit 8 66)))) (hit 11 76)) (hit 11 77)) (splitY (hit 8 70) (splitY (hit 9 69) (splitY (hit 9 84) (splitY (hit 9 86) (hit 0 29)))))))))) (splitX (splitX (splitX (hit 7 79) (hit 8 92)) (hit 11 78)) (hit 11 79))) (splitX (splitX (splitX (hit 13 68) (splitX (hit 13 69) (splitY (hit 14 47) (hit 14 46)))) (splitY (hit 15 12) (hit 14 52))) (splitY (hit 15 13) (hit 15 15))))

private def path3_088 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 2 49) (hit 2 51)) (splitY (hit 2 65) (hit 2 67))) (splitY (splitY (splitY (hit 3 93) (hit 3 95)) (splitY (hit 4 13) (hit 4 15))) (splitY (splitX (splitX (splitY (hit 5 37) (hit 5 39)) (hit 5 84)) (hit 5 85)) (splitY (splitX (splitX (splitX (hit 14 53) (splitX (hit 5 89) (splitY (hit 6 85) (splitY (hit 6 87) (hit 14 45))))) (hit 5 86)) (hit 5 87)) (splitY (splitY (hit 8 87) (splitY (hit 8 69) (splitY (splitY (hit 8 84) (hit 8 85)) (hit 8 86)))) (splitY (hit 8 71) (splitY (hit 9 70) (splitY (hit 9 85) (splitY (hit 9 87) (hit 0 30)))))))))) (splitY (hit 12 46) (hit 12 47))) (splitX (splitX (splitY (hit 15 14) (splitX (hit 14 54) (splitX (hit 5 90) (hit 5 91)))) (hit 13 70)) (splitY (hit 14 56) (hit 14 59))))

private def path3_089 : Route :=
  (splitY (splitY (splitY (splitY (hit 2 45) (hit 2 47)) (splitY (splitY (hit 4 5) (hit 4 7)) (splitY (splitY (hit 5 76) (hit 5 77)) (splitY (splitX (splitX (splitX (hit 16 6) (splitY (hit 6 21) (splitY (hit 6 22) (hit 6 23)))) (hit 5 92)) (hit 5 93)) (splitY (splitY (hit 5 20) (splitY (hit 8 94) (splitY (hit 8 95) (hit 9 0)))) (splitY (hit 9 1) (splitY (hit 9 93) (splitY (hit 9 94) (hit 9 95))))))))) (hit 8 93)) (splitY (hit 14 57) (splitY (hit 15 81) (hit 15 83))))

private def path3_090 : Route :=
  (splitY (splitY (splitY (hit 3 40) (splitY (hit 3 42) (splitY (hit 5 16) (splitY (splitX (splitX (splitX (hit 5 94) (splitY (hit 8 12) (hit 7 74))) (hit 5 95)) (hit 6 0)) (splitY (splitY (hit 5 17) (splitY (hit 9 26) (hit 9 27))) (splitY (hit 9 56) (hit 9 58))))))) (hit 11 80)) (splitY (hit 14 58) (hit 14 55)))

private def path3_091 : Route :=
  (splitY (splitY (splitY (hit 3 41) (splitY (hit 3 43) (splitY (hit 8 8) (splitY (splitY (hit 8 9) (splitY (hit 7 36) (hit 7 37))) (splitY (splitY (hit 8 10) (splitY (hit 8 73) (hit 8 74))) (splitY (hit 9 57) (hit 9 59))))))) (hit 11 81)) (hit 13 71))

private def path3_092 : Route :=
  (splitY (splitY (splitY (hit 2 0) (splitY (hit 2 2) (splitY (hit 6 26) (splitY (splitX (splitX (hit 6 1) (hit 6 4)) (hit 6 5)) (splitY (splitY (hit 6 24) (splitY (hit 8 72) (hit 8 75))) (splitX (hit 9 21) (hit 9 22))))))) (hit 11 82)) (hit 11 83))

private def path3_093 : Route :=
  (splitY (splitY (splitY (hit 2 1) (splitY (hit 2 3) (splitY (hit 6 27) (splitY (splitX (hit 6 2) (hit 7 71)) (splitY (splitY (hit 6 25) (splitY (hit 8 88) (hit 8 91))) (splitX (hit 9 23) (hit 11 73))))))) (hit 11 85)) (hit 11 86))

private def path3_094 : Route :=
  (splitY (splitY (splitY (hit 3 44) (splitY (hit 3 46) (splitY (hit 5 18) (splitY (splitX (hit 6 3) (hit 12 0)) (splitY (splitY (hit 5 19) (splitX (hit 8 52) (hit 12 1))) (hit 8 54)))))) (hit 11 84)) (hit 11 87))

private def path3_095 : Route :=
  (splitY (splitY (splitY (hit 3 45) (splitY (hit 3 47) (splitY (hit 6 8) (splitY (hit 6 10) (splitY (splitY (hit 6 11) (hit 8 53)) (hit 8 55)))))) (hit 13 72)) (hit 13 73))

private def path3_096 : Route :=
  (splitY (splitY (splitY (hit 2 4) (splitY (hit 2 6) (splitY (hit 6 9) (splitX (splitX (splitX (hit 5 64) (hit 5 63)) (hit 5 65)) (hit 5 66))))) (hit 11 94)) (hit 11 92))

private def path3_097 : Route :=
  (splitY (splitY (splitY (hit 2 5) (splitY (hit 2 7) (splitY (hit 8 11) (splitX (splitX (splitX (hit 5 67) (hit 5 25)) (hit 5 26)) (hit 5 73))))) (hit 11 95)) (hit 11 93))

private def path3_098 : Route :=
  (splitY (splitY (splitY (hit 3 48) (splitY (hit 3 50) (splitX (splitX (splitY (hit 5 24) (hit 5 27)) (hit 4 40)) (hit 4 41)))) (hit 11 88)) (hit 11 89))

private def path3_099 : Route :=
  (splitY (splitY (splitY (hit 3 49) (splitY (hit 3 51) (splitX (splitX (splitX (hit 4 42) (hit 4 44)) (hit 4 43)) (hit 4 45)))) (hit 13 74)) (hit 13 75))

private def path3_100 : Route :=
  (splitY (splitY (splitY (hit 2 8) (splitY (hit 2 10) (splitX (splitX (hit 4 46) (hit 4 48)) (hit 4 49)))) (hit 13 78)) (hit 13 76))

private def path3_101 : Route :=
  (splitY (splitY (splitY (hit 2 9) (splitY (hit 2 11) (splitX (splitX (hit 4 47) (hit 4 50)) (hit 4 51)))) (hit 13 79)) (hit 13 77))

private def path3_102 : Route :=
  (splitY (splitY (splitY (hit 3 52) (splitY (hit 3 54) (splitX (splitX (hit 4 52) (hit 4 56)) (hit 4 57)))) (hit 11 90)) (hit 11 91))

private def path3_103 : Route :=
  (splitY (splitY (splitY (hit 3 53) (splitY (hit 3 55) (splitX (splitX (hit 4 53) (hit 4 58)) (hit 4 59)))) (hit 13 80)) (hit 13 81))

private def path3_104 : Route :=
  (splitY (splitY (splitY (hit 2 12) (splitY (hit 2 14) (splitY (hit 5 68) (hit 5 70)))) (hit 13 82)) (hit 11 37))

private def path3_105 : Route :=
  (splitY (splitY (splitY (hit 2 13) (splitY (hit 2 15) (splitY (hit 5 69) (hit 5 71)))) (hit 13 83)) (hit 11 38))

private def path3_106 : Route :=
  (splitY (splitY (splitY (hit 3 56) (splitY (hit 3 58) (splitY (hit 5 72) (hit 5 74)))) (hit 5 75)) (hit 11 39))

private def path3_107 : Route :=
  (splitY (splitY (splitY (hit 3 57) (splitY (hit 3 59) (splitY (hit 5 28) (hit 5 30)))) (hit 13 84)) (hit 13 85))

private def path3_108 : Route :=
  (splitY (splitY (splitY (hit 2 16) (splitY (hit 2 18) (splitY (hit 5 29) (hit 5 31)))) (hit 13 87)) (hit 13 86))

private def path3_109 : Route :=
  (splitY (splitY (splitY (hit 2 17) (splitY (hit 2 19) (splitX (hit 4 54) (hit 4 55)))) (hit 12 7)) (hit 12 5))

private def path3_110 : Route :=
  (splitY (splitY (splitY (hit 3 60) (splitY (hit 3 62) (splitX (hit 4 60) (hit 4 64)))) (hit 12 4)) (hit 12 6))

private def path3_111 : Route :=
  (splitY (splitY (splitY (hit 3 61) (splitY (hit 3 63) (splitX (hit 4 61) (hit 4 65)))) (hit 13 88)) (hit 13 90))

private def path3_112 : Route :=
  (splitY (splitY (splitY (hit 2 20) (splitY (hit 2 22) (splitX (hit 4 62) (hit 4 66)))) (hit 13 89)) (hit 13 91))

private def path3_113 : Route :=
  (splitY (splitY (splitY (hit 2 21) (splitY (hit 2 23) (splitX (hit 4 63) (hit 4 67)))) (hit 13 92)) (hit 13 93))

private def path3_114 : Route :=
  (splitY (splitY (splitY (hit 3 64) (splitY (hit 3 65) (splitX (hit 4 68) (hit 4 69)))) (hit 3 67)) (hit 12 10))

private def path3_115 : Route :=
  (splitY (splitY (splitY (hit 12 8) (splitX (splitY (hit 3 66) (hit 4 70)) (hit 2 84))) (hit 12 9)) (hit 12 11))

private def path3_116 : Route :=
  (splitY (splitY (splitY (hit 2 24) (splitY (hit 2 26) (hit 4 71))) (hit 13 94)) (hit 13 95))

private def path3_117 : Route :=
  (splitY (splitY (splitY (hit 2 25) (splitY (hit 2 27) (hit 3 75))) (hit 14 0)) (hit 14 1))

private def path3_118 : Route :=
  (splitY (splitY (splitY (hit 3 68) (splitY (hit 3 70) (hit 4 73))) (hit 4 74)) (hit 14 2))

private def path3_119 : Route :=
  (splitY (splitY (splitY (hit 3 69) (splitY (hit 3 71) (hit 12 12))) (hit 12 14)) (hit 14 3))

private def path3_120 : Route :=
  (splitY (splitY (splitY (hit 2 28) (splitY (hit 2 30) (hit 12 13))) (hit 12 15)) (splitY (hit 14 61) (hit 14 62)))

private def path3_121 : Route :=
  (splitY (splitY (splitY (hit 2 29) (splitY (hit 2 31) (hit 4 72))) (hit 4 75)) (splitY (hit 14 60) (hit 14 63)))

private def path3_122 : Route :=
  (splitY (splitY (splitY (hit 3 73) (splitY (hit 2 38) (hit 3 74))) (hit 3 72)) (splitY (hit 15 17) (splitY (hit 15 84) (hit 15 85))))

private def path3_123 : Route :=
  (splitY (splitY (splitY (hit 2 35) (splitX (splitY (hit 4 77) (hit 4 78)) (hit 2 92))) (hit 2 33)) (splitY (hit 15 18) (splitX (splitY (hit 2 93) (splitX (hit 15 86) (splitY (hit 16 2) (hit 16 3)))) (splitY (hit 2 94) (splitY (hit 2 95) (splitX (splitY (hit 16 4) (hit 16 5)) (splitY (hit 16 7) (splitX (hit 16 8) (hit 16 9)))))))))

private def path3_124 : Route :=
  (splitY (splitY (splitY (hit 2 32) (splitX (splitY (hit 4 76) (hit 4 79)) (hit 15 29))) (hit 2 34)) (splitY (hit 15 19) (splitY (hit 15 16) (splitX (hit 15 87) (hit 15 23)))))

private def path3_125 : Route :=
  (splitY (splitY (splitY (hit 12 16) (splitX (splitY (hit 4 80) (hit 4 82)) (hit 15 50))) (hit 12 18)) (hit 12 19))

private def path3_126 : Route :=
  (splitY (splitY (splitX (splitX (splitY (hit 12 17) (hit 15 51)) (hit 14 12)) (hit 14 13)) (hit 14 5)) (hit 14 6))

private def path3_127 : Route :=
  (splitY (splitY (splitY (hit 12 20) (splitY (hit 4 81) (hit 4 83))) (hit 12 21)) (hit 12 22))

private def path3_128 : Route :=
  (splitY (splitY (splitY (hit 2 36) (splitY (hit 2 37) (hit 2 39))) (hit 14 4)) (hit 14 7))

private def path3_129 : Route :=
  (splitY (splitY (splitY (hit 3 76) (hit 3 77)) (hit 14 8)) (hit 14 10))

private def path3_130 : Route :=
  (splitY (splitY (hit 12 23) (hit 14 9)) (hit 14 11))

private def path3_131 : Route :=
  (hit 0 0)

private def path3_132 : Route :=
  (hit 0 1)

private def path3_133 : Route :=
  (hit 0 2)

private def path3_134 : Route :=
  (hit 0 3)

private def path3_135 : Route :=
  (hit 0 4)

private def path3_136 : Route :=
  (hit 0 5)

private def path3_137 : Route :=
  (hit 0 6)

private def path3_138 : Route :=
  (hit 0 7)

private def path3_139 : Route :=
  (hit 0 8)

private def path3_140 : Route :=
  (hit 0 9)

private def path3_141 : Route :=
  (hit 0 10)

private def path3_142 : Route :=
  (hit 0 11)

private def path3_143 : Route :=
  (hit 0 12)

private def path3_144 : Route :=
  (hit 0 13)

private def path3_145 : Route :=
  (hit 0 14)

private def path3_146 : Route :=
  (hit 0 15)

private def path3_147 : Route :=
  (hit 0 16)

private def path3_148 : Route :=
  (hit 0 17)

private def path3_149 : Route :=
  (hit 0 18)

private def path3_150 : Route :=
  (hit 0 19)

private def path3_151 : Route :=
  (hit 0 20)

private def path3_152 : Route :=
  (hit 0 21)

private def path3_153 : Route :=
  (hit 0 22)

private def path3_154 : Route :=
  (hit 0 23)

private def path3_155 : Route :=
  (hit 0 24)

private def path3_156 : Route :=
  (hit 0 25)

private def path3_157 : Route :=
  (hit 0 26)

private def path3_158 : Route :=
  (hit 0 27)

def paths3 (h : ℕ) : Route :=
  [path3_000, path3_001, path3_002, path3_003, path3_004, path3_005, path3_006, path3_007, path3_008, path3_009, path3_010, path3_011, path3_012, path3_013, path3_014, path3_015, path3_016, path3_017, path3_018, path3_019, path3_020, path3_021, path3_022, path3_023, path3_024, path3_025, path3_026, path3_027, path3_028, path3_029, path3_030, path3_031, path3_032, path3_033, path3_034, path3_035, path3_036, path3_037, path3_038, path3_039, path3_040, path3_041, path3_042, path3_043, path3_044, path3_045, path3_046, path3_047, path3_048, path3_049, path3_050, path3_051, path3_052, path3_053, path3_054, path3_055, path3_056, path3_057, path3_058, path3_059, path3_060, path3_061, path3_062, path3_063, path3_064, path3_065, path3_066, path3_067, path3_068, path3_069, path3_070, path3_071, path3_072, path3_073, path3_074, path3_075, path3_076, path3_077, path3_078, path3_079, path3_080, path3_081, path3_082, path3_083, path3_084, path3_085, path3_086, path3_087, path3_088, path3_089, path3_090, path3_091, path3_092, path3_093, path3_094, path3_095, path3_096, path3_097, path3_098, path3_099, path3_100, path3_101, path3_102, path3_103, path3_104, path3_105, path3_106, path3_107, path3_108, path3_109, path3_110, path3_111, path3_112, path3_113, path3_114, path3_115, path3_116, path3_117, path3_118, path3_119, path3_120, path3_121, path3_122, path3_123, path3_124, path3_125, path3_126, path3_127, path3_128, path3_129, path3_130, path3_131, path3_132, path3_133, path3_134, path3_135, path3_136, path3_137, path3_138, path3_139, path3_140, path3_141, path3_142, path3_143, path3_144, path3_145, path3_146, path3_147, path3_148, path3_149, path3_150, path3_151, path3_152, path3_153, path3_154, path3_155, path3_156, path3_157, path3_158].getD h (hit 0 0)

theorem covered3 : Covered 3 groups3 paths3 := by
  unfold Covered
  decide +kernel

end EdenPrice.Cover01
#print axioms EdenPrice.Cover01.groups3_eq
#print axioms EdenPrice.Cover01.covered3
