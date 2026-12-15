import TiltDB
import TiltImport
import Zone0074
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0149

private noncomputable def pk596 : Packet EdenMoment.prices 596 Bundle0074.v4 :=
  witness% EdenMoment.prices 596 Zone74.valid4 Bundle0074.v4
private theorem check596 : test 596 Bundle0074.v4 (EdenMoment.prices 596) pk596.result = true := by decide +kernel
theorem ok596 : Done EdenMoment.prices 596 := ⟨Bundle0074.v4,pk596,check596⟩

private noncomputable def pk597 : Packet EdenMoment.prices 597 Bundle0074.v5 :=
  witness% EdenMoment.prices 597 Zone74.valid5 Bundle0074.v5
private theorem check597 : test 597 Bundle0074.v5 (EdenMoment.prices 597) pk597.result = true := by decide +kernel
theorem ok597 : Done EdenMoment.prices 597 := ⟨Bundle0074.v5,pk597,check597⟩

private noncomputable def pk598 : Packet EdenMoment.prices 598 Bundle0074.v6 :=
  witness% EdenMoment.prices 598 Zone74.valid6 Bundle0074.v6
private theorem check598 : test 598 Bundle0074.v6 (EdenMoment.prices 598) pk598.result = true := by decide +kernel
theorem ok598 : Done EdenMoment.prices 598 := ⟨Bundle0074.v6,pk598,check598⟩

private noncomputable def pk599 : Packet EdenMoment.prices 599 Bundle0074.v7 :=
  witness% EdenMoment.prices 599 Zone74.valid7 Bundle0074.v7
private theorem check599 : test 599 Bundle0074.v7 (EdenMoment.prices 599) pk599.result = true := by decide +kernel
theorem ok599 : Done EdenMoment.prices 599 := ⟨Bundle0074.v7,pk599,check599⟩
theorem ready : Complete prices 596 600 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok596) (EdenMoment.single ok597)) (EdenMoment.merge (EdenMoment.single ok598) (EdenMoment.single ok599)))
end TiltSeg0149
#print axioms TiltSeg0149.ready
