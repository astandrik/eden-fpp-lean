import TiltDB
import TiltImport
import Zone0422
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0845

private noncomputable def pk3380 : Packet EdenMoment.prices 3380 Bundle0422.v4 :=
  witness% EdenMoment.prices 3380 Zone422.valid4 Bundle0422.v4
private theorem check3380 : test 3380 Bundle0422.v4 (EdenMoment.prices 3380) pk3380.result = true := by decide +kernel
theorem ok3380 : Done EdenMoment.prices 3380 := ⟨Bundle0422.v4,pk3380,check3380⟩

private noncomputable def pk3381 : Packet EdenMoment.prices 3381 Bundle0422.v5 :=
  witness% EdenMoment.prices 3381 Zone422.valid5 Bundle0422.v5
private theorem check3381 : test 3381 Bundle0422.v5 (EdenMoment.prices 3381) pk3381.result = true := by decide +kernel
theorem ok3381 : Done EdenMoment.prices 3381 := ⟨Bundle0422.v5,pk3381,check3381⟩

private noncomputable def pk3382 : Packet EdenMoment.prices 3382 Bundle0422.v6 :=
  witness% EdenMoment.prices 3382 Zone422.valid6 Bundle0422.v6
private theorem check3382 : test 3382 Bundle0422.v6 (EdenMoment.prices 3382) pk3382.result = true := by decide +kernel
theorem ok3382 : Done EdenMoment.prices 3382 := ⟨Bundle0422.v6,pk3382,check3382⟩

private noncomputable def pk3383 : Packet EdenMoment.prices 3383 Bundle0422.v7 :=
  witness% EdenMoment.prices 3383 Zone422.valid7 Bundle0422.v7
private theorem check3383 : test 3383 Bundle0422.v7 (EdenMoment.prices 3383) pk3383.result = true := by decide +kernel
theorem ok3383 : Done EdenMoment.prices 3383 := ⟨Bundle0422.v7,pk3383,check3383⟩
theorem ready : Complete prices 3380 3384 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3380) (EdenMoment.single ok3381)) (EdenMoment.merge (EdenMoment.single ok3382) (EdenMoment.single ok3383)))
end TiltSeg0845
#print axioms TiltSeg0845.ready
