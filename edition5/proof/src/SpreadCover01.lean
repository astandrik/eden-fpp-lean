import SpreadPlan01
import PriceCoverage01

namespace EdenPrice.Cover01
open Route
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 180000000

def spreadGroups : Groups := [spreadGroup00, spreadGroup01, spreadGroup02, spreadGroup03, spreadGroup04, spreadGroup05, spreadGroup06, spreadGroup07, spreadGroup08, spreadGroup09, spreadGroup10, spreadGroup11, spreadGroup12, spreadGroup13, spreadGroup14, spreadGroup15, spreadGroup16, spreadGroup17, spreadGroup18]

private theorem flattenSpread (w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 w10 w11 w12 w13 w14 w15 w16 w17 w18 : List Row) :
    ([w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18] : Groups).flatten =
      w0 ++ w1 ++ w2 ++ w3 ++ w4 ++ w5 ++ w6 ++ w7 ++ w8 ++ w9 ++ w10 ++ w11 ++ w12 ++ w13 ++ w14 ++ w15 ++ w16 ++ w17 ++ w18 := by simp

theorem spreadGroups_eq : spreadGroups.flatten = spreadPlan :=
  flattenSpread spreadGroup00 spreadGroup01 spreadGroup02 spreadGroup03 spreadGroup04 spreadGroup05 spreadGroup06 spreadGroup07 spreadGroup08 spreadGroup09 spreadGroup10 spreadGroup11 spreadGroup12 spreadGroup13 spreadGroup14 spreadGroup15 spreadGroup16 spreadGroup17 spreadGroup18

private def spreadPath_000 : Route :=
  (splitY (splitY (splitY (hit 0 0) (splitY (hit 0 1) (hit 0 2))) (hit 0 3)) (hit 0 4))

private def spreadPath_001 : Route :=
  (splitY (splitY (splitY (hit 0 8) (splitY (hit 0 9) (hit 0 5))) (hit 0 6)) (hit 0 7))

private def spreadPath_002 : Route :=
  (splitY (splitY (splitY (hit 0 10) (splitY (hit 0 11) (hit 0 13))) (hit 0 16)) (hit 0 17))

private def spreadPath_003 : Route :=
  (splitY (splitY (splitY (hit 0 12) (splitY (hit 0 14) (hit 0 15))) (hit 0 18)) (hit 0 19))

private def spreadPath_004 : Route :=
  (splitY (splitY (splitY (hit 0 20) (splitY (hit 0 21) (hit 0 24))) (hit 0 25)) (hit 0 28))

private def spreadPath_005 : Route :=
  (splitY (splitY (splitY (hit 0 22) (splitY (hit 0 23) (hit 0 26))) (hit 0 27)) (hit 0 36))

private def spreadPath_006 : Route :=
  (splitY (splitY (splitY (hit 0 32) (splitY (hit 0 33) (hit 0 29))) (hit 0 30)) (hit 0 31))

private def spreadPath_007 : Route :=
  (splitY (splitY (splitY (hit 0 34) (splitY (hit 0 35) (hit 0 39))) (hit 0 37)) (hit 0 38))

private def spreadPath_008 : Route :=
  (splitY (splitY (splitY (hit 0 40) (splitY (hit 0 41) (hit 0 49))) (hit 0 50)) (hit 0 44))

private def spreadPath_009 : Route :=
  (splitY (splitY (splitY (hit 0 42) (splitY (hit 0 43) (hit 0 48))) (hit 0 51)) (hit 0 56))

private def spreadPath_010 : Route :=
  (splitY (splitY (splitY (hit 0 52) (splitY (hit 0 53) (hit 0 45))) (hit 0 46)) (hit 0 47))

private def spreadPath_011 : Route :=
  (splitY (splitY (splitY (hit 0 54) (splitY (hit 0 55) (hit 0 59))) (hit 0 57)) (hit 0 58))

private def spreadPath_012 : Route :=
  (splitY (splitY (splitY (hit 0 60) (splitY (hit 0 61) (hit 0 69))) (hit 0 70)) (hit 0 64))

private def spreadPath_013 : Route :=
  (splitY (splitY (splitY (hit 0 62) (splitY (hit 0 63) (hit 0 68))) (hit 0 71)) (hit 0 76))

private def spreadPath_014 : Route :=
  (splitY (splitY (splitY (hit 0 72) (splitY (hit 0 73) (hit 0 65))) (hit 0 66)) (hit 0 67))

private def spreadPath_015 : Route :=
  (splitY (splitY (splitY (hit 0 74) (splitY (hit 0 75) (hit 0 79))) (hit 0 77)) (hit 0 78))

private def spreadPath_016 : Route :=
  (splitY (splitY (splitY (hit 0 80) (splitY (hit 0 81) (hit 0 89))) (hit 0 90)) (hit 0 84))

private def spreadPath_017 : Route :=
  (splitY (splitY (splitY (hit 0 82) (splitY (hit 0 83) (hit 0 88))) (hit 0 91)) (hit 1 0))

private def spreadPath_018 : Route :=
  (splitY (splitY (splitY (hit 0 92) (splitY (hit 0 93) (hit 0 85))) (hit 0 86)) (hit 0 87))

private def spreadPath_019 : Route :=
  (splitY (splitY (splitY (hit 0 94) (splitY (hit 0 95) (hit 1 3))) (hit 1 1)) (hit 1 2))

private def spreadPath_020 : Route :=
  (splitY (splitY (splitY (hit 1 4) (splitY (hit 1 5) (hit 1 13))) (hit 1 14)) (hit 1 8))

private def spreadPath_021 : Route :=
  (splitY (splitY (splitY (hit 1 6) (splitY (hit 1 7) (hit 1 12))) (hit 1 15)) (hit 1 20))

private def spreadPath_022 : Route :=
  (splitY (splitY (splitY (hit 1 16) (splitY (hit 1 17) (hit 1 9))) (hit 1 10)) (hit 1 11))

private def spreadPath_023 : Route :=
  (splitY (splitY (splitY (hit 1 18) (splitY (hit 1 19) (hit 1 23))) (hit 1 21)) (hit 1 22))

private def spreadPath_024 : Route :=
  (splitY (splitY (splitY (hit 1 24) (splitY (hit 1 25) (hit 1 29))) (hit 1 30)) (hit 1 28))

private def spreadPath_025 : Route :=
  (splitY (splitY (splitY (hit 1 26) (splitY (hit 1 27) (hit 1 39))) (hit 1 31)) (hit 1 36))

private def spreadPath_026 : Route :=
  (splitY (splitY (splitY (hit 1 32) (splitY (hit 1 33) (hit 1 37))) (hit 1 40)) (hit 1 38))

private def spreadPath_027 : Route :=
  (splitY (splitY (splitY (hit 1 34) (splitY (hit 1 35) (hit 1 43))) (hit 1 41)) (hit 1 42))

private def spreadPath_028 : Route :=
  (splitY (splitY (splitY (hit 1 44) (splitY (hit 1 45) (hit 1 49))) (hit 1 50)) (hit 1 48))

private def spreadPath_029 : Route :=
  (splitY (splitY (splitY (hit 1 46) (splitY (hit 1 47) (hit 1 59))) (hit 1 51)) (hit 1 56))

private def spreadPath_030 : Route :=
  (splitY (splitY (splitY (hit 1 52) (splitY (hit 1 53) (hit 1 57))) (hit 1 60)) (hit 1 58))

private def spreadPath_031 : Route :=
  (splitY (splitY (splitY (hit 1 54) (splitY (hit 1 55) (hit 1 63))) (hit 1 61)) (hit 1 62))

private def spreadPath_032 : Route :=
  (splitY (splitY (splitY (hit 1 64) (splitY (hit 1 65) (hit 1 69))) (hit 1 70)) (hit 1 68))

private def spreadPath_033 : Route :=
  (splitY (splitY (splitY (hit 1 66) (splitY (hit 1 67) (hit 1 79))) (hit 1 71)) (hit 1 76))

private def spreadPath_034 : Route :=
  (splitY (splitY (splitY (hit 1 72) (splitY (hit 1 73) (hit 1 77))) (hit 1 80)) (hit 1 78))

private def spreadPath_035 : Route :=
  (splitY (splitY (splitY (hit 1 74) (splitY (hit 1 75) (hit 1 83))) (hit 1 81)) (hit 1 82))

