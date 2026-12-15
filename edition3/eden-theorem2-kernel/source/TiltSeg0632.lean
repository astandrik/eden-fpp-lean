import TiltDB
import TiltImport
import Zone0316
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0632

private noncomputable def pk2528 : Packet EdenMoment.prices 2528 Bundle0316.v0 :=
  witness% EdenMoment.prices 2528 Zone316.valid0 Bundle0316.v0
private theorem check2528 : test 2528 Bundle0316.v0 (EdenMoment.prices 2528) pk2528.result = true := by decide +kernel
theorem ok2528 : Done EdenMoment.prices 2528 := ⟨Bundle0316.v0,pk2528,check2528⟩

private noncomputable def pk2529 : Packet EdenMoment.prices 2529 Bundle0316.v1 :=
  witness% EdenMoment.prices 2529 Zone316.valid1 Bundle0316.v1
private theorem check2529 : test 2529 Bundle0316.v1 (EdenMoment.prices 2529) pk2529.result = true := by decide +kernel
theorem ok2529 : Done EdenMoment.prices 2529 := ⟨Bundle0316.v1,pk2529,check2529⟩

private noncomputable def pk2530 : Packet EdenMoment.prices 2530 Bundle0316.v2 :=
  witness% EdenMoment.prices 2530 Zone316.valid2 Bundle0316.v2
private theorem check2530 : test 2530 Bundle0316.v2 (EdenMoment.prices 2530) pk2530.result = true := by decide +kernel
theorem ok2530 : Done EdenMoment.prices 2530 := ⟨Bundle0316.v2,pk2530,check2530⟩

private noncomputable def pk2531 : Packet EdenMoment.prices 2531 Bundle0316.v3 :=
  witness% EdenMoment.prices 2531 Zone316.valid3 Bundle0316.v3
private theorem check2531 : test 2531 Bundle0316.v3 (EdenMoment.prices 2531) pk2531.result = true := by decide +kernel
theorem ok2531 : Done EdenMoment.prices 2531 := ⟨Bundle0316.v3,pk2531,check2531⟩
theorem ready : Complete prices 2528 2532 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2528) (EdenMoment.single ok2529)) (EdenMoment.merge (EdenMoment.single ok2530) (EdenMoment.single ok2531)))
end TiltSeg0632
#print axioms TiltSeg0632.ready
