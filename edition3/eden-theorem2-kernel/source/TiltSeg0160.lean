import TiltDB
import TiltImport
import Zone0080
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0160

private noncomputable def pk640 : Packet EdenMoment.prices 640 Bundle0080.v0 :=
  witness% EdenMoment.prices 640 Zone80.valid0 Bundle0080.v0
private theorem check640 : test 640 Bundle0080.v0 (EdenMoment.prices 640) pk640.result = true := by decide +kernel
theorem ok640 : Done EdenMoment.prices 640 := ⟨Bundle0080.v0,pk640,check640⟩

private noncomputable def pk641 : Packet EdenMoment.prices 641 Bundle0080.v1 :=
  witness% EdenMoment.prices 641 Zone80.valid1 Bundle0080.v1
private theorem check641 : test 641 Bundle0080.v1 (EdenMoment.prices 641) pk641.result = true := by decide +kernel
theorem ok641 : Done EdenMoment.prices 641 := ⟨Bundle0080.v1,pk641,check641⟩

private noncomputable def pk642 : Packet EdenMoment.prices 642 Bundle0080.v2 :=
  witness% EdenMoment.prices 642 Zone80.valid2 Bundle0080.v2
private theorem check642 : test 642 Bundle0080.v2 (EdenMoment.prices 642) pk642.result = true := by decide +kernel
theorem ok642 : Done EdenMoment.prices 642 := ⟨Bundle0080.v2,pk642,check642⟩

private noncomputable def pk643 : Packet EdenMoment.prices 643 Bundle0080.v3 :=
  witness% EdenMoment.prices 643 Zone80.valid3 Bundle0080.v3
private theorem check643 : test 643 Bundle0080.v3 (EdenMoment.prices 643) pk643.result = true := by decide +kernel
theorem ok643 : Done EdenMoment.prices 643 := ⟨Bundle0080.v3,pk643,check643⟩
theorem ready : Complete prices 640 644 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok640) (EdenMoment.single ok641)) (EdenMoment.merge (EdenMoment.single ok642) (EdenMoment.single ok643)))
end TiltSeg0160
#print axioms TiltSeg0160.ready