private def spreadPath_036 : Route :=
  (splitY (splitY (splitY (hit 1 84) (splitY (hit 1 85) (hit 1 89))) (hit 1 90)) (hit 1 88))

private def spreadPath_037 : Route :=
  (splitY (splitY (splitY (hit 1 86) (splitY (hit 1 87) (hit 2 3))) (hit 1 91)) (hit 2 0))

private def spreadPath_038 : Route :=
  (splitY (splitY (splitY (hit 1 92) (splitY (hit 1 93) (hit 2 1))) (hit 2 4)) (hit 2 2))

private def spreadPath_039 : Route :=
  (splitY (splitY (splitY (hit 1 94) (splitY (hit 1 95) (hit 2 7))) (hit 2 5)) (hit 2 6))

private def spreadPath_040 : Route :=
  (splitY (splitY (splitY (hit 2 8) (splitY (hit 2 9) (hit 2 13))) (hit 2 14)) (hit 2 12))

private def spreadPath_041 : Route :=
  (splitY (splitY (splitY (hit 2 10) (splitY (hit 2 11) (hit 2 23))) (hit 2 15)) (hit 2 20))

private def spreadPath_042 : Route :=
  (splitY (splitY (splitY (hit 2 16) (splitY (hit 2 17) (hit 2 21))) (hit 2 24)) (hit 2 22))

private def spreadPath_043 : Route :=
  (splitY (splitY (splitY (hit 2 18) (splitY (hit 2 19) (hit 2 27))) (hit 2 25)) (hit 2 26))

private def spreadPath_044 : Route :=
  (splitY (splitY (splitY (hit 2 28) (splitY (hit 2 29) (hit 2 33))) (hit 2 34)) (hit 2 32))

private def spreadPath_045 : Route :=
  (splitY (splitY (splitY (hit 2 30) (splitY (hit 2 31) (hit 2 43))) (hit 2 35)) (hit 2 40))

private def spreadPath_046 : Route :=
  (splitY (splitY (splitY (hit 2 36) (splitY (hit 2 37) (hit 2 41))) (hit 2 44)) (hit 2 42))

private def spreadPath_047 : Route :=
  (splitY (splitY (splitY (hit 2 38) (splitY (hit 2 39) (hit 2 47))) (hit 2 45)) (hit 2 46))

private def spreadPath_048 : Route :=
  (splitY (splitY (splitY (hit 2 48) (splitY (hit 2 49) (hit 2 53))) (hit 2 54)) (hit 2 52))

private def spreadPath_049 : Route :=
  (splitY (splitY (splitY (hit 2 50) (splitY (hit 2 51) (hit 2 63))) (hit 2 55)) (hit 2 60))

private def spreadPath_050 : Route :=
  (splitY (splitY (splitY (hit 2 56) (splitY (hit 2 57) (hit 2 61))) (hit 2 64)) (hit 2 62))

private def spreadPath_051 : Route :=
  (splitY (splitY (splitY (hit 2 58) (splitY (hit 2 59) (hit 2 67))) (hit 2 65)) (hit 2 66))

private def spreadPath_052 : Route :=
  (splitY (splitY (splitY (hit 2 68) (splitY (hit 2 69) (hit 2 73))) (hit 2 74)) (hit 2 72))

private def spreadPath_053 : Route :=
  (splitY (splitY (splitY (hit 2 70) (splitY (hit 2 71) (hit 2 83))) (hit 2 75)) (hit 2 80))

private def spreadPath_054 : Route :=
  (splitY (splitY (splitY (hit 2 76) (splitY (hit 2 77) (hit 2 81))) (hit 2 84)) (hit 2 82))

private def spreadPath_055 : Route :=
  (splitY (splitY (splitY (hit 2 78) (splitY (hit 2 79) (hit 2 87))) (hit 2 85)) (hit 2 86))

private def spreadPath_056 : Route :=
  (splitY (splitY (splitY (hit 2 88) (splitY (hit 2 89) (hit 2 93))) (hit 2 94)) (hit 2 92))

private def spreadPath_057 : Route :=
  (splitY (splitY (splitY (hit 2 90) (splitY (hit 2 91) (hit 3 7))) (hit 2 95)) (hit 3 4))

private def spreadPath_058 : Route :=
  (splitY (splitY (splitY (hit 3 0) (splitY (hit 3 1) (hit 3 5))) (hit 3 8)) (hit 3 6))

private def spreadPath_059 : Route :=
  (splitY (splitY (splitY (hit 3 2) (splitY (hit 3 3) (hit 3 11))) (hit 3 9)) (hit 3 10))

private def spreadPath_060 : Route :=
  (splitY (splitY (splitY (hit 3 12) (splitY (hit 3 13) (hit 3 17))) (hit 3 18)) (hit 3 16))

private def spreadPath_061 : Route :=
  (splitY (splitY (splitY (hit 3 14) (splitY (hit 3 15) (hit 3 27))) (hit 3 19)) (hit 3 24))

private def spreadPath_062 : Route :=
  (splitY (splitY (splitY (hit 3 20) (splitY (hit 3 21) (hit 3 25))) (hit 3 28)) (hit 3 26))

private def spreadPath_063 : Route :=
  (splitY (splitY (splitY (hit 3 22) (splitY (hit 3 23) (hit 3 31))) (hit 3 29)) (hit 3 30))

private def spreadPath_064 : Route :=
  (splitY (splitY (splitY (hit 3 32) (splitY (hit 3 33) (hit 3 37))) (hit 3 38)) (hit 3 36))

private def spreadPath_065 : Route :=
  (splitY (splitY (splitY (hit 3 34) (splitY (hit 3 35) (hit 3 47))) (hit 3 39)) (hit 3 44))

private def spreadPath_066 : Route :=
  (splitY (splitY (splitY (hit 3 40) (splitY (hit 3 41) (hit 3 45))) (hit 3 48)) (hit 3 46))

private def spreadPath_067 : Route :=
  (splitY (splitY (splitY (hit 3 42) (splitY (hit 3 43) (hit 3 51))) (hit 3 49)) (hit 3 50))

private def spreadPath_068 : Route :=
  (splitY (splitY (splitY (hit 3 52) (splitY (hit 3 53) (hit 3 57))) (hit 3 58)) (hit 3 56))

private def spreadPath_069 : Route :=
  (splitY (splitY (splitY (hit 3 54) (splitY (hit 3 55) (hit 3 67))) (hit 3 59)) (hit 3 64))

private def spreadPath_070 : Route :=
  (splitY (splitY (splitY (hit 3 60) (splitY (hit 3 61) (hit 3 65))) (hit 3 68)) (hit 3 66))

private def spreadPath_071 : Route :=
  (splitY (splitY (splitY (hit 3 62) (splitY (hit 3 63) (hit 3 71))) (hit 3 69)) (hit 3 70))

private def spreadPath_072 : Route :=
  (splitY (splitY (splitY (hit 3 72) (splitY (hit 3 73) (hit 3 77))) (hit 3 78)) (hit 3 76))

private def spreadPath_073 : Route :=
  (splitY (splitY (splitY (hit 3 74) (splitY (hit 3 75) (hit 3 87))) (hit 3 79)) (hit 3 84))

private def spreadPath_074 : Route :=
  (splitY (splitY (splitY (hit 3 80) (splitY (hit 3 81) (hit 3 85))) (hit 3 88)) (hit 3 86))

private def spreadPath_075 : Route :=
  (splitY (splitY (splitY (hit 3 82) (splitY (hit 3 83) (hit 3 91))) (hit 3 89)) (hit 3 90))

private def spreadPath_076 : Route :=
  (splitY (splitY (splitY (hit 3 92) (splitY (hit 3 93) (hit 4 1))) (hit 4 2)) (hit 4 0))

private def spreadPath_077 : Route :=
  (splitY (splitY (splitY (hit 3 94) (splitY (hit 3 95) (hit 4 11))) (hit 4 3)) (hit 4 8))

private def spreadPath_078 : Route :=
  (splitY (splitY (splitY (hit 4 4) (splitY (hit 4 5) (hit 4 9))) (hit 4 12)) (hit 4 10))

private def spreadPath_079 : Route :=
  (splitY (splitY (splitY (hit 4 6) (splitY (hit 4 7) (hit 4 15))) (hit 4 13)) (hit 4 14))

