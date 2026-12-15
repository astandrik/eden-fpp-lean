import TiltDB
import TiltImport
import Zone0440
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0880

private noncomputable def pk3520 : Packet EdenMoment.prices 3520 Bundle0440.v0 :=
  witness% EdenMoment.prices 3520 Zone440.valid0 Bundle0440.v0
private theorem check3520 : test 3520 Bundle0440.v0 (EdenMoment.prices 3520) pk3520.result = true := by decide +kernel
theorem ok3520 : Done EdenMoment.prices 3520 := ⟨Bundle0440.v0,pk3520,check3520⟩

private noncomputable def pk3521 : Packet EdenMoment.prices 3521 Bundle0440.v1 :=
  witness% EdenMoment.prices 3521 Zone440.valid1 Bundle0440.v1
private theorem check3521 : test 3521 Bundle0440.v1 (EdenMoment.prices 3521) pk3521.result = true := by decide +kernel
theorem ok3521 : Done EdenMoment.prices 3521 := ⟨Bundle0440.v1,pk3521,check3521⟩

private noncomputable def pk3522 : Packet EdenMoment.prices 3522 Bundle0440.v2 :=
  witness% EdenMoment.prices 3522 Zone440.valid2 Bundle0440.v2
private theorem check3522 : test 3522 Bundle0440.v2 (EdenMoment.prices 3522) pk3522.result = true := by decide +kernel
theorem ok3522 : Done EdenMoment.prices 3522 := ⟨Bundle0440.v2,pk3522,check3522⟩

private noncomputable def pk3523 : Packet EdenMoment.prices 3523 Bundle0440.v3 :=
  witness% EdenMoment.prices 3523 Zone440.valid3 Bundle0440.v3
private theorem check3523 : test 3523 Bundle0440.v3 (EdenMoment.prices 3523) pk3523.result = true := by decide +kernel
theorem ok3523 : Done EdenMoment.prices 3523 := ⟨Bundle0440.v3,pk3523,check3523⟩
theorem ready : Complete prices 3520 3524 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3520) (EdenMoment.single ok3521)) (EdenMoment.merge (EdenMoment.single ok3522) (EdenMoment.single ok3523)))
end TiltSeg0880
#print axioms TiltSeg0880.ready
