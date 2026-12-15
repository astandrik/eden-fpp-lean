import TiltDB
import TiltImport
import Zone0466
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0933

private noncomputable def pk3732 : Packet EdenMoment.prices 3732 Bundle0466.v4 :=
  witness% EdenMoment.prices 3732 Zone466.valid4 Bundle0466.v4
private theorem check3732 : test 3732 Bundle0466.v4 (EdenMoment.prices 3732) pk3732.result = true := by decide +kernel
theorem ok3732 : Done EdenMoment.prices 3732 := ⟨Bundle0466.v4,pk3732,check3732⟩

private noncomputable def pk3733 : Packet EdenMoment.prices 3733 Bundle0466.v5 :=
  witness% EdenMoment.prices 3733 Zone466.valid5 Bundle0466.v5
private theorem check3733 : test 3733 Bundle0466.v5 (EdenMoment.prices 3733) pk3733.result = true := by decide +kernel
theorem ok3733 : Done EdenMoment.prices 3733 := ⟨Bundle0466.v5,pk3733,check3733⟩

private noncomputable def pk3734 : Packet EdenMoment.prices 3734 Bundle0466.v6 :=
  witness% EdenMoment.prices 3734 Zone466.valid6 Bundle0466.v6
private theorem check3734 : test 3734 Bundle0466.v6 (EdenMoment.prices 3734) pk3734.result = true := by decide +kernel
theorem ok3734 : Done EdenMoment.prices 3734 := ⟨Bundle0466.v6,pk3734,check3734⟩

private noncomputable def pk3735 : Packet EdenMoment.prices 3735 Bundle0466.v7 :=
  witness% EdenMoment.prices 3735 Zone466.valid7 Bundle0466.v7
private theorem check3735 : test 3735 Bundle0466.v7 (EdenMoment.prices 3735) pk3735.result = true := by decide +kernel
theorem ok3735 : Done EdenMoment.prices 3735 := ⟨Bundle0466.v7,pk3735,check3735⟩
theorem ready : Complete prices 3732 3736 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3732) (EdenMoment.single ok3733)) (EdenMoment.merge (EdenMoment.single ok3734) (EdenMoment.single ok3735)))
end TiltSeg0933
#print axioms TiltSeg0933.ready
