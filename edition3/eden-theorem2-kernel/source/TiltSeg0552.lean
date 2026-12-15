import TiltDB
import TiltImport
import Zone0276
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0552

private noncomputable def pk2208 : Packet EdenMoment.prices 2208 Bundle0276.v0 :=
  witness% EdenMoment.prices 2208 Zone276.valid0 Bundle0276.v0
private theorem check2208 : test 2208 Bundle0276.v0 (EdenMoment.prices 2208) pk2208.result = true := by decide +kernel
theorem ok2208 : Done EdenMoment.prices 2208 := ⟨Bundle0276.v0,pk2208,check2208⟩

private noncomputable def pk2209 : Packet EdenMoment.prices 2209 Bundle0276.v1 :=
  witness% EdenMoment.prices 2209 Zone276.valid1 Bundle0276.v1
private theorem check2209 : test 2209 Bundle0276.v1 (EdenMoment.prices 2209) pk2209.result = true := by decide +kernel
theorem ok2209 : Done EdenMoment.prices 2209 := ⟨Bundle0276.v1,pk2209,check2209⟩

private noncomputable def pk2210 : Packet EdenMoment.prices 2210 Bundle0276.v2 :=
  witness% EdenMoment.prices 2210 Zone276.valid2 Bundle0276.v2
private theorem check2210 : test 2210 Bundle0276.v2 (EdenMoment.prices 2210) pk2210.result = true := by decide +kernel
theorem ok2210 : Done EdenMoment.prices 2210 := ⟨Bundle0276.v2,pk2210,check2210⟩

private noncomputable def pk2211 : Packet EdenMoment.prices 2211 Bundle0276.v3 :=
  witness% EdenMoment.prices 2211 Zone276.valid3 Bundle0276.v3
private theorem check2211 : test 2211 Bundle0276.v3 (EdenMoment.prices 2211) pk2211.result = true := by decide +kernel
theorem ok2211 : Done EdenMoment.prices 2211 := ⟨Bundle0276.v3,pk2211,check2211⟩
theorem ready : Complete prices 2208 2212 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2208) (EdenMoment.single ok2209)) (EdenMoment.merge (EdenMoment.single ok2210) (EdenMoment.single ok2211)))
end TiltSeg0552
#print axioms TiltSeg0552.ready
