import TiltDB
import TiltImport
import Zone0291
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0582

private noncomputable def pk2328 : Packet EdenMoment.prices 2328 Bundle0291.v0 :=
  witness% EdenMoment.prices 2328 Zone291.valid0 Bundle0291.v0
private theorem check2328 : test 2328 Bundle0291.v0 (EdenMoment.prices 2328) pk2328.result = true := by decide +kernel
theorem ok2328 : Done EdenMoment.prices 2328 := ⟨Bundle0291.v0,pk2328,check2328⟩

private noncomputable def pk2329 : Packet EdenMoment.prices 2329 Bundle0291.v1 :=
  witness% EdenMoment.prices 2329 Zone291.valid1 Bundle0291.v1
private theorem check2329 : test 2329 Bundle0291.v1 (EdenMoment.prices 2329) pk2329.result = true := by decide +kernel
theorem ok2329 : Done EdenMoment.prices 2329 := ⟨Bundle0291.v1,pk2329,check2329⟩

private noncomputable def pk2330 : Packet EdenMoment.prices 2330 Bundle0291.v2 :=
  witness% EdenMoment.prices 2330 Zone291.valid2 Bundle0291.v2
private theorem check2330 : test 2330 Bundle0291.v2 (EdenMoment.prices 2330) pk2330.result = true := by decide +kernel
theorem ok2330 : Done EdenMoment.prices 2330 := ⟨Bundle0291.v2,pk2330,check2330⟩

private noncomputable def pk2331 : Packet EdenMoment.prices 2331 Bundle0291.v3 :=
  witness% EdenMoment.prices 2331 Zone291.valid3 Bundle0291.v3
private theorem check2331 : test 2331 Bundle0291.v3 (EdenMoment.prices 2331) pk2331.result = true := by decide +kernel
theorem ok2331 : Done EdenMoment.prices 2331 := ⟨Bundle0291.v3,pk2331,check2331⟩
theorem ready : Complete prices 2328 2332 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2328) (EdenMoment.single ok2329)) (EdenMoment.merge (EdenMoment.single ok2330) (EdenMoment.single ok2331)))
end TiltSeg0582
#print axioms TiltSeg0582.ready