private def spreadPath_080 : Route :=
  (splitY (splitY (splitY (hit 4 16) (splitY (hit 4 17) (hit 4 21))) (hit 4 22)) (hit 4 20))

private def spreadPath_081 : Route :=
  (splitY (splitY (splitY (hit 4 24) (splitY (hit 4 25) (hit 4 26))) (hit 4 29)) (hit 4 28))

private def spreadPath_082 : Route :=
  (splitY (splitY (splitY (hit 4 18) (splitY (hit 4 19) (splitX (hit 4 23) (hit 4 27)))) (hit 4 30)) (hit 4 31))

private def spreadPath_083 : Route :=
  (splitX (splitX (splitY (splitY (splitY (hit 4 32) (splitY (hit 4 36) (hit 4 33))) (hit 4 34)) (hit 4 37)) (splitY (splitY (splitY (splitX (hit 4 40) (hit 4 42)) (splitY (hit 4 38) (splitX (hit 4 41) (hit 4 43)))) (splitX (hit 4 35) (hit 4 44))) (hit 4 39))) (splitY (splitY (splitY (hit 4 48) (splitY (hit 4 50) (hit 4 51))) (hit 4 45)) (hit 4 49)))

private def spreadPath_084 : Route :=
  (splitX (splitX (splitX (splitX (splitX (splitY (splitY (splitY (hit 4 56) (splitY (splitY (splitY (hit 4 57) (hit 4 52)) (hit 4 53)) (splitY (splitY (hit 4 54) (hit 4 55)) (hit 4 46)))) (hit 4 47)) (splitY (hit 4 72) (hit 4 73))) (splitY (splitY (splitY (hit 4 60) (splitY (hit 4 64) (hit 4 65))) (hit 4 66)) (hit 4 67))) (splitX (splitY (splitY (splitY (hit 4 61) (splitY (splitY (hit 4 62) (hit 4 63)) (splitY (splitY (hit 4 68) (hit 4 69)) (hit 4 70)))) (hit 4 71)) (splitY (hit 4 74) (hit 4 75))) (splitY (splitY (splitY (hit 4 58) (splitY (hit 4 59) (hit 4 76))) (hit 4 77)) (hit 4 78)))) (splitY (splitY (splitY (hit 4 80) (splitY (hit 4 81) (splitX (hit 4 79) (hit 4 84)))) (hit 4 82)) (hit 4 83))) (splitY (splitY (splitY (hit 4 88) (splitY (hit 4 89) (hit 4 85))) (hit 4 86)) (hit 4 87))) (splitY (splitY (splitY (hit 4 90) (splitY (hit 4 91) (splitX (hit 4 92) (hit 4 94)))) (splitX (hit 5 0) (hit 5 8))) (splitX (hit 4 93) (hit 4 95))))

private def spreadPath_085 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 5 4) (hit 5 5)) (splitY (hit 5 6) (hit 5 7))) (splitX (splitY (splitY (hit 5 1) (hit 5 2)) (hit 5 3)) (splitY (splitY (hit 5 9) (hit 5 10)) (hit 5 11)))) (splitY (splitY (hit 5 12) (hit 5 13)) (hit 5 20))) (splitY (splitY (hit 5 22) (hit 5 23)) (hit 5 21)))

private def spreadPath_086 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 5 16) (hit 5 24)) (hit 5 25)) (splitY (splitY (hit 5 14) (hit 5 15)) (splitX (hit 5 26) (hit 5 27)))) (splitY (splitY (hit 5 17) (hit 5 28)) (hit 5 29))) (splitY (splitY (splitX (hit 5 18) (hit 5 19)) (hit 5 30)) (hit 5 31)))

private def spreadPath_087 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 5 32) (hit 5 33)) (splitY (hit 5 34) (hit 5 35))) (splitX (splitY (splitY (hit 5 36) (hit 5 40)) (splitY (hit 5 64) (splitY (hit 5 65) (hit 5 41)))) (splitY (splitY (splitX (hit 5 37) (hit 5 44)) (hit 5 42)) (hit 5 43)))) (splitY (splitY (hit 5 45) (hit 5 48)) (hit 5 49))) (splitY (splitY (splitX (hit 5 46) (hit 5 47)) (hit 5 50)) (hit 5 51)))

private def spreadPath_088 : Route :=
  (splitX (splitX (splitX (splitY (splitY (hit 5 52) (hit 5 53)) (hit 5 54)) (splitX (splitY (splitY (splitY (hit 5 56) (hit 5 57)) (hit 5 55)) (splitY (hit 5 66) (splitY (hit 5 67) (splitX (hit 5 60) (hit 5 61))))) (splitX (splitX (splitY (splitY (hit 5 39) (hit 5 69)) (splitY (hit 5 68) (splitY (hit 5 38) (splitX (hit 5 62) (hit 5 63))))) (splitY (splitY (splitY (hit 5 58) (hit 5 59)) (hit 5 70)) (splitY (hit 5 71) (splitY (hit 5 72) (splitY (hit 5 73) (hit 5 74)))))) (splitY (splitY (hit 5 76) (hit 5 77)) (splitY (hit 5 78) (splitY (hit 5 75) (hit 5 79))))))) (splitY (splitY (splitY (hit 5 80) (hit 5 81)) (hit 5 84)) (hit 5 85))) (splitY (splitY (splitX (hit 5 90) (hit 5 91)) (hit 5 88)) (hit 5 89)))

private def spreadPath_089 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 5 82) (hit 5 83)) (hit 5 86)) (hit 5 87)) (splitX (splitY (splitY (splitY (hit 5 92) (hit 5 93)) (hit 5 94)) (hit 5 95)) (splitX (splitY (splitY (splitY (hit 6 0) (splitY (hit 6 1) (hit 6 8))) (hit 6 9)) (splitY (hit 6 4) (splitY (hit 6 5) (splitX (hit 6 10) (hit 6 23))))) (splitX (splitX (splitY (splitY (splitY (hit 6 2) (splitY (hit 6 3) (hit 6 64))) (hit 6 55)) (splitY (splitX (hit 6 6) (hit 6 7)) (splitY (hit 6 13) (hit 6 14)))) (splitY (splitY (splitY (hit 6 16) (hit 6 20)) (hit 6 36)) (splitY (hit 6 17) (hit 6 37)))) (splitX (splitY (splitY (splitY (hit 6 28) (hit 6 29)) (splitX (hit 6 25) (hit 6 27))) (splitY (splitX (hit 6 26) (hit 6 24)) (splitY (hit 6 30) (hit 6 15)))) (splitY (splitY (splitY (hit 6 31) (splitX (hit 6 18) (hit 6 21))) (splitX (hit 6 19) (hit 6 38))) (splitX (splitY (splitY (hit 6 32) (hit 6 33)) (splitY (hit 6 80) (hit 6 81))) (splitY (hit 6 22) (hit 6 39))))))))) (splitY (splitY (splitY (hit 6 40) (hit 6 41)) (hit 6 44)) (hit 6 45))) (splitY (splitY (splitY (hit 6 42) (splitX (hit 6 43) (hit 6 48))) (hit 6 46)) (hit 6 47)))

