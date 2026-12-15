import TiltDB
import TiltImport
import Zone0451
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0903

private noncomputable def pk3612 : Packet EdenMoment.prices 3612 Bundle0451.v4 :=
  witness% EdenMoment.prices 3612 Zone451.valid4 Bundle0451.v4
private theorem check3612 : test 3612 Bundle0451.v4 (EdenMoment.prices 3612) pk3612.result = true := by decide +kernel
theorem ok3612 : Done EdenMoment.prices 3612 := ⟨Bundle0451.v4,pk3612,check3612⟩

private noncomputable def pk3613 : Packet EdenMoment.prices 3613 Bundle0451.v5 :=
  witness% EdenMoment.prices 3613 Zone451.valid5 Bundle0451.v5
private theorem check3613 : test 3613 Bundle0451.v5 (EdenMoment.prices 3613) pk3613.result = true := by decide +kernel
theorem ok3613 : Done EdenMoment.prices 3613 := ⟨Bundle0451.v5,pk3613,check3613⟩

private noncomputable def pk3614 : Packet EdenMoment.prices 3614 Bundle0451.v6 :=
  witness% EdenMoment.prices 3614 Zone451.valid6 Bundle0451.v6
private theorem check3614 : test 3614 Bundle0451.v6 (EdenMoment.prices 3614) pk3614.result = true := by decide +kernel
theorem ok3614 : Done EdenMoment.prices 3614 := ⟨Bundle0451.v6,pk3614,check3614⟩

private noncomputable def pk3615 : Packet EdenMoment.prices 3615 Bundle0451.v7 :=
  witness% EdenMoment.prices 3615 Zone451.valid7 Bundle0451.v7
private theorem check3615 : test 3615 Bundle0451.v7 (EdenMoment.prices 3615) pk3615.result = true := by decide +kernel
theorem ok3615 : Done EdenMoment.prices 3615 := ⟨Bundle0451.v7,pk3615,check3615⟩
theorem ready : Complete prices 3612 3616 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3612) (EdenMoment.single ok3613)) (EdenMoment.merge (EdenMoment.single ok3614) (EdenMoment.single ok3615)))
end TiltSeg0903
#print axioms TiltSeg0903.ready
