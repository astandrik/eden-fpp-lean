import TiltDB
import TiltImport
import Zone0331
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0662

private noncomputable def pk2648 : Packet EdenMoment.prices 2648 Bundle0331.v0 :=
  witness% EdenMoment.prices 2648 Zone331.valid0 Bundle0331.v0
private theorem check2648 : test 2648 Bundle0331.v0 (EdenMoment.prices 2648) pk2648.result = true := by decide +kernel
theorem ok2648 : Done EdenMoment.prices 2648 := ⟨Bundle0331.v0,pk2648,check2648⟩

private noncomputable def pk2649 : Packet EdenMoment.prices 2649 Bundle0331.v1 :=
  witness% EdenMoment.prices 2649 Zone331.valid1 Bundle0331.v1
private theorem check2649 : test 2649 Bundle0331.v1 (EdenMoment.prices 2649) pk2649.result = true := by decide +kernel
theorem ok2649 : Done EdenMoment.prices 2649 := ⟨Bundle0331.v1,pk2649,check2649⟩

private noncomputable def pk2650 : Packet EdenMoment.prices 2650 Bundle0331.v2 :=
  witness% EdenMoment.prices 2650 Zone331.valid2 Bundle0331.v2
private theorem check2650 : test 2650 Bundle0331.v2 (EdenMoment.prices 2650) pk2650.result = true := by decide +kernel
theorem ok2650 : Done EdenMoment.prices 2650 := ⟨Bundle0331.v2,pk2650,check2650⟩

private noncomputable def pk2651 : Packet EdenMoment.prices 2651 Bundle0331.v3 :=
  witness% EdenMoment.prices 2651 Zone331.valid3 Bundle0331.v3
private theorem check2651 : test 2651 Bundle0331.v3 (EdenMoment.prices 2651) pk2651.result = true := by decide +kernel
theorem ok2651 : Done EdenMoment.prices 2651 := ⟨Bundle0331.v3,pk2651,check2651⟩
theorem ready : Complete prices 2648 2652 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2648) (EdenMoment.single ok2649)) (EdenMoment.merge (EdenMoment.single ok2650) (EdenMoment.single ok2651)))
end TiltSeg0662
#print axioms TiltSeg0662.ready