private def spreadPath_090 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 6 52) (hit 6 53)) (hit 6 54)) (hit 6 56)) (splitX (splitY (splitY (splitY (hit 6 49) (hit 6 50)) (hit 6 51)) (hit 6 57)) (splitY (splitY (splitY (splitY (hit 9 24) (hit 9 25)) (splitX (hit 6 60) (splitX (splitY (hit 6 65) (hit 6 66)) (splitY (hit 6 67) (splitX (hit 6 76) (splitX (hit 6 84) (hit 6 78))))))) (splitX (hit 6 61) (splitX (splitX (hit 6 72) (hit 6 73)) (splitX (hit 6 77) (hit 6 79))))) (splitX (splitY (hit 6 62) (hit 6 63)) (splitY (splitX (splitX (hit 6 75) (hit 6 74)) (splitY (hit 6 34) (hit 6 35))) (splitY (hit 6 11) (hit 6 12))))))) (splitY (splitY (splitY (hit 6 68) (splitY (hit 6 70) (hit 7 36))) (splitY (hit 7 38) (hit 7 37))) (splitY (hit 6 91) (splitY (hit 6 82) (hit 6 83))))) (splitY (splitY (splitY (hit 6 69) (splitY (hit 6 71) (splitX (hit 7 0) (hit 7 2)))) (splitX (splitY (hit 7 28) (splitY (hit 7 29) (hit 6 92))) (splitX (splitY (hit 7 30) (splitY (hit 7 31) (hit 7 4))) (splitY (splitY (hit 7 12) (hit 7 13)) (splitY (hit 7 14) (splitX (hit 7 22) (hit 7 20))))))) (splitX (splitY (splitY (hit 6 93) (hit 6 94)) (splitY (hit 6 95) (hit 7 1))) (splitX (splitY (splitY (splitY (hit 7 7) (hit 7 5)) (splitY (hit 7 9) (hit 7 8))) (splitY (hit 7 17) (hit 7 18))) (splitY (splitX (splitY (splitY (hit 7 6) (hit 7 23)) (splitY (hit 7 10) (hit 7 11))) (splitY (splitY (splitX (hit 7 25) (hit 7 27)) (hit 7 21)) (splitY (splitX (hit 7 26) (hit 7 3)) (hit 7 24)))) (splitY (hit 7 19) (splitY (hit 7 15) (hit 7 16))))))))

private def spreadPath_091 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 7 32) (splitY (hit 7 33) (hit 7 39))) (hit 6 88)) (splitY (hit 6 89) (hit 6 90))) (splitX (splitY (splitY (splitY (hit 7 34) (splitY (hit 7 35) (hit 6 85))) (hit 6 86)) (hit 6 87)) (splitY (splitY (splitY (hit 7 40) (splitY (hit 7 41) (splitX (hit 7 44) (splitY (hit 7 52) (splitX (splitX (hit 7 48) (hit 7 49)) (splitX (hit 7 50) (hit 7 51))))))) (splitX (hit 7 45) (splitX (hit 7 46) (splitY (hit 9 64) (hit 9 65))))) (splitY (hit 7 42) (hit 7 43))))) (splitY (splitY (splitY (hit 7 56) (splitY (hit 7 57) (hit 7 65))) (hit 7 64)) (hit 7 66))) (splitY (splitY (splitY (hit 7 60) (splitY (hit 7 61) (splitX (hit 7 47) (hit 7 67)))) (hit 7 62)) (hit 7 63)))

private def spreadPath_092 : Route :=
  (splitX (splitX (splitY (splitX (splitY (splitY (hit 7 58) (splitY (hit 7 59) (splitY (hit 7 68) (hit 7 69)))) (hit 7 70)) (splitY (splitY (hit 7 72) (splitY (splitY (hit 7 73) (hit 7 74)) (splitY (splitY (hit 7 75) (hit 7 76)) (splitX (splitY (hit 7 80) (hit 7 81)) (splitX (splitY (hit 7 82) (hit 7 83)) (splitY (splitY (hit 7 84) (splitX (splitX (hit 7 87) (hit 7 92)) (splitX (splitX (hit 8 44) (hit 7 93)) (splitX (hit 8 45) (hit 7 94))))) (splitY (splitY (hit 7 85) (splitX (hit 7 79) (splitX (hit 7 88) (hit 7 89)))) (hit 7 86)))))))) (hit 7 77))) (splitY (hit 7 53) (splitX (hit 7 71) (hit 7 78)))) (splitY (splitY (splitY (hit 8 4) (splitY (hit 8 0) (splitY (hit 8 1) (hit 8 2)))) (hit 8 3)) (splitY (hit 8 12) (hit 8 5)))) (splitY (splitY (splitY (hit 8 6) (splitY (hit 7 95) (splitY (hit 8 8) (hit 8 9)))) (hit 8 10)) (splitY (hit 8 11) (hit 8 7))))

private def spreadPath_093 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 8 16) (splitX (hit 8 18) (hit 8 32))) (splitY (splitX (hit 10 70) (splitY (hit 8 24) (hit 8 25))) (splitY (splitY (hit 8 20) (splitY (hit 8 21) (hit 8 22))) (splitX (splitY (hit 8 17) (hit 10 71)) (splitX (splitY (hit 8 19) (splitY (hit 8 28) (hit 8 29))) (splitX (splitY (hit 8 63) (splitY (hit 8 30) (hit 8 31))) (splitY (splitY (splitY (hit 8 38) (hit 8 39)) (splitY (splitY (hit 8 40) (splitX (hit 8 48) (splitX (splitX (hit 8 54) (splitX (hit 8 64) (hit 8 56))) (splitX (hit 8 51) (hit 8 58))))) (splitX (hit 8 49) (splitX (splitX (hit 8 52) (hit 8 50)) (hit 8 47))))) (splitY (splitY (hit 8 41) (splitX (splitX (hit 8 53) (splitX (hit 7 90) (hit 7 91))) (splitX (splitX (hit 8 55) (splitX (hit 8 65) (splitX (splitX (splitY (hit 8 60) (splitY (hit 8 61) (hit 8 62))) (hit 8 57)) (hit 8 66)))) (splitX (hit 8 67) (hit 8 59))))) (splitY (hit 8 42) (splitY (hit 8 43) (hit 8 46))))))))))) (splitX (hit 8 13) (splitX (hit 8 36) (hit 8 33)))) (splitX (splitY (hit 8 14) (hit 8 15)) (splitY (hit 8 23) (splitX (hit 8 37) (hit 8 34))))) (splitY (splitY (splitY (hit 8 35) (splitY (hit 8 68) (splitY (hit 8 69) (splitY (splitY (hit 8 70) (splitY (splitY (hit 8 71) (hit 8 72)) (splitY (hit 8 73) (splitY (hit 8 74) (splitY (hit 8 75) (splitX (splitX (hit 8 88) (hit 8 90)) (splitY (hit 9 0) (hit 8 92)))))))) (splitY (splitY (hit 8 76) (splitY (hit 8 77) (hit 8 78))) (splitY (hit 8 79) (splitY (hit 8 80) (splitY (hit 8 81) (splitY (hit 8 82) (splitX (splitX (hit 8 89) (hit 8 91)) (hit 8 93))))))))))) (hit 8 83)) (splitY (hit 8 84) (splitY (hit 8 85) (hit 8 86))))) (splitY (splitY (splitY (splitX (splitY (hit 9 44) (hit 9 4)) (splitX (splitY (hit 9 26) (hit 9 27)) (splitX (hit 9 32) (hit 9 33)))) (splitY (splitX (hit 9 5) (hit 9 16)) (splitY (splitX (hit 9 6) (hit 9 17)) (splitY (splitY (hit 9 1) (splitX (splitY (hit 9 7) (splitY (hit 9 8) (splitY (hit 9 9) (hit 9 10)))) (splitY (hit 9 18) (hit 9 19)))) (splitY (splitY (hit 9 2) (splitX (hit 9 11) (hit 9 20))) (splitX (splitY (hit 9 12) (splitY (hit 9 13) (hit 9 14))) (hit 9 21))))))) (splitX (hit 9 15) (hit 9 28))) (splitY (hit 13 84) (splitY (hit 13 85) (hit 13 86)))))

