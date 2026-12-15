import TiltDB
import TiltImport
import Zone0780
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1560

private noncomputable def pk6240 : Packet EdenMoment.prices 6240 Bundle0780.v0 :=
  witness% EdenMoment.prices 6240 Zone780.valid0 Bundle0780.v0
private theorem check6240 : test 6240 Bundle0780.v0 (EdenMoment.prices 6240) pk6240.result = true := by decide +kernel
theorem ok6240 : Done EdenMoment.prices 6240 := ⟨Bundle0780.v0,pk6240,check6240⟩

private noncomputable def pk6241 : Packet EdenMoment.prices 6241 Bundle0780.v1 :=
  witness% EdenMoment.prices 6241 Zone780.valid1 Bundle0780.v1
private theorem check6241 : test 6241 Bundle0780.v1 (EdenMoment.prices 6241) pk6241.result = true := by decide +kernel
theorem ok6241 : Done EdenMoment.prices 6241 := ⟨Bundle0780.v1,pk6241,check6241⟩

private noncomputable def pk6242 : Packet EdenMoment.prices 6242 Bundle0780.v2 :=
  witness% EdenMoment.prices 6242 Zone780.valid2 Bundle0780.v2
private theorem check6242 : test 6242 Bundle0780.v2 (EdenMoment.prices 6242) pk6242.result = true := by decide +kernel
theorem ok6242 : Done EdenMoment.prices 6242 := ⟨Bundle0780.v2,pk6242,check6242⟩

private noncomputable def pk6243 : Packet EdenMoment.prices 6243 Bundle0780.v3 :=
  witness% EdenMoment.prices 6243 Zone780.valid3 Bundle0780.v3
private theorem check6243 : test 6243 Bundle0780.v3 (EdenMoment.prices 6243) pk6243.result = true := by decide +kernel
theorem ok6243 : Done EdenMoment.prices 6243 := ⟨Bundle0780.v3,pk6243,check6243⟩
theorem ready : Complete prices 6240 6244 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6240) (EdenMoment.single ok6241)) (EdenMoment.merge (EdenMoment.single ok6242) (EdenMoment.single ok6243)))
end TiltSeg1560
#print axioms TiltSeg1560.ready
