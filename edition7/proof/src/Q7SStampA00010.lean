import Q7STag
import Q7SForest00010
import Q7SRaw0001

namespace EdenSeven.R00010
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 32000000
set_option exponentiation.threshold 35000000

theorem colsCount : c0001.length = 276 := by decide +kernel
theorem side0to4 : RegionTag forest book 0 flagR c0001 0 4 := ⟨by decide +kernel⟩
theorem side4to8 : RegionTag forest book 0 flagR c0001 4 4 := ⟨by decide +kernel⟩
theorem side0to8 : RegionTag forest book 0 flagR c0001 0 8 := tagJoin side0to4 side4to8
theorem side8to12 : RegionTag forest book 0 flagR c0001 8 4 := ⟨by decide +kernel⟩
theorem side12to16 : RegionTag forest book 0 flagR c0001 12 4 := ⟨by decide +kernel⟩
theorem side8to16 : RegionTag forest book 0 flagR c0001 8 8 := tagJoin side8to12 side12to16
theorem side0to16 : RegionTag forest book 0 flagR c0001 0 16 := tagJoin side0to8 side8to16
theorem side16to20 : RegionTag forest book 0 flagR c0001 16 4 := ⟨by decide +kernel⟩
theorem side20to24 : RegionTag forest book 0 flagR c0001 20 4 := ⟨by decide +kernel⟩
theorem side16to24 : RegionTag forest book 0 flagR c0001 16 8 := tagJoin side16to20 side20to24
theorem side24to28 : RegionTag forest book 0 flagR c0001 24 4 := ⟨by decide +kernel⟩
theorem side28to30 : RegionTag forest book 0 flagR c0001 28 2 := ⟨by decide +kernel⟩
theorem side30to34 : RegionTag forest book 0 flagR c0001 30 4 := ⟨by decide +kernel⟩
theorem side28to34 : RegionTag forest book 0 flagR c0001 28 6 := tagJoin side28to30 side30to34
theorem side24to34 : RegionTag forest book 0 flagR c0001 24 10 := tagJoin side24to28 side28to34
theorem side16to34 : RegionTag forest book 0 flagR c0001 16 18 := tagJoin side16to24 side24to34
theorem side0to34 : RegionTag forest book 0 flagR c0001 0 34 := tagJoin side0to16 side16to34
theorem side34to38 : RegionTag forest book 0 flagR c0001 34 4 := ⟨by decide +kernel⟩
theorem side38to42 : RegionTag forest book 0 flagR c0001 38 4 := ⟨by decide +kernel⟩
theorem side34to42 : RegionTag forest book 0 flagR c0001 34 8 := tagJoin side34to38 side38to42
theorem side42to46 : RegionTag forest book 0 flagR c0001 42 4 := ⟨by decide +kernel⟩
theorem side46to50 : RegionTag forest book 0 flagR c0001 46 4 := ⟨by decide +kernel⟩
theorem side42to50 : RegionTag forest book 0 flagR c0001 42 8 := tagJoin side42to46 side46to50
theorem side34to50 : RegionTag forest book 0 flagR c0001 34 16 := tagJoin side34to42 side42to50
theorem side50to54 : RegionTag forest book 0 flagR c0001 50 4 := ⟨by decide +kernel⟩
theorem side54to58 : RegionTag forest book 0 flagR c0001 54 4 := ⟨by decide +kernel⟩
theorem side50to58 : RegionTag forest book 0 flagR c0001 50 8 := tagJoin side50to54 side54to58
theorem side58to62 : RegionTag forest book 0 flagR c0001 58 4 := ⟨by decide +kernel⟩
theorem side62to64 : RegionTag forest book 0 flagR c0001 62 2 := ⟨by decide +kernel⟩
theorem side64to68 : RegionTag forest book 0 flagR c0001 64 4 := ⟨by decide +kernel⟩
theorem side62to68 : RegionTag forest book 0 flagR c0001 62 6 := tagJoin side62to64 side64to68
theorem side58to68 : RegionTag forest book 0 flagR c0001 58 10 := tagJoin side58to62 side62to68
theorem side50to68 : RegionTag forest book 0 flagR c0001 50 18 := tagJoin side50to58 side58to68
theorem side34to68 : RegionTag forest book 0 flagR c0001 34 34 := tagJoin side34to50 side50to68
theorem side0to68 : RegionTag forest book 0 flagR c0001 0 68 := tagJoin side0to34 side34to68
theorem side68to72 : RegionTag forest book 0 flagR c0001 68 4 := ⟨by decide +kernel⟩
theorem side72to76 : RegionTag forest book 0 flagR c0001 72 4 := ⟨by decide +kernel⟩
theorem side68to76 : RegionTag forest book 0 flagR c0001 68 8 := tagJoin side68to72 side72to76
theorem side76to80 : RegionTag forest book 0 flagR c0001 76 4 := ⟨by decide +kernel⟩
theorem side80to84 : RegionTag forest book 0 flagR c0001 80 4 := ⟨by decide +kernel⟩
theorem side76to84 : RegionTag forest book 0 flagR c0001 76 8 := tagJoin side76to80 side80to84
theorem side68to84 : RegionTag forest book 0 flagR c0001 68 16 := tagJoin side68to76 side76to84
theorem side84to88 : RegionTag forest book 0 flagR c0001 84 4 := ⟨by decide +kernel⟩
theorem side88to92 : RegionTag forest book 0 flagR c0001 88 4 := ⟨by decide +kernel⟩
theorem side84to92 : RegionTag forest book 0 flagR c0001 84 8 := tagJoin side84to88 side88to92
theorem side92to96 : RegionTag forest book 0 flagR c0001 92 4 := ⟨by decide +kernel⟩
theorem side96to98 : RegionTag forest book 0 flagR c0001 96 2 := ⟨by decide +kernel⟩
theorem side98to102 : RegionTag forest book 0 flagR c0001 98 4 := ⟨by decide +kernel⟩
theorem side96to102 : RegionTag forest book 0 flagR c0001 96 6 := tagJoin side96to98 side98to102
theorem side92to102 : RegionTag forest book 0 flagR c0001 92 10 := tagJoin side92to96 side96to102
theorem side84to102 : RegionTag forest book 0 flagR c0001 84 18 := tagJoin side84to92 side92to102
theorem side68to102 : RegionTag forest book 0 flagR c0001 68 34 := tagJoin side68to84 side84to102
theorem side102to106 : RegionTag forest book 0 flagR c0001 102 4 := ⟨by decide +kernel⟩
theorem side106to110 : RegionTag forest book 0 flagR c0001 106 4 := ⟨by decide +kernel⟩
theorem side102to110 : RegionTag forest book 0 flagR c0001 102 8 := tagJoin side102to106 side106to110
theorem side110to114 : RegionTag forest book 0 flagR c0001 110 4 := ⟨by decide +kernel⟩
theorem side114to116 : RegionTag forest book 0 flagR c0001 114 2 := ⟨by decide +kernel⟩
theorem side116to120 : RegionTag forest book 0 flagR c0001 116 4 := ⟨by decide +kernel⟩
theorem side114to120 : RegionTag forest book 0 flagR c0001 114 6 := tagJoin side114to116 side116to120
theorem side110to120 : RegionTag forest book 0 flagR c0001 110 10 := tagJoin side110to114 side114to120
theorem side102to120 : RegionTag forest book 0 flagR c0001 102 18 := tagJoin side102to110 side110to120
theorem side120to124 : RegionTag forest book 0 flagR c0001 120 4 := ⟨by decide +kernel⟩
theorem side124to128 : RegionTag forest book 0 flagR c0001 124 4 := ⟨by decide +kernel⟩
theorem side120to128 : RegionTag forest book 0 flagR c0001 120 8 := tagJoin side120to124 side124to128
theorem side128to132 : RegionTag forest book 0 flagR c0001 128 4 := ⟨by decide +kernel⟩
theorem side132to134 : RegionTag forest book 0 flagR c0001 132 2 := ⟨by decide +kernel⟩
theorem side134to138 : RegionTag forest book 0 flagR c0001 134 4 := ⟨by decide +kernel⟩
theorem side132to138 : RegionTag forest book 0 flagR c0001 132 6 := tagJoin side132to134 side134to138
theorem side128to138 : RegionTag forest book 0 flagR c0001 128 10 := tagJoin side128to132 side132to138
theorem side120to138 : RegionTag forest book 0 flagR c0001 120 18 := tagJoin side120to128 side128to138
theorem side102to138 : RegionTag forest book 0 flagR c0001 102 36 := tagJoin side102to120 side120to138
theorem side68to138 : RegionTag forest book 0 flagR c0001 68 70 := tagJoin side68to102 side102to138
theorem side0to138 : RegionTag forest book 0 flagR c0001 0 138 := tagJoin side0to68 side68to138
theorem side138to142 : RegionTag forest book 0 flagR c0001 138 4 := ⟨by decide +kernel⟩
theorem side142to146 : RegionTag forest book 0 flagR c0001 142 4 := ⟨by decide +kernel⟩
theorem side138to146 : RegionTag forest book 0 flagR c0001 138 8 := tagJoin side138to142 side142to146
theorem side146to150 : RegionTag forest book 0 flagR c0001 146 4 := ⟨by decide +kernel⟩
theorem side150to154 : RegionTag forest book 0 flagR c0001 150 4 := ⟨by decide +kernel⟩
theorem side146to154 : RegionTag forest book 0 flagR c0001 146 8 := tagJoin side146to150 side150to154
theorem side138to154 : RegionTag forest book 0 flagR c0001 138 16 := tagJoin side138to146 side146to154
theorem side154to158 : RegionTag forest book 0 flagR c0001 154 4 := ⟨by decide +kernel⟩
theorem side158to162 : RegionTag forest book 0 flagR c0001 158 4 := ⟨by decide +kernel⟩
theorem side154to162 : RegionTag forest book 0 flagR c0001 154 8 := tagJoin side154to158 side158to162
theorem side162to166 : RegionTag forest book 0 flagR c0001 162 4 := ⟨by decide +kernel⟩
theorem side166to168 : RegionTag forest book 0 flagR c0001 166 2 := ⟨by decide +kernel⟩
theorem side168to172 : RegionTag forest book 0 flagR c0001 168 4 := ⟨by decide +kernel⟩
theorem side166to172 : RegionTag forest book 0 flagR c0001 166 6 := tagJoin side166to168 side168to172
theorem side162to172 : RegionTag forest book 0 flagR c0001 162 10 := tagJoin side162to166 side166to172
theorem side154to172 : RegionTag forest book 0 flagR c0001 154 18 := tagJoin side154to162 side162to172
theorem side138to172 : RegionTag forest book 0 flagR c0001 138 34 := tagJoin side138to154 side154to172
theorem side172to176 : RegionTag forest book 0 flagR c0001 172 4 := ⟨by decide +kernel⟩
theorem side176to180 : RegionTag forest book 0 flagR c0001 176 4 := ⟨by decide +kernel⟩
theorem side172to180 : RegionTag forest book 0 flagR c0001 172 8 := tagJoin side172to176 side176to180
theorem side180to184 : RegionTag forest book 0 flagR c0001 180 4 := ⟨by decide +kernel⟩
theorem side184to188 : RegionTag forest book 0 flagR c0001 184 4 := ⟨by decide +kernel⟩
theorem side180to188 : RegionTag forest book 0 flagR c0001 180 8 := tagJoin side180to184 side184to188
theorem side172to188 : RegionTag forest book 0 flagR c0001 172 16 := tagJoin side172to180 side180to188
theorem side188to192 : RegionTag forest book 0 flagR c0001 188 4 := ⟨by decide +kernel⟩
theorem side192to196 : RegionTag forest book 0 flagR c0001 192 4 := ⟨by decide +kernel⟩
theorem side188to196 : RegionTag forest book 0 flagR c0001 188 8 := tagJoin side188to192 side192to196
theorem side196to200 : RegionTag forest book 0 flagR c0001 196 4 := ⟨by decide +kernel⟩
theorem side200to202 : RegionTag forest book 0 flagR c0001 200 2 := ⟨by decide +kernel⟩
theorem side202to206 : RegionTag forest book 0 flagR c0001 202 4 := ⟨by decide +kernel⟩
theorem side200to206 : RegionTag forest book 0 flagR c0001 200 6 := tagJoin side200to202 side202to206
theorem side196to206 : RegionTag forest book 0 flagR c0001 196 10 := tagJoin side196to200 side200to206
theorem side188to206 : RegionTag forest book 0 flagR c0001 188 18 := tagJoin side188to196 side196to206
theorem side172to206 : RegionTag forest book 0 flagR c0001 172 34 := tagJoin side172to188 side188to206
theorem side138to206 : RegionTag forest book 0 flagR c0001 138 68 := tagJoin side138to172 side172to206
theorem side206to210 : RegionTag forest book 0 flagR c0001 206 4 := ⟨by decide +kernel⟩
theorem side210to214 : RegionTag forest book 0 flagR c0001 210 4 := ⟨by decide +kernel⟩
theorem side206to214 : RegionTag forest book 0 flagR c0001 206 8 := tagJoin side206to210 side210to214
theorem side214to218 : RegionTag forest book 0 flagR c0001 214 4 := ⟨by decide +kernel⟩
theorem side218to222 : RegionTag forest book 0 flagR c0001 218 4 := ⟨by decide +kernel⟩
theorem side214to222 : RegionTag forest book 0 flagR c0001 214 8 := tagJoin side214to218 side218to222
theorem side206to222 : RegionTag forest book 0 flagR c0001 206 16 := tagJoin side206to214 side214to222
theorem side222to226 : RegionTag forest book 0 flagR c0001 222 4 := ⟨by decide +kernel⟩
theorem side226to230 : RegionTag forest book 0 flagR c0001 226 4 := ⟨by decide +kernel⟩
theorem side222to230 : RegionTag forest book 0 flagR c0001 222 8 := tagJoin side222to226 side226to230
theorem side230to234 : RegionTag forest book 0 flagR c0001 230 4 := ⟨by decide +kernel⟩
theorem side234to236 : RegionTag forest book 0 flagR c0001 234 2 := ⟨by decide +kernel⟩
theorem side236to240 : RegionTag forest book 0 flagR c0001 236 4 := ⟨by decide +kernel⟩
theorem side234to240 : RegionTag forest book 0 flagR c0001 234 6 := tagJoin side234to236 side236to240
theorem side230to240 : RegionTag forest book 0 flagR c0001 230 10 := tagJoin side230to234 side234to240
theorem side222to240 : RegionTag forest book 0 flagR c0001 222 18 := tagJoin side222to230 side230to240
theorem side206to240 : RegionTag forest book 0 flagR c0001 206 34 := tagJoin side206to222 side222to240
theorem side240to244 : RegionTag forest book 0 flagR c0001 240 4 := ⟨by decide +kernel⟩
theorem side244to248 : RegionTag forest book 0 flagR c0001 244 4 := ⟨by decide +kernel⟩
theorem side240to248 : RegionTag forest book 0 flagR c0001 240 8 := tagJoin side240to244 side244to248
theorem side248to252 : RegionTag forest book 0 flagR c0001 248 4 := ⟨by decide +kernel⟩
theorem side252to254 : RegionTag forest book 0 flagR c0001 252 2 := ⟨by decide +kernel⟩
theorem side254to258 : RegionTag forest book 0 flagR c0001 254 4 := ⟨by decide +kernel⟩
theorem side252to258 : RegionTag forest book 0 flagR c0001 252 6 := tagJoin side252to254 side254to258
theorem side248to258 : RegionTag forest book 0 flagR c0001 248 10 := tagJoin side248to252 side252to258
theorem side240to258 : RegionTag forest book 0 flagR c0001 240 18 := tagJoin side240to248 side248to258
theorem side258to262 : RegionTag forest book 0 flagR c0001 258 4 := ⟨by decide +kernel⟩
theorem side262to266 : RegionTag forest book 0 flagR c0001 262 4 := ⟨by decide +kernel⟩
theorem side258to266 : RegionTag forest book 0 flagR c0001 258 8 := tagJoin side258to262 side262to266
theorem side266to270 : RegionTag forest book 0 flagR c0001 266 4 := ⟨by decide +kernel⟩
theorem side270to272 : RegionTag forest book 0 flagR c0001 270 2 := ⟨by decide +kernel⟩
theorem side272to276 : RegionTag forest book 0 flagR c0001 272 4 := ⟨by decide +kernel⟩
theorem side270to276 : RegionTag forest book 0 flagR c0001 270 6 := tagJoin side270to272 side272to276
theorem side266to276 : RegionTag forest book 0 flagR c0001 266 10 := tagJoin side266to270 side270to276
theorem side258to276 : RegionTag forest book 0 flagR c0001 258 18 := tagJoin side258to266 side266to276
theorem side240to276 : RegionTag forest book 0 flagR c0001 240 36 := tagJoin side240to258 side258to276
theorem side206to276 : RegionTag forest book 0 flagR c0001 206 70 := tagJoin side206to240 side240to276
theorem side138to276 : RegionTag forest book 0 flagR c0001 138 138 := tagJoin side138to206 side206to276
theorem side0to276 : RegionTag forest book 0 flagR c0001 0 276 := tagJoin side0to138 side138to276

theorem rightSeal : guard forest = true ∧ twin forest book 0 flagR 0 c0001 = true :=
  ⟨clean,region_full colsCount side0to276.valid⟩

end EdenSeven.R00010
#print axioms EdenSeven.R00010.rightSeal