private def spreadPath_094 : Route :=
  (splitY (splitY (splitY (splitX (splitX (splitX (hit 9 34) (splitX (hit 9 48) (splitY (hit 9 56) (hit 9 57)))) (hit 10 0)) (splitX (hit 10 3) (hit 9 81))) (splitY (splitY (splitX (splitY (hit 9 29) (hit 9 30)) (hit 10 13)) (splitY (hit 9 22) (hit 9 23))) (splitX (splitY (splitX (splitX (hit 9 35) (splitX (hit 9 49) (hit 10 74))) (hit 10 1)) (splitY (splitY (splitY (splitX (splitX (hit 9 36) (hit 9 45)) (hit 10 11)) (hit 9 31)) (splitX (splitX (splitY (hit 9 37) (hit 9 38)) (splitX (hit 9 50) (splitX (splitY (hit 9 60) (hit 9 61)) (splitX (splitX (hit 9 73) (splitY (splitY (hit 9 79) (hit 9 76)) (hit 9 77))) (splitX (splitX (hit 9 74) (splitY (splitY (hit 9 80) (splitX (hit 10 32) (hit 9 85))) (splitX (hit 10 33) (splitX (splitX (hit 9 88) (hit 9 89)) (hit 9 90))))) (splitY (hit 9 92) (hit 9 93))))))) (splitY (hit 10 2) (hit 10 4)))) (splitX (splitY (splitX (splitY (hit 9 39) (hit 9 40)) (splitY (hit 9 46) (splitX (hit 9 51) (splitX (hit 9 62) (splitX (splitY (hit 9 68) (hit 9 69)) (splitX (splitX (hit 9 84) (splitX (splitY (hit 9 70) (hit 9 71)) (splitY (hit 9 86) (hit 9 87)))) (hit 9 94))))))) (splitY (hit 6 58) (splitX (hit 9 41) (splitX (hit 9 52) (splitX (hit 9 55) (splitY (hit 7 54) (splitX (splitX (hit 9 72) (hit 9 78)) (splitX (splitX (hit 9 75) (splitX (hit 10 34) (splitX (hit 10 35) (hit 9 91)))) (hit 9 95))))))))) (splitY (splitY (hit 10 5) (hit 10 6)) (splitY (hit 10 7) (hit 10 8)))))) (splitY (hit 10 14) (splitY (splitY (splitY (hit 10 15) (hit 10 16)) (splitX (splitY (hit 10 24) (hit 10 29)) (splitX (splitY (hit 10 26) (splitX (hit 10 30) (hit 10 31))) (splitY (splitX (hit 10 40) (hit 10 42)) (splitY (hit 10 58) (splitY (hit 10 59) (splitX (hit 10 41) (hit 10 43)))))))) (splitY (splitY (hit 10 17) (splitY (hit 10 18) (splitX (hit 10 28) (hit 9 82)))) (splitY (hit 10 19) (splitX (hit 10 25) (splitX (hit 10 27) (splitX (hit 10 44) (hit 10 45))))))))))) (splitX (splitX (splitX (hit 9 42) (splitX (hit 9 53) (splitX (hit 9 63) (splitY (hit 9 66) (hit 9 67))))) (hit 10 9)) (splitX (hit 10 36) (splitY (hit 9 83) (hit 10 88))))) (splitX (splitX (splitY (splitX (hit 9 43) (hit 9 47)) (splitY (hit 6 59) (splitX (hit 8 87) (splitX (hit 9 54) (hit 10 75))))) (splitY (hit 10 10) (splitY (hit 10 20) (hit 10 21)))) (splitY (hit 10 12) (splitY (hit 10 22) (hit 10 23)))))

private def spreadPath_095 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 10 48) (splitX (hit 10 67) (splitY (hit 9 58) (hit 9 59)))) (splitY (splitX (hit 10 49) (splitX (hit 10 68) (splitY (hit 8 26) (hit 8 27)))) (splitY (splitX (hit 10 72) (splitY (hit 10 60) (hit 10 61))) (splitY (splitY (splitY (splitX (hit 10 50) (hit 10 62)) (hit 10 37)) (splitX (splitY (hit 10 52) (hit 10 53)) (splitX (splitY (hit 10 69) (hit 10 76)) (splitX (hit 10 78) (splitY (splitY (hit 11 72) (splitX (hit 10 84) (hit 10 86))) (splitY (hit 11 73) (splitX (splitY (hit 10 85) (hit 11 1)) (splitY (hit 10 87) (hit 11 3))))))))) (splitY (splitX (splitY (hit 10 54) (hit 10 55)) (splitY (hit 10 63) (splitX (hit 10 77) (splitX (hit 10 79) (splitX (splitY (hit 11 2) (hit 11 0)) (splitX (splitX (hit 11 4) (hit 11 6)) (hit 11 7))))))) (splitY (hit 10 38) (splitX (hit 10 46) (splitX (hit 10 80) (splitX (hit 10 56) (splitX (splitX (hit 10 92) (splitY (hit 7 55) (hit 10 94))) (splitX (splitX (hit 10 89) (hit 11 8)) (hit 11 10)))))))))))) (splitX (hit 10 47) (splitX (hit 10 81) (splitX (hit 10 57) (splitX (splitX (hit 10 93) (hit 10 95)) (splitX (splitX (splitY (splitY (hit 10 90) (hit 11 5)) (hit 10 91)) (hit 11 9)) (hit 11 11))))))) (splitY (splitX (hit 10 51) (hit 10 64)) (splitY (hit 10 39) (splitX (hit 10 73) (splitY (hit 10 65) (hit 10 66)))))) (splitY (splitY (splitY (hit 11 12) (splitY (hit 11 13) (splitY (hit 11 24) (splitY (splitY (hit 11 20) (hit 11 16)) (splitY (splitY (hit 11 17) (hit 11 18)) (hit 11 19)))))) (hit 11 21)) (splitY (hit 11 22) (hit 11 23)))) (splitY (splitY (splitY (hit 11 14) (splitY (hit 11 15) (splitY (hit 11 25) (splitY (splitY (hit 11 26) (splitX (hit 11 32) (hit 11 34))) (splitY (splitY (hit 11 27) (hit 11 28)) (splitX (hit 11 33) (hit 11 35))))))) (hit 11 29)) (splitY (hit 11 30) (hit 11 31))))

private def spreadPath_096 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 11 80) (splitX (hit 11 56) (splitY (hit 11 64) (hit 11 65)))) (splitY (splitX (hit 11 81) (splitY (hit 11 48) (splitX (hit 11 57) (hit 12 30)))) (splitY (splitX (hit 11 40) (splitY (hit 11 49) (hit 11 50))) (splitY (splitY (splitY (hit 11 36) (hit 11 37)) (splitX (hit 11 41) (splitX (splitY (hit 11 58) (hit 11 59)) (splitY (splitY (hit 12 31) (hit 12 28)) (splitX (hit 12 29) (splitY (hit 12 36) (hit 12 37))))))) (splitX (splitY (splitY (hit 11 42) (hit 11 43)) (hit 11 44)) (splitY (splitY (hit 11 51) (splitX (splitY (hit 11 60) (hit 11 61)) (splitY (hit 12 40) (hit 12 41)))) (splitY (hit 11 52) (splitX (hit 11 62) (splitX (hit 11 68) (hit 11 76)))))))))) (splitX (hit 11 45) (splitX (hit 11 63) (splitX (hit 11 69) (splitY (splitY (hit 11 77) (hit 11 78)) (hit 11 79)))))) (splitX (splitY (hit 11 46) (hit 11 47)) (splitY (hit 11 53) (splitY (hit 11 54) (hit 11 55))))) (splitY (splitY (splitY (hit 11 88) (splitY (hit 11 89) (splitY (hit 12 16) (splitY (splitY (hit 12 17) (hit 11 84)) (splitY (splitY (hit 12 4) (hit 12 5)) (hit 11 85)))))) (hit 12 0)) (hit 12 1))) (splitY (splitY (splitY (hit 11 82) (splitY (hit 11 83) (splitY (hit 11 92) (splitY (splitY (hit 11 93) (splitX (hit 12 8) (hit 12 10))) (splitY (splitY (hit 11 94) (hit 11 95)) (splitX (hit 12 9) (hit 12 11))))))) (hit 12 2)) (hit 12 3)))

private def spreadPath_097 : Route :=
  (splitX (splitX (splitX (splitY (splitY (splitY (hit 11 90) (splitY (hit 11 91) (splitY (hit 12 13) (splitY (splitY (hit 12 12) (hit 11 86)) (splitY (splitY (hit 12 6) (hit 12 7)) (hit 11 87)))))) (hit 12 14)) (hit 12 15)) (splitY (splitY (splitY (splitX (hit 12 93) (splitY (hit 11 66) (hit 11 67))) (splitY (splitX (hit 12 24) (splitY (hit 12 32) (hit 12 33))) (splitY (splitX (hit 12 25) (splitY (hit 12 34) (hit 12 35))) (splitY (splitY (splitY (hit 11 38) (hit 11 39)) (splitX (hit 12 26) (splitY (splitY (hit 13 0) (hit 13 1)) (splitY (hit 12 38) (hit 12 39))))) (splitY (splitY (hit 12 78) (splitX (hit 12 27) (splitY (hit 12 42) (hit 12 43)))) (splitY (hit 12 79) (splitX (hit 11 70) (splitX (hit 10 82) (hit 12 44))))))))) (splitX (hit 11 71) (splitX (hit 10 83) (hit 12 45)))) (splitY (hit 12 20) (splitY (hit 12 21) (hit 12 77))))) (splitY (splitY (splitY (hit 12 48) (splitY (hit 12 49) (splitY (hit 12 18) (splitY (splitY (hit 12 19) (hit 12 50)) (splitY (splitY (hit 12 51) (hit 12 52)) (hit 12 64)))))) (hit 12 53)) (hit 12 65))) (splitY (splitY (splitY (hit 12 56) (splitY (hit 12 57) (splitY (hit 12 58) (splitY (splitY (hit 12 59) (splitY (hit 12 60) (hit 12 61))) (splitY (splitY (hit 12 62) (splitY (hit 12 63) (hit 12 54))) (splitX (hit 12 66) (hit 12 68))))))) (hit 12 55)) (splitX (hit 12 67) (hit 12 69))))

