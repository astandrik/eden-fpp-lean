import TiltDB
import TiltImport
import Zone0332
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0664

private noncomputable def pk2656 : Packet EdenMoment.prices 2656 Bundle0332.v0 :=
  witness% EdenMoment.prices 2656 Zone332.valid0 Bundle0332.v0
private theorem check2656 : test 2656 Bundle0332.v0 (EdenMoment.prices 2656) pk2656.result = true := by decide +kernel
theorem ok2656 : Done EdenMoment.prices 2656 := ⟨Bundle0332.v0,pk2656,check2656⟩

private noncomputable def pk2657 : Packet EdenMoment.prices 2657 Bundle0332.v1 :=
  witness% EdenMoment.prices 2657 Zone332.valid1 Bundle0332.v1
private theorem check2657 : test 2657 Bundle0332.v1 (EdenMoment.prices 2657) pk2657.result = true := by decide +kernel
theorem ok2657 : Done EdenMoment.prices 2657 := ⟨Bundle0332.v1,pk2657,check2657⟩

private noncomputable def pk2658 : Packet EdenMoment.prices 2658 Bundle0332.v2 :=
  witness% EdenMoment.prices 2658 Zone332.valid2 Bundle0332.v2
private theorem check2658 : test 2658 Bundle0332.v2 (EdenMoment.prices 2658) pk2658.result = true := by decide +kernel
theorem ok2658 : Done EdenMoment.prices 2658 := ⟨Bundle0332.v2,pk2658,check2658⟩

private noncomputable def pk2659 : Packet EdenMoment.prices 2659 Bundle0332.v3 :=
  witness% EdenMoment.prices 2659 Zone332.valid3 Bundle0332.v3
private theorem check2659 : test 2659 Bundle0332.v3 (EdenMoment.prices 2659) pk2659.result = true := by decide +kernel
theorem ok2659 : Done EdenMoment.prices 2659 := ⟨Bundle0332.v3,pk2659,check2659⟩
theorem ready : Complete prices 2656 2660 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2656) (EdenMoment.single ok2657)) (EdenMoment.merge (EdenMoment.single ok2658) (EdenMoment.single ok2659)))
end TiltSeg0664
#print axioms TiltSeg0664.ready
