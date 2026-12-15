import TiltDB
import TiltImport
import Zone0441
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0883

private noncomputable def pk3532 : Packet EdenMoment.prices 3532 Bundle0441.v4 :=
  witness% EdenMoment.prices 3532 Zone441.valid4 Bundle0441.v4
private theorem check3532 : test 3532 Bundle0441.v4 (EdenMoment.prices 3532) pk3532.result = true := by decide +kernel
theorem ok3532 : Done EdenMoment.prices 3532 := ⟨Bundle0441.v4,pk3532,check3532⟩

private noncomputable def pk3533 : Packet EdenMoment.prices 3533 Bundle0441.v5 :=
  witness% EdenMoment.prices 3533 Zone441.valid5 Bundle0441.v5
private theorem check3533 : test 3533 Bundle0441.v5 (EdenMoment.prices 3533) pk3533.result = true := by decide +kernel
theorem ok3533 : Done EdenMoment.prices 3533 := ⟨Bundle0441.v5,pk3533,check3533⟩

private noncomputable def pk3534 : Packet EdenMoment.prices 3534 Bundle0441.v6 :=
  witness% EdenMoment.prices 3534 Zone441.valid6 Bundle0441.v6
private theorem check3534 : test 3534 Bundle0441.v6 (EdenMoment.prices 3534) pk3534.result = true := by decide +kernel
theorem ok3534 : Done EdenMoment.prices 3534 := ⟨Bundle0441.v6,pk3534,check3534⟩

private noncomputable def pk3535 : Packet EdenMoment.prices 3535 Bundle0441.v7 :=
  witness% EdenMoment.prices 3535 Zone441.valid7 Bundle0441.v7
private theorem check3535 : test 3535 Bundle0441.v7 (EdenMoment.prices 3535) pk3535.result = true := by decide +kernel
theorem ok3535 : Done EdenMoment.prices 3535 := ⟨Bundle0441.v7,pk3535,check3535⟩
theorem ready : Complete prices 3532 3536 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3532) (EdenMoment.single ok3533)) (EdenMoment.merge (EdenMoment.single ok3534) (EdenMoment.single ok3535)))
end TiltSeg0883
#print axioms TiltSeg0883.ready