private def spreadPath_098 : Route :=
  (splitX (splitX (splitY (splitY (splitY (splitX (hit 12 72) (splitX (hit 12 94) (splitY (hit 13 8) (hit 13 9)))) (splitY (splitX (hit 12 73) (splitX (hit 12 88) (splitY (hit 13 10) (hit 11 74)))) (splitY (splitX (hit 12 74) (splitY (hit 12 84) (hit 12 85))) (splitY (splitY (splitY (hit 13 40) (hit 13 41)) (splitX (hit 12 75) (splitX (hit 12 89) (splitY (splitY (hit 13 2) (hit 13 3)) (splitY (hit 11 75) (hit 13 4)))))) (splitX (splitY (splitY (hit 12 76) (hit 12 82)) (hit 12 70)) (splitY (splitY (hit 12 86) (splitX (hit 12 90) (splitY (hit 13 5) (hit 13 6)))) (splitX (hit 12 91) (splitY (hit 13 7) (splitX (hit 14 92) (hit 12 47)))))))))) (splitX (hit 12 83) (splitX (hit 12 92) (hit 12 46)))) (splitX (hit 12 71) (splitY (hit 12 22) (splitY (hit 12 23) (hit 12 87))))) (splitY (splitY (splitY (hit 12 95) (splitY (hit 13 12) (splitY (hit 13 13) (splitY (splitY (hit 13 14) (hit 13 15)) (splitY (hit 13 16) (hit 13 17)))))) (hit 13 18)) (hit 13 19))) (splitY (splitY (splitY (hit 13 20) (splitY (hit 13 21) (splitY (hit 13 22) (splitY (splitY (hit 13 23) (hit 13 24)) (splitY (splitX (hit 14 36) (hit 14 37)) (hit 13 25)))))) (hit 13 26)) (hit 13 27)))

private def spreadPath_099 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 13 72) (hit 13 73)) (splitY (hit 13 32) (hit 13 33))) (splitY (splitY (splitY (hit 13 34) (hit 13 35)) (splitY (hit 13 36) (hit 13 37))) (splitY (splitY (splitY (hit 13 38) (hit 13 39)) (splitY (hit 12 80) (hit 12 81))) (splitX (splitX (splitY (splitY (splitY (hit 13 42) (hit 13 43)) (splitX (hit 13 44) (splitX (hit 14 4) (splitY (splitY (hit 13 60) (hit 13 61)) (splitY (hit 13 62) (hit 13 63)))))) (splitX (splitY (hit 13 45) (hit 13 46)) (splitY (splitY (hit 13 49) (splitY (hit 13 50) (hit 13 51))) (splitY (hit 13 52) (splitY (hit 13 53) (hit 13 54)))))) (splitY (hit 13 64) (hit 13 65))) (splitX (hit 13 66) (splitX (hit 13 67) (hit 13 30))))))) (splitX (splitX (splitX (hit 13 47) (hit 13 55)) (hit 13 68)) (hit 13 70))) (splitX (splitX (splitX (hit 13 48) (splitY (hit 13 11) (splitY (hit 14 72) (hit 14 73)))) (hit 13 69)) (hit 13 71)))

private def spreadPath_100 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 13 74) (hit 13 75)) (splitY (hit 13 31) (hit 13 76))) (splitY (splitY (splitY (hit 13 77) (hit 13 78)) (splitY (hit 13 79) (hit 13 80))) (splitY (splitX (splitX (splitY (hit 14 40) (hit 14 41)) (hit 14 12)) (hit 14 14)) (splitY (splitX (splitX (splitX (hit 13 88) (splitX (hit 13 90) (splitY (hit 13 58) (splitX (hit 14 5) (splitY (hit 14 76) (hit 14 77)))))) (hit 14 13)) (hit 14 15)) (splitY (splitX (splitX (splitX (hit 14 0) (splitY (hit 13 92) (splitY (hit 13 93) (hit 13 94)))) (hit 14 2)) (hit 14 10)) (splitY (hit 13 81) (splitY (hit 13 82) (splitY (hit 13 83) (splitY (hit 13 28) (hit 13 29)))))))))) (splitX (splitX (splitX (hit 14 1) (hit 13 95)) (hit 14 3)) (hit 14 11))) (splitX (splitX (splitX (hit 13 89) (splitX (hit 13 91) (splitY (hit 13 59) (hit 13 57)))) (splitY (hit 14 16) (hit 14 17))) (splitY (hit 14 18) (hit 14 19))))

private def spreadPath_101 : Route :=
  (splitY (splitY (splitY (splitY (splitY (hit 14 20) (hit 14 21)) (splitY (hit 14 22) (hit 14 23))) (splitY (splitY (splitY (hit 14 24) (hit 14 25)) (splitY (hit 14 26) (hit 14 27))) (splitY (splitX (splitX (splitY (hit 14 42) (hit 14 43)) (hit 14 52)) (hit 15 16)) (splitY (splitX (splitX (splitX (hit 9 3) (splitX (hit 14 45) (splitY (hit 14 48) (splitY (hit 14 49) (hit 14 78))))) (hit 14 80)) (hit 15 17)) (splitY (splitY (hit 14 28) (splitY (hit 14 29) (splitY (splitY (hit 14 30) (hit 14 31)) (hit 14 32)))) (splitY (hit 14 33) (splitY (hit 14 34) (splitY (hit 14 35) (splitY (hit 8 94) (hit 8 95)))))))))) (splitX (splitY (hit 14 38) (hit 14 39)) (hit 14 56))) (splitX (splitX (splitY (hit 13 87) (splitX (hit 14 44) (splitX (hit 14 46) (hit 14 79)))) (hit 14 81)) (splitY (hit 14 57) (hit 15 18))))

private def spreadPath_102 : Route :=
  (splitY (splitY (splitY (splitX (splitY (hit 14 8) (hit 14 9)) (hit 15 4)) (splitY (splitY (hit 14 68) (hit 14 60)) (splitY (splitY (hit 14 61) (hit 14 62)) (splitY (splitX (splitX (splitX (hit 14 47) (splitY (hit 14 50) (splitY (hit 14 51) (hit 15 0)))) (hit 14 84)) (hit 15 20)) (splitY (splitY (hit 14 63) (splitY (hit 14 64) (splitY (hit 14 65) (hit 14 66)))) (splitY (hit 14 67) (splitY (hit 14 69) (splitY (hit 14 70) (hit 14 71))))))))) (splitX (hit 14 88) (hit 15 28))) (splitY (hit 14 58) (splitY (hit 14 74) (hit 14 75))))

private def spreadPath_103 : Route :=
  (splitY (splitY (splitY (hit 14 53) (splitY (hit 14 54) (splitY (hit 14 55) (splitY (splitX (splitX (splitY (hit 15 1) (splitY (hit 15 2) (hit 15 3))) (hit 15 19)) (hit 15 32)) (splitY (splitY (hit 14 89) (splitY (hit 14 90) (splitX (hit 14 93) (hit 15 33)))) (splitX (splitY (hit 14 94) (hit 14 95)) (hit 15 34))))))) (hit 14 91)) (splitY (hit 14 59) (hit 13 56)))

private def spreadPath_104 : Route :=
  (splitY (splitY (splitY (hit 14 82) (splitY (hit 15 8) (splitY (hit 15 9) (splitY (splitX (splitX (splitY (hit 14 6) (hit 14 7)) (hit 15 21)) (hit 15 22)) (splitY (splitY (hit 15 10) (splitY (hit 15 11) (hit 15 12))) (splitY (hit 15 13) (hit 15 14))))))) (hit 15 15)) (hit 14 83))

