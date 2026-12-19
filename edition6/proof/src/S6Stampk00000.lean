import S6Tag
import S6Forestk00000
import S6Raw0000

namespace EdenSix.Rk00000
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 20000000
set_option exponentiation.threshold 30000000

theorem colsCount : c0000.length = 276 := by decide +kernel
theorem funds : under forest book paymentR flagR = true := by decide +kernel
theorem okbranchforest754 : LeftTag (leftPass book paymentL 0 flagL) branchforest754 := ⟨by decide +kernel⟩
theorem okbranchforest766 : LeftTag (leftPass book paymentL 0 flagL) branchforest766 := ⟨by decide +kernel⟩
theorem okbranchforest767 : LeftTag (leftPass book paymentL 0 flagL) branchforest767 := tagTree (k:=6201) okbranchforest754 okbranchforest766
theorem okbranchforest784 : LeftTag (leftPass book paymentL 0 flagL) branchforest784 := ⟨by decide +kernel⟩
theorem okbranchforest863 : LeftTag (leftPass book paymentL 0 flagL) branchforest863 := ⟨by decide +kernel⟩
theorem okbranchforest864 : LeftTag (leftPass book paymentL 0 flagL) branchforest864 := tagTree (k:=923) okbranchforest784 okbranchforest863
theorem okbranchforest865 : LeftTag (leftPass book paymentL 0 flagL) branchforest865 := tagTree (k:=7586) okbranchforest767 okbranchforest864
theorem okbranchforest880 : LeftTag (leftPass book paymentL 0 flagL) branchforest880 := ⟨by decide +kernel⟩
theorem okbranchforest969 : LeftTag (leftPass book paymentL 0 flagL) branchforest969 := ⟨by decide +kernel⟩
theorem okbranchforest970 : LeftTag (leftPass book paymentL 0 flagL) branchforest970 := tagTree (k:=1079) okbranchforest880 okbranchforest969
theorem okbranchforest1052 : LeftTag (leftPass book paymentL 0 flagL) branchforest1052 := ⟨by decide +kernel⟩
theorem okbranchforest1059 : LeftTag (leftPass book paymentL 0 flagL) branchforest1059 := ⟨by decide +kernel⟩
theorem okbranchforest1060 : LeftTag (leftPass book paymentL 0 flagL) branchforest1060 := tagTree (k:=1846) okbranchforest1052 okbranchforest1059
theorem okbranchforest1061 : LeftTag (leftPass book paymentL 0 flagL) branchforest1061 := tagTree (k:=12316) okbranchforest970 okbranchforest1060
theorem okbranchforest1062 : LeftTag (leftPass book paymentL 0 flagL) branchforest1062 := tagTree (k:=9282) okbranchforest865 okbranchforest1061
theorem okbranchforest1096 : LeftTag (leftPass book paymentL 0 flagL) branchforest1096 := ⟨by decide +kernel⟩
theorem okbranchforest1108 : LeftTag (leftPass book paymentL 0 flagL) branchforest1108 := ⟨by decide +kernel⟩
theorem okbranchforest1109 : LeftTag (leftPass book paymentL 0 flagL) branchforest1109 := tagTree (k:=926) okbranchforest1096 okbranchforest1108
theorem okbranchforest1183 : LeftTag (leftPass book paymentL 0 flagL) branchforest1183 := ⟨by decide +kernel⟩
theorem okbranchforest1186 : LeftTag (leftPass book paymentL 0 flagL) branchforest1186 := ⟨by decide +kernel⟩
theorem okbranchforest1187 : LeftTag (leftPass book paymentL 0 flagL) branchforest1187 := tagTree (k:=5998) okbranchforest1183 okbranchforest1186
theorem okbranchforest1188 : LeftTag (leftPass book paymentL 0 flagL) branchforest1188 := tagTree (k:=1701) okbranchforest1109 okbranchforest1187
theorem okbranchforest1189 : LeftTag (leftPass book paymentL 0 flagL) branchforest1189 := ⟨by decide +kernel⟩
theorem okbranchforest1198 : LeftTag (leftPass book paymentL 0 flagL) branchforest1198 := ⟨by decide +kernel⟩
theorem okbranchforest1199 : LeftTag (leftPass book paymentL 0 flagL) branchforest1199 := tagTree (k:=1079) okbranchforest1189 okbranchforest1198
theorem okbranchforest1200 : LeftTag (leftPass book paymentL 0 flagL) branchforest1200 := ⟨by decide +kernel⟩
theorem okbranchforest1223 : LeftTag (leftPass book paymentL 0 flagL) branchforest1223 := ⟨by decide +kernel⟩
theorem okbranchforest1224 : LeftTag (leftPass book paymentL 0 flagL) branchforest1224 := tagTree (k:=775) okbranchforest1200 okbranchforest1223
theorem okbranchforest1225 : LeftTag (leftPass book paymentL 0 flagL) branchforest1225 := tagTree (k:=2156) okbranchforest1199 okbranchforest1224
theorem okbranchforest1226 : LeftTag (leftPass book paymentL 0 flagL) branchforest1226 := tagTree (k:=14783) okbranchforest1188 okbranchforest1225
theorem okbranchforest1227 : LeftTag (leftPass book paymentL 0 flagL) branchforest1227 := tagTree (k:=24370) okbranchforest1062 okbranchforest1226
theorem okforest : LeftTag (leftPass book paymentL 0 flagL) forest := tagShift (k:=39) okbranchforest1227
theorem part0to6 : RegionTag forest book 0 flagR c0000 0 6 := ⟨by decide +kernel⟩
theorem part6to12 : RegionTag forest book 0 flagR c0000 6 6 := ⟨by decide +kernel⟩
theorem part0to12 : RegionTag forest book 0 flagR c0000 0 12 := tagJoin part0to6 part6to12
theorem part12to18 : RegionTag forest book 0 flagR c0000 12 6 := ⟨by decide +kernel⟩
theorem part18to24 : RegionTag forest book 0 flagR c0000 18 6 := ⟨by decide +kernel⟩
theorem part24to30 : RegionTag forest book 0 flagR c0000 24 6 := ⟨by decide +kernel⟩
theorem part18to30 : RegionTag forest book 0 flagR c0000 18 12 := tagJoin part18to24 part24to30
theorem part12to30 : RegionTag forest book 0 flagR c0000 12 18 := tagJoin part12to18 part18to30
theorem part0to30 : RegionTag forest book 0 flagR c0000 0 30 := tagJoin part0to12 part12to30
theorem part30to36 : RegionTag forest book 0 flagR c0000 30 6 := ⟨by decide +kernel⟩
theorem part36to42 : RegionTag forest book 0 flagR c0000 36 6 := ⟨by decide +kernel⟩
theorem part42to48 : RegionTag forest book 0 flagR c0000 42 6 := ⟨by decide +kernel⟩
theorem part36to48 : RegionTag forest book 0 flagR c0000 36 12 := tagJoin part36to42 part42to48
theorem part30to48 : RegionTag forest book 0 flagR c0000 30 18 := tagJoin part30to36 part36to48
theorem part48to54 : RegionTag forest book 0 flagR c0000 48 6 := ⟨by decide +kernel⟩
theorem part54to60 : RegionTag forest book 0 flagR c0000 54 6 := ⟨by decide +kernel⟩
theorem part60to66 : RegionTag forest book 0 flagR c0000 60 6 := ⟨by decide +kernel⟩
theorem part54to66 : RegionTag forest book 0 flagR c0000 54 12 := tagJoin part54to60 part60to66
theorem part48to66 : RegionTag forest book 0 flagR c0000 48 18 := tagJoin part48to54 part54to66
theorem part30to66 : RegionTag forest book 0 flagR c0000 30 36 := tagJoin part30to48 part48to66
theorem part0to66 : RegionTag forest book 0 flagR c0000 0 66 := tagJoin part0to30 part30to66
theorem part66to72 : RegionTag forest book 0 flagR c0000 66 6 := ⟨by decide +kernel⟩
theorem part72to78 : RegionTag forest book 0 flagR c0000 72 6 := ⟨by decide +kernel⟩
theorem part78to84 : RegionTag forest book 0 flagR c0000 78 6 := ⟨by decide +kernel⟩
theorem part72to84 : RegionTag forest book 0 flagR c0000 72 12 := tagJoin part72to78 part78to84
theorem part66to84 : RegionTag forest book 0 flagR c0000 66 18 := tagJoin part66to72 part72to84
theorem part84to90 : RegionTag forest book 0 flagR c0000 84 6 := ⟨by decide +kernel⟩
theorem part90to96 : RegionTag forest book 0 flagR c0000 90 6 := ⟨by decide +kernel⟩
theorem part96to102 : RegionTag forest book 0 flagR c0000 96 6 := ⟨by decide +kernel⟩
theorem part90to102 : RegionTag forest book 0 flagR c0000 90 12 := tagJoin part90to96 part96to102
theorem part84to102 : RegionTag forest book 0 flagR c0000 84 18 := tagJoin part84to90 part90to102
theorem part66to102 : RegionTag forest book 0 flagR c0000 66 36 := tagJoin part66to84 part84to102
theorem part102to108 : RegionTag forest book 0 flagR c0000 102 6 := ⟨by decide +kernel⟩
theorem part108to114 : RegionTag forest book 0 flagR c0000 108 6 := ⟨by decide +kernel⟩
theorem part114to120 : RegionTag forest book 0 flagR c0000 114 6 := ⟨by decide +kernel⟩
theorem part108to120 : RegionTag forest book 0 flagR c0000 108 12 := tagJoin part108to114 part114to120
theorem part102to120 : RegionTag forest book 0 flagR c0000 102 18 := tagJoin part102to108 part108to120
theorem part120to126 : RegionTag forest book 0 flagR c0000 120 6 := ⟨by decide +kernel⟩
theorem part126to132 : RegionTag forest book 0 flagR c0000 126 6 := ⟨by decide +kernel⟩
theorem part132to138 : RegionTag forest book 0 flagR c0000 132 6 := ⟨by decide +kernel⟩
theorem part126to138 : RegionTag forest book 0 flagR c0000 126 12 := tagJoin part126to132 part132to138
theorem part120to138 : RegionTag forest book 0 flagR c0000 120 18 := tagJoin part120to126 part126to138
theorem part102to138 : RegionTag forest book 0 flagR c0000 102 36 := tagJoin part102to120 part120to138
theorem part66to138 : RegionTag forest book 0 flagR c0000 66 72 := tagJoin part66to102 part102to138
theorem part0to138 : RegionTag forest book 0 flagR c0000 0 138 := tagJoin part0to66 part66to138
theorem part138to144 : RegionTag forest book 0 flagR c0000 138 6 := ⟨by decide +kernel⟩
theorem part144to150 : RegionTag forest book 0 flagR c0000 144 6 := ⟨by decide +kernel⟩
theorem part138to150 : RegionTag forest book 0 flagR c0000 138 12 := tagJoin part138to144 part144to150
theorem part150to156 : RegionTag forest book 0 flagR c0000 150 6 := ⟨by decide +kernel⟩
theorem part156to162 : RegionTag forest book 0 flagR c0000 156 6 := ⟨by decide +kernel⟩
theorem part162to168 : RegionTag forest book 0 flagR c0000 162 6 := ⟨by decide +kernel⟩
theorem part156to168 : RegionTag forest book 0 flagR c0000 156 12 := tagJoin part156to162 part162to168
theorem part150to168 : RegionTag forest book 0 flagR c0000 150 18 := tagJoin part150to156 part156to168
theorem part138to168 : RegionTag forest book 0 flagR c0000 138 30 := tagJoin part138to150 part150to168
theorem part168to174 : RegionTag forest book 0 flagR c0000 168 6 := ⟨by decide +kernel⟩
theorem part174to180 : RegionTag forest book 0 flagR c0000 174 6 := ⟨by decide +kernel⟩
theorem part180to186 : RegionTag forest book 0 flagR c0000 180 6 := ⟨by decide +kernel⟩
theorem part174to186 : RegionTag forest book 0 flagR c0000 174 12 := tagJoin part174to180 part180to186
theorem part168to186 : RegionTag forest book 0 flagR c0000 168 18 := tagJoin part168to174 part174to186
theorem part186to192 : RegionTag forest book 0 flagR c0000 186 6 := ⟨by decide +kernel⟩
theorem part192to198 : RegionTag forest book 0 flagR c0000 192 6 := ⟨by decide +kernel⟩
theorem part198to204 : RegionTag forest book 0 flagR c0000 198 6 := ⟨by decide +kernel⟩
theorem part192to204 : RegionTag forest book 0 flagR c0000 192 12 := tagJoin part192to198 part198to204
theorem part186to204 : RegionTag forest book 0 flagR c0000 186 18 := tagJoin part186to192 part192to204
theorem part168to204 : RegionTag forest book 0 flagR c0000 168 36 := tagJoin part168to186 part186to204
theorem part138to204 : RegionTag forest book 0 flagR c0000 138 66 := tagJoin part138to168 part168to204
theorem part204to210 : RegionTag forest book 0 flagR c0000 204 6 := ⟨by decide +kernel⟩
theorem part210to216 : RegionTag forest book 0 flagR c0000 210 6 := ⟨by decide +kernel⟩
theorem part216to222 : RegionTag forest book 0 flagR c0000 216 6 := ⟨by decide +kernel⟩
theorem part210to222 : RegionTag forest book 0 flagR c0000 210 12 := tagJoin part210to216 part216to222
theorem part204to222 : RegionTag forest book 0 flagR c0000 204 18 := tagJoin part204to210 part210to222
theorem part222to228 : RegionTag forest book 0 flagR c0000 222 6 := ⟨by decide +kernel⟩
theorem part228to234 : RegionTag forest book 0 flagR c0000 228 6 := ⟨by decide +kernel⟩
theorem part234to240 : RegionTag forest book 0 flagR c0000 234 6 := ⟨by decide +kernel⟩
theorem part228to240 : RegionTag forest book 0 flagR c0000 228 12 := tagJoin part228to234 part234to240
theorem part222to240 : RegionTag forest book 0 flagR c0000 222 18 := tagJoin part222to228 part228to240
theorem part204to240 : RegionTag forest book 0 flagR c0000 204 36 := tagJoin part204to222 part222to240
theorem part240to246 : RegionTag forest book 0 flagR c0000 240 6 := ⟨by decide +kernel⟩
theorem part246to252 : RegionTag forest book 0 flagR c0000 246 6 := ⟨by decide +kernel⟩
theorem part252to258 : RegionTag forest book 0 flagR c0000 252 6 := ⟨by decide +kernel⟩
theorem part246to258 : RegionTag forest book 0 flagR c0000 246 12 := tagJoin part246to252 part252to258
theorem part240to258 : RegionTag forest book 0 flagR c0000 240 18 := tagJoin part240to246 part246to258
theorem part258to264 : RegionTag forest book 0 flagR c0000 258 6 := ⟨by decide +kernel⟩
theorem part264to270 : RegionTag forest book 0 flagR c0000 264 6 := ⟨by decide +kernel⟩
theorem part270to276 : RegionTag forest book 0 flagR c0000 270 6 := ⟨by decide +kernel⟩
theorem part264to276 : RegionTag forest book 0 flagR c0000 264 12 := tagJoin part264to270 part270to276
theorem part258to276 : RegionTag forest book 0 flagR c0000 258 18 := tagJoin part258to264 part264to276
theorem part240to276 : RegionTag forest book 0 flagR c0000 240 36 := tagJoin part240to258 part258to276
theorem part204to276 : RegionTag forest book 0 flagR c0000 204 72 := tagJoin part204to240 part240to276
theorem part138to276 : RegionTag forest book 0 flagR c0000 138 138 := tagJoin part138to204 part204to276
theorem part0to276 : RegionTag forest book 0 flagR c0000 0 276 := tagJoin part0to138 part138to276

theorem complete : Complete forest book 0 paymentL paymentR flagL flagR c0000 :=
  tagFinish colsCount clean funds okforest part0to276

end EdenSix.Rk00000
#print axioms EdenSix.Rk00000.complete
