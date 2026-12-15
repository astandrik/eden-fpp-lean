import TiltDB
import TiltImport
import Zone0808
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1616

private noncomputable def pk6464 : Packet EdenMoment.prices 6464 Bundle0808.v0 :=
  witness% EdenMoment.prices 6464 Zone808.valid0 Bundle0808.v0
private theorem check6464 : test 6464 Bundle0808.v0 (EdenMoment.prices 6464) pk6464.result = true := by decide +kernel
theorem ok6464 : Done EdenMoment.prices 6464 := ⟨Bundle0808.v0,pk6464,check6464⟩

private noncomputable def pk6465 : Packet EdenMoment.prices 6465 Bundle0808.v1 :=
  witness% EdenMoment.prices 6465 Zone808.valid1 Bundle0808.v1
private theorem check6465 : test 6465 Bundle0808.v1 (EdenMoment.prices 6465) pk6465.result = true := by decide +kernel
theorem ok6465 : Done EdenMoment.prices 6465 := ⟨Bundle0808.v1,pk6465,check6465⟩

private noncomputable def pk6466 : Packet EdenMoment.prices 6466 Bundle0808.v2 :=
  witness% EdenMoment.prices 6466 Zone808.valid2 Bundle0808.v2
private theorem check6466 : test 6466 Bundle0808.v2 (EdenMoment.prices 6466) pk6466.result = true := by decide +kernel
theorem ok6466 : Done EdenMoment.prices 6466 := ⟨Bundle0808.v2,pk6466,check6466⟩

private noncomputable def pk6467 : Packet EdenMoment.prices 6467 Bundle0808.v3 :=
  witness% EdenMoment.prices 6467 Zone808.valid3 Bundle0808.v3
private theorem check6467 : test 6467 Bundle0808.v3 (EdenMoment.prices 6467) pk6467.result = true := by decide +kernel
theorem ok6467 : Done EdenMoment.prices 6467 := ⟨Bundle0808.v3,pk6467,check6467⟩
theorem ready : Complete prices 6464 6468 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6464) (EdenMoment.single ok6465)) (EdenMoment.merge (EdenMoment.single ok6466) (EdenMoment.single ok6467)))
end TiltSeg1616
#print axioms TiltSeg1616.ready