private def spreadPath_105 : Route :=
  (splitY (splitY (splitY (hit 15 5) (splitY (hit 15 6) (splitY (hit 15 7) (splitY (splitX (splitX (hit 15 23) (hit 14 85)) (hit 14 86)) (splitY (splitY (hit 15 24) (splitY (hit 15 25) (hit 15 26))) (splitY (hit 15 27) (hit 15 29))))))) (hit 15 30)) (hit 15 31))

private def spreadPath_106 : Route :=
  (splitY (splitY (splitY (hit 15 44) (splitY (hit 15 45) (splitY (hit 15 36) (splitY (splitY (hit 15 37) (hit 15 38)) (splitY (splitY (hit 15 39) (splitY (hit 15 40) (hit 15 41))) (splitX (hit 15 52) (hit 15 35))))))) (hit 15 42)) (hit 15 43))

private def spreadPath_107 : Route :=
  (splitY (splitY (splitY (hit 15 46) (splitY (hit 15 47) (splitY (hit 15 48) (splitY (splitX (hit 14 87) (hit 15 56)) (splitY (splitY (hit 15 49) (splitY (hit 15 50) (hit 15 51))) (hit 15 53)))))) (hit 15 54)) (hit 15 55))

private def spreadPath_108 : Route :=
  (splitY (splitY (splitY (hit 15 64) (splitY (hit 15 65) (splitY (hit 15 60) (splitY (hit 15 68) (splitY (splitX (splitY (hit 15 57) (hit 15 58)) (hit 15 59)) (hit 15 61)))))) (hit 15 62)) (hit 15 63))

private def spreadPath_109 : Route :=
  (splitY (splitY (splitY (hit 15 66) (splitY (hit 15 67) (splitY (hit 15 69) (splitY (hit 15 70) (splitY (splitY (hit 15 71) (hit 15 72)) (hit 15 73)))))) (hit 15 74)) (hit 15 75))

private def spreadPath_110 : Route :=
  (splitY (splitY (splitY (hit 15 76) (splitY (hit 15 77) (splitY (hit 15 84) (splitY (hit 15 86) (splitY (splitY (hit 15 80) (hit 15 81)) (hit 15 82)))))) (hit 15 83)) (hit 15 87))

private def spreadPath_111 : Route :=
  (splitY (splitY (splitY (hit 15 78) (splitY (hit 15 79) (splitY (hit 15 92) (splitX (splitX (splitX (hit 15 88) (hit 16 42)) (hit 15 85)) (hit 15 95))))) (hit 15 93)) (hit 15 94))

private def spreadPath_112 : Route :=
  (splitY (splitY (splitY (hit 16 0) (splitY (hit 16 1) (splitX (splitX (splitY (hit 16 40) (hit 16 41)) (hit 16 5)) (hit 16 13)))) (hit 16 8)) (hit 16 9))

private def spreadPath_113 : Route :=
  (splitY (splitY (splitY (hit 16 2) (splitY (hit 16 3) (splitX (splitX (splitX (hit 16 4) (hit 16 43)) (hit 16 6)) (hit 16 7)))) (hit 16 10)) (hit 16 11))

private def spreadPath_114 : Route :=
  (splitY (splitY (splitY (hit 16 17) (splitY (hit 16 16) (splitX (splitX (hit 16 20) (hit 16 32)) (hit 16 14)))) (hit 16 24)) (hit 16 25))

private def spreadPath_115 : Route :=
  (splitY (splitY (splitY (hit 16 18) (splitY (hit 16 19) (splitX (splitX (hit 16 21) (hit 16 36)) (hit 16 37)))) (hit 16 27)) (hit 16 26))

private def spreadPath_116 : Route :=
  (splitY (splitY (splitY (hit 16 28) (splitY (hit 16 29) (splitX (splitX (hit 16 22) (hit 16 33)) (hit 16 38)))) (hit 16 30)) (hit 16 31))

private def spreadPath_117 : Route :=
  (splitY (splitY (splitY (hit 16 15) (splitY (hit 16 39) (splitX (splitX (hit 16 23) (hit 15 89)) (hit 15 90)))) (hit 16 44)) (hit 16 45))

private def spreadPath_118 : Route :=
  (splitY (splitY (splitY (hit 16 48) (splitY (hit 16 49) (splitX (splitX (hit 16 34) (hit 16 35)) (hit 15 91)))) (hit 16 46)) (hit 16 47))

private def spreadPath_119 : Route :=
  (splitY (splitY (splitY (hit 16 50) (splitY (hit 16 51) (splitY (hit 16 52) (hit 16 62)))) (hit 16 63)) (hit 16 54))

private def spreadPath_120 : Route :=
  (splitY (splitY (splitY (hit 16 12) (splitY (hit 16 58) (splitY (hit 16 53) (hit 16 60)))) (hit 16 61)) (hit 16 55))

private def spreadPath_121 : Route :=
  (splitY (splitY (splitY (hit 16 56) (splitY (hit 16 57) (splitY (hit 16 72) (hit 16 64)))) (hit 16 75)) (hit 16 65))

private def spreadPath_122 : Route :=
  (splitY (splitY (splitY (hit 16 68) (splitY (hit 16 69) (splitY (hit 16 73) (hit 16 66)))) (hit 16 74)) (hit 16 67))

private def spreadPath_123 : Route :=
  (splitY (splitY (splitY (hit 16 70) (splitY (hit 16 71) (splitY (hit 16 76) (hit 16 77)))) (hit 16 84)) (hit 16 78))

private def spreadPath_124 : Route :=
  (splitY (splitY (splitY (hit 16 80) (splitY (hit 16 81) (splitY (hit 16 59) (hit 16 82)))) (hit 16 83)) (hit 16 79))

private def spreadPath_125 : Route :=
  (splitY (splitY (splitY (hit 16 85) (splitY (hit 16 88) (splitX (hit 16 93) (hit 16 87)))) (hit 16 86)) (hit 16 89))

private def spreadPath_126 : Route :=
  (splitY (splitY (splitY (hit 17 0) (splitY (hit 16 90) (splitX (hit 16 92) (hit 16 94)))) (hit 17 1)) (hit 16 91))

private def spreadPath_127 : Route :=
  (splitY (splitY (splitY (hit 17 2) (splitY (hit 17 8) (splitX (hit 16 95) (hit 17 12)))) (hit 17 3)) (hit 17 9))

private def spreadPath_128 : Route :=
  (splitY (splitY (splitY (hit 17 4) (splitY (hit 17 10) (splitX (hit 17 13) (hit 17 16)))) (hit 17 5)) (hit 17 11))

private def spreadPath_129 : Route :=
  (splitY (splitY (splitY (hit 17 6) (splitX (splitY (hit 17 14) (hit 17 15)) (hit 17 20))) (hit 17 7)) (hit 17 24))

private def spreadPath_130 : Route :=
  (splitY (splitY (splitY (hit 17 21) (splitY (hit 17 22) (hit 17 25))) (hit 17 23)) (hit 17 26))

private def spreadPath_131 : Route :=
  (splitY (splitY (splitY (hit 17 17) (splitY (hit 17 28) (hit 17 18))) (hit 17 29)) (hit 17 30))

private def spreadPath_132 : Route :=
  (splitY (splitY (splitY (hit 17 32) (splitY (hit 17 33) (hit 17 19))) (hit 17 36)) (splitX (hit 17 27) (hit 17 84)))

private def spreadPath_133 : Route :=
  (splitY (splitY (splitY (hit 17 34) (splitY (hit 17 35) (hit 17 40))) (hit 17 37)) (splitY (hit 17 38) (hit 17 39)))

private def spreadPath_134 : Route :=
  (splitY (splitY (splitY (hit 17 41) (splitY (hit 17 44) (hit 17 42))) (hit 17 45)) (splitY (hit 17 46) (hit 17 47)))

private def spreadPath_135 : Route :=
  (splitY (splitY (splitY (hit 17 43) (splitY (hit 17 48) (hit 17 49))) (hit 17 52)) (splitY (hit 17 56) (splitY (hit 17 53) (hit 17 54))))

