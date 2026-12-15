import TiltDB
import TiltImport
import Zone0333
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0667

private noncomputable def pk2668 : Packet EdenMoment.prices 2668 Bundle0333.v4 :=
  witness% EdenMoment.prices 2668 Zone333.valid4 Bundle0333.v4
private theorem check2668 : test 2668 Bundle0333.v4 (EdenMoment.prices 2668) pk2668.result = true := by decide +kernel
theorem ok2668 : Done EdenMoment.prices 2668 := ⟨Bundle0333.v4,pk2668,check2668⟩

private noncomputable def pk2669 : Packet EdenMoment.prices 2669 Bundle0333.v5 :=
  witness% EdenMoment.prices 2669 Zone333.valid5 Bundle0333.v5
private theorem check2669 : test 2669 Bundle0333.v5 (EdenMoment.prices 2669) pk2669.result = true := by decide +kernel
theorem ok2669 : Done EdenMoment.prices 2669 := ⟨Bundle0333.v5,pk2669,check2669⟩

private noncomputable def pk2670 : Packet EdenMoment.prices 2670 Bundle0333.v6 :=
  witness% EdenMoment.prices 2670 Zone333.valid6 Bundle0333.v6
private theorem check2670 : test 2670 Bundle0333.v6 (EdenMoment.prices 2670) pk2670.result = true := by decide +kernel
theorem ok2670 : Done EdenMoment.prices 2670 := ⟨Bundle0333.v6,pk2670,check2670⟩

private noncomputable def pk2671 : Packet EdenMoment.prices 2671 Bundle0333.v7 :=
  witness% EdenMoment.prices 2671 Zone333.valid7 Bundle0333.v7
private theorem check2671 : test 2671 Bundle0333.v7 (EdenMoment.prices 2671) pk2671.result = true := by decide +kernel
theorem ok2671 : Done EdenMoment.prices 2671 := ⟨Bundle0333.v7,pk2671,check2671⟩
theorem ready : Complete prices 2668 2672 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2668) (EdenMoment.single ok2669)) (EdenMoment.merge (EdenMoment.single ok2670) (EdenMoment.single ok2671)))
end TiltSeg0667
#print axioms TiltSeg0667.ready
