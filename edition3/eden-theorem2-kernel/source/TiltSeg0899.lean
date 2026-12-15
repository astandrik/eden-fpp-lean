import TiltDB
import TiltImport
import Zone0449
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0899

private noncomputable def pk3596 : Packet EdenMoment.prices 3596 Bundle0449.v4 :=
  witness% EdenMoment.prices 3596 Zone449.valid4 Bundle0449.v4
private theorem check3596 : test 3596 Bundle0449.v4 (EdenMoment.prices 3596) pk3596.result = true := by decide +kernel
theorem ok3596 : Done EdenMoment.prices 3596 := ⟨Bundle0449.v4,pk3596,check3596⟩

private noncomputable def pk3597 : Packet EdenMoment.prices 3597 Bundle0449.v5 :=
  witness% EdenMoment.prices 3597 Zone449.valid5 Bundle0449.v5
private theorem check3597 : test 3597 Bundle0449.v5 (EdenMoment.prices 3597) pk3597.result = true := by decide +kernel
theorem ok3597 : Done EdenMoment.prices 3597 := ⟨Bundle0449.v5,pk3597,check3597⟩

private noncomputable def pk3598 : Packet EdenMoment.prices 3598 Bundle0449.v6 :=
  witness% EdenMoment.prices 3598 Zone449.valid6 Bundle0449.v6
private theorem check3598 : test 3598 Bundle0449.v6 (EdenMoment.prices 3598) pk3598.result = true := by decide +kernel
theorem ok3598 : Done EdenMoment.prices 3598 := ⟨Bundle0449.v6,pk3598,check3598⟩

private noncomputable def pk3599 : Packet EdenMoment.prices 3599 Bundle0449.v7 :=
  witness% EdenMoment.prices 3599 Zone449.valid7 Bundle0449.v7
private theorem check3599 : test 3599 Bundle0449.v7 (EdenMoment.prices 3599) pk3599.result = true := by decide +kernel
theorem ok3599 : Done EdenMoment.prices 3599 := ⟨Bundle0449.v7,pk3599,check3599⟩
theorem ready : Complete prices 3596 3600 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3596) (EdenMoment.single ok3597)) (EdenMoment.merge (EdenMoment.single ok3598) (EdenMoment.single ok3599)))
end TiltSeg0899
#print axioms TiltSeg0899.ready
