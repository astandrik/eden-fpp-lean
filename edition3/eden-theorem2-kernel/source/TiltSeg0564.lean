import TiltDB
import TiltImport
import Zone0282
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0564

private noncomputable def pk2256 : Packet EdenMoment.prices 2256 Bundle0282.v0 :=
  witness% EdenMoment.prices 2256 Zone282.valid0 Bundle0282.v0
private theorem check2256 : test 2256 Bundle0282.v0 (EdenMoment.prices 2256) pk2256.result = true := by decide +kernel
theorem ok2256 : Done EdenMoment.prices 2256 := ⟨Bundle0282.v0,pk2256,check2256⟩

private noncomputable def pk2257 : Packet EdenMoment.prices 2257 Bundle0282.v1 :=
  witness% EdenMoment.prices 2257 Zone282.valid1 Bundle0282.v1
private theorem check2257 : test 2257 Bundle0282.v1 (EdenMoment.prices 2257) pk2257.result = true := by decide +kernel
theorem ok2257 : Done EdenMoment.prices 2257 := ⟨Bundle0282.v1,pk2257,check2257⟩

private noncomputable def pk2258 : Packet EdenMoment.prices 2258 Bundle0282.v2 :=
  witness% EdenMoment.prices 2258 Zone282.valid2 Bundle0282.v2
private theorem check2258 : test 2258 Bundle0282.v2 (EdenMoment.prices 2258) pk2258.result = true := by decide +kernel
theorem ok2258 : Done EdenMoment.prices 2258 := ⟨Bundle0282.v2,pk2258,check2258⟩

private noncomputable def pk2259 : Packet EdenMoment.prices 2259 Bundle0282.v3 :=
  witness% EdenMoment.prices 2259 Zone282.valid3 Bundle0282.v3
private theorem check2259 : test 2259 Bundle0282.v3 (EdenMoment.prices 2259) pk2259.result = true := by decide +kernel
theorem ok2259 : Done EdenMoment.prices 2259 := ⟨Bundle0282.v3,pk2259,check2259⟩
theorem ready : Complete prices 2256 2260 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2256) (EdenMoment.single ok2257)) (EdenMoment.merge (EdenMoment.single ok2258) (EdenMoment.single ok2259)))
end TiltSeg0564
#print axioms TiltSeg0564.ready