private def spreadPath_136 : Route :=
  (splitY (splitY (splitY (hit 17 57) (splitY (hit 17 50) (hit 17 51))) (hit 17 58)) (splitY (hit 17 59) (splitX (splitY (hit 17 60) (splitX (hit 17 55) (splitY (hit 17 80) (hit 17 81)))) (splitY (hit 17 31) (splitX (splitY (hit 17 64) (splitY (hit 17 65) (splitY (hit 17 68) (splitY (hit 17 69) (hit 17 70))))) (splitY (hit 17 66) (splitY (hit 17 67) (splitX (splitY (hit 17 71) (splitX (splitY (hit 17 72) (hit 17 73)) (splitY (hit 17 74) (hit 17 75)))) (splitY (hit 17 76) (splitY (hit 17 77) (hit 17 78)))))))))))

private def spreadPath_137 : Route :=
  (splitY (splitY (splitY (hit 17 86) (splitX (splitY (hit 17 93) (hit 17 94)) (hit 17 82))) (hit 17 61)) (splitY (hit 17 62) (splitY (hit 17 63) (splitX (hit 17 79) (hit 17 83)))))

private def spreadPath_138 : Route :=
  (splitY (splitY (splitY (hit 17 87) (splitX (splitY (hit 17 92) (hit 17 95)) (hit 17 85))) (hit 17 90)) (hit 17 91))

private def spreadPath_139 : Route :=
  (splitY (splitY (splitX (splitX (splitY (hit 18 0) (hit 18 1)) (hit 18 16)) (hit 18 20)) (hit 17 88)) (hit 17 89))

private def spreadPath_140 : Route :=
  (splitY (splitY (splitY (hit 18 4) (splitY (hit 18 5) (hit 18 8))) (hit 18 9)) (hit 18 11))

private def spreadPath_141 : Route :=
  (splitY (splitY (splitY (hit 18 6) (splitY (hit 18 7) (hit 18 10))) (hit 18 12)) (hit 18 13))

private def spreadPath_142 : Route :=
  (splitY (splitY (splitY (hit 18 2) (hit 18 3)) (hit 18 14)) (hit 18 15))

private def spreadPath_143 : Route :=
  (splitY (splitY (hit 18 17) (hit 18 18)) (hit 18 19))

private def spreadPath_144 : Route :=
  (hit 18 21)

private def spreadPath_145 : Route :=
  (hit 18 22)

private def spreadPath_146 : Route :=
  (hit 18 23)

private def spreadPath_147 : Route :=
  (hit 18 24)

private def spreadPath_148 : Route :=
  (hit 18 25)

private def spreadPath_149 : Route :=
  (hit 18 26)

private def spreadPath_150 : Route :=
  (hit 18 27)

private def spreadPath_151 : Route :=
  (hit 18 28)

private def spreadPath_152 : Route :=
  (hit 18 29)

private def spreadPath_153 : Route :=
  (hit 18 30)

private def spreadPath_154 : Route :=
  (hit 18 31)

private def spreadPath_155 : Route :=
  (hit 18 32)

private def spreadPath_156 : Route :=
  (hit 18 33)

private def spreadPath_157 : Route :=
  (hit 18 34)

private def spreadPath_158 : Route :=
  (hit 18 35)

private def spreadPath_159 : Route :=
  (hit 18 36)

private def spreadPath_160 : Route :=
  (hit 18 37)

private def spreadPath_161 : Route :=
  (hit 18 38)

private def spreadPath_162 : Route :=
  (hit 18 39)

private def spreadPath_163 : Route :=
  (hit 18 40)

private def spreadPath_164 : Route :=
  (hit 18 41)

private def spreadPath_165 : Route :=
  (hit 18 42)

private def spreadPath_166 : Route :=
  (hit 18 43)

private def spreadPath_167 : Route :=
  (hit 18 44)

private def spreadPath_168 : Route :=
  (hit 18 45)

private def spreadPath_169 : Route :=
  (hit 18 46)

private def spreadPath_170 : Route :=
  (hit 18 47)

private def spreadPath_171 : Route :=
  (hit 18 48)

def spreadPaths (h : ℕ) : Route :=
  [spreadPath_000, spreadPath_001, spreadPath_002, spreadPath_003, spreadPath_004, spreadPath_005, spreadPath_006, spreadPath_007, spreadPath_008, spreadPath_009, spreadPath_010, spreadPath_011, spreadPath_012, spreadPath_013, spreadPath_014, spreadPath_015, spreadPath_016, spreadPath_017, spreadPath_018, spreadPath_019, spreadPath_020, spreadPath_021, spreadPath_022, spreadPath_023, spreadPath_024, spreadPath_025, spreadPath_026, spreadPath_027, spreadPath_028, spreadPath_029, spreadPath_030, spreadPath_031, spreadPath_032, spreadPath_033, spreadPath_034, spreadPath_035, spreadPath_036, spreadPath_037, spreadPath_038, spreadPath_039, spreadPath_040, spreadPath_041, spreadPath_042, spreadPath_043, spreadPath_044, spreadPath_045, spreadPath_046, spreadPath_047, spreadPath_048, spreadPath_049, spreadPath_050, spreadPath_051, spreadPath_052, spreadPath_053, spreadPath_054, spreadPath_055, spreadPath_056, spreadPath_057, spreadPath_058, spreadPath_059, spreadPath_060, spreadPath_061, spreadPath_062, spreadPath_063, spreadPath_064, spreadPath_065, spreadPath_066, spreadPath_067, spreadPath_068, spreadPath_069, spreadPath_070, spreadPath_071, spreadPath_072, spreadPath_073, spreadPath_074, spreadPath_075, spreadPath_076, spreadPath_077, spreadPath_078, spreadPath_079, spreadPath_080, spreadPath_081, spreadPath_082, spreadPath_083, spreadPath_084, spreadPath_085, spreadPath_086, spreadPath_087, spreadPath_088, spreadPath_089, spreadPath_090, spreadPath_091, spreadPath_092, spreadPath_093, spreadPath_094, spreadPath_095, spreadPath_096, spreadPath_097, spreadPath_098, spreadPath_099, spreadPath_100, spreadPath_101, spreadPath_102, spreadPath_103, spreadPath_104, spreadPath_105, spreadPath_106, spreadPath_107, spreadPath_108, spreadPath_109, spreadPath_110, spreadPath_111, spreadPath_112, spreadPath_113, spreadPath_114, spreadPath_115, spreadPath_116, spreadPath_117, spreadPath_118, spreadPath_119, spreadPath_120, spreadPath_121, spreadPath_122, spreadPath_123, spreadPath_124, spreadPath_125, spreadPath_126, spreadPath_127, spreadPath_128, spreadPath_129, spreadPath_130, spreadPath_131, spreadPath_132, spreadPath_133, spreadPath_134, spreadPath_135, spreadPath_136, spreadPath_137, spreadPath_138, spreadPath_139, spreadPath_140, spreadPath_141, spreadPath_142, spreadPath_143, spreadPath_144, spreadPath_145, spreadPath_146, spreadPath_147, spreadPath_148, spreadPath_149, spreadPath_150, spreadPath_151, spreadPath_152, spreadPath_153, spreadPath_154, spreadPath_155, spreadPath_156, spreadPath_157, spreadPath_158, spreadPath_159, spreadPath_160, spreadPath_161, spreadPath_162, spreadPath_163, spreadPath_164, spreadPath_165, spreadPath_166, spreadPath_167, spreadPath_168, spreadPath_169, spreadPath_170, spreadPath_171].getD h (hit 0 0)

theorem spreadCovered : Covered 16 spreadGroups spreadPaths := by
  unfold Covered
  decide +kernel

end EdenPrice.Cover01
#print axioms EdenPrice.Cover01.spreadGroups_eq
#print axioms EdenPrice.Cover01.spreadCovered

namespace EdenPrice
open Cover01
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 3000000

theorem certified_of_spreadPlan (A : ℕ → ℕ → ℤ)
    (tests : ∀ row ∈ spreadPlan, ∀ k < 156, row.2.2.2.testBit k = true →
      BlockBound 16 A row.1 row.2.1 k row.2.2.1) : Certified g01 16 A := by
  apply certified_of_coverage 16 A spreadGroups spreadPaths spreadCovered
  rw [spreadGroups_eq]
  exact tests

end EdenPrice
#print axioms EdenPrice.certified_of_spreadPlan
