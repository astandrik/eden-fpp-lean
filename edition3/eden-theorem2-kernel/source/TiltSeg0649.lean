import TiltDB
import TiltImport
import Zone0324
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0649

private noncomputable def pk2596 : Packet EdenMoment.prices 2596 Bundle0324.v4 :=
  witness% EdenMoment.prices 2596 Zone324.valid4 Bundle0324.v4
private theorem check2596 : test 2596 Bundle0324.v4 (EdenMoment.prices 2596) pk2596.result = true := by decide +kernel
theorem ok2596 : Done EdenMoment.prices 2596 := ⟨Bundle0324.v4,pk2596,check2596⟩

private noncomputable def pk2597 : Packet EdenMoment.prices 2597 Bundle0324.v5 :=
  witness% EdenMoment.prices 2597 Zone324.valid5 Bundle0324.v5
private theorem check2597 : test 2597 Bundle0324.v5 (EdenMoment.prices 2597) pk2597.result = true := by decide +kernel
theorem ok2597 : Done EdenMoment.prices 2597 := ⟨Bundle0324.v5,pk2597,check2597⟩

private noncomputable def pk2598 : Packet EdenMoment.prices 2598 Bundle0324.v6 :=
  witness% EdenMoment.prices 2598 Zone324.valid6 Bundle0324.v6
private theorem check2598 : test 2598 Bundle0324.v6 (EdenMoment.prices 2598) pk2598.result = true := by decide +kernel
theorem ok2598 : Done EdenMoment.prices 2598 := ⟨Bundle0324.v6,pk2598,check2598⟩

private noncomputable def pk2599 : Packet EdenMoment.prices 2599 Bundle0324.v7 :=
  witness% EdenMoment.prices 2599 Zone324.valid7 Bundle0324.v7
private theorem check2599 : test 2599 Bundle0324.v7 (EdenMoment.prices 2599) pk2599.result = true := by decide +kernel
theorem ok2599 : Done EdenMoment.prices 2599 := ⟨Bundle0324.v7,pk2599,check2599⟩
theorem ready : Complete prices 2596 2600 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2596) (EdenMoment.single ok2597)) (EdenMoment.merge (EdenMoment.single ok2598) (EdenMoment.single ok2599)))
end TiltSeg0649
#print axioms TiltSeg0649.ready
