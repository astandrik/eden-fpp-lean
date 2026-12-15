import TiltDB
import TiltImport
import Zone0429
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0859

private noncomputable def pk3436 : Packet EdenMoment.prices 3436 Bundle0429.v4 :=
  witness% EdenMoment.prices 3436 Zone429.valid4 Bundle0429.v4
private theorem check3436 : test 3436 Bundle0429.v4 (EdenMoment.prices 3436) pk3436.result = true := by decide +kernel
theorem ok3436 : Done EdenMoment.prices 3436 := ⟨Bundle0429.v4,pk3436,check3436⟩

private noncomputable def pk3437 : Packet EdenMoment.prices 3437 Bundle0429.v5 :=
  witness% EdenMoment.prices 3437 Zone429.valid5 Bundle0429.v5
private theorem check3437 : test 3437 Bundle0429.v5 (EdenMoment.prices 3437) pk3437.result = true := by decide +kernel
theorem ok3437 : Done EdenMoment.prices 3437 := ⟨Bundle0429.v5,pk3437,check3437⟩

private noncomputable def pk3438 : Packet EdenMoment.prices 3438 Bundle0429.v6 :=
  witness% EdenMoment.prices 3438 Zone429.valid6 Bundle0429.v6
private theorem check3438 : test 3438 Bundle0429.v6 (EdenMoment.prices 3438) pk3438.result = true := by decide +kernel
theorem ok3438 : Done EdenMoment.prices 3438 := ⟨Bundle0429.v6,pk3438,check3438⟩

private noncomputable def pk3439 : Packet EdenMoment.prices 3439 Bundle0429.v7 :=
  witness% EdenMoment.prices 3439 Zone429.valid7 Bundle0429.v7
private theorem check3439 : test 3439 Bundle0429.v7 (EdenMoment.prices 3439) pk3439.result = true := by decide +kernel
theorem ok3439 : Done EdenMoment.prices 3439 := ⟨Bundle0429.v7,pk3439,check3439⟩
theorem ready : Complete prices 3436 3440 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3436) (EdenMoment.single ok3437)) (EdenMoment.merge (EdenMoment.single ok3438) (EdenMoment.single ok3439)))
end TiltSeg0859
#print axioms TiltSeg0859.ready
