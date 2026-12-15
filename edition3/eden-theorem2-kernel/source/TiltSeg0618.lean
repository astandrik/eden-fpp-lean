import TiltDB
import TiltImport
import Zone0309
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0618

private noncomputable def pk2472 : Packet EdenMoment.prices 2472 Bundle0309.v0 :=
  witness% EdenMoment.prices 2472 Zone309.valid0 Bundle0309.v0
private theorem check2472 : test 2472 Bundle0309.v0 (EdenMoment.prices 2472) pk2472.result = true := by decide +kernel
theorem ok2472 : Done EdenMoment.prices 2472 := ⟨Bundle0309.v0,pk2472,check2472⟩

private noncomputable def pk2473 : Packet EdenMoment.prices 2473 Bundle0309.v1 :=
  witness% EdenMoment.prices 2473 Zone309.valid1 Bundle0309.v1
private theorem check2473 : test 2473 Bundle0309.v1 (EdenMoment.prices 2473) pk2473.result = true := by decide +kernel
theorem ok2473 : Done EdenMoment.prices 2473 := ⟨Bundle0309.v1,pk2473,check2473⟩

private noncomputable def pk2474 : Packet EdenMoment.prices 2474 Bundle0309.v2 :=
  witness% EdenMoment.prices 2474 Zone309.valid2 Bundle0309.v2
private theorem check2474 : test 2474 Bundle0309.v2 (EdenMoment.prices 2474) pk2474.result = true := by decide +kernel
theorem ok2474 : Done EdenMoment.prices 2474 := ⟨Bundle0309.v2,pk2474,check2474⟩

private noncomputable def pk2475 : Packet EdenMoment.prices 2475 Bundle0309.v3 :=
  witness% EdenMoment.prices 2475 Zone309.valid3 Bundle0309.v3
private theorem check2475 : test 2475 Bundle0309.v3 (EdenMoment.prices 2475) pk2475.result = true := by decide +kernel
theorem ok2475 : Done EdenMoment.prices 2475 := ⟨Bundle0309.v3,pk2475,check2475⟩
theorem ready : Complete prices 2472 2476 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2472) (EdenMoment.single ok2473)) (EdenMoment.merge (EdenMoment.single ok2474) (EdenMoment.single ok2475)))
end TiltSeg0618
#print axioms TiltSeg0618.ready
