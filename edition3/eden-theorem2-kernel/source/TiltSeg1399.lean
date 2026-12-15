import TiltDB
import TiltImport
import Zone0699
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1399

private noncomputable def pk5596 : Packet EdenMoment.prices 5596 Bundle0699.v4 :=
  witness% EdenMoment.prices 5596 Zone699.valid4 Bundle0699.v4
private theorem check5596 : test 5596 Bundle0699.v4 (EdenMoment.prices 5596) pk5596.result = true := by decide +kernel
theorem ok5596 : Done EdenMoment.prices 5596 := ⟨Bundle0699.v4,pk5596,check5596⟩

private noncomputable def pk5597 : Packet EdenMoment.prices 5597 Bundle0699.v5 :=
  witness% EdenMoment.prices 5597 Zone699.valid5 Bundle0699.v5
private theorem check5597 : test 5597 Bundle0699.v5 (EdenMoment.prices 5597) pk5597.result = true := by decide +kernel
theorem ok5597 : Done EdenMoment.prices 5597 := ⟨Bundle0699.v5,pk5597,check5597⟩

private noncomputable def pk5598 : Packet EdenMoment.prices 5598 Bundle0699.v6 :=
  witness% EdenMoment.prices 5598 Zone699.valid6 Bundle0699.v6
private theorem check5598 : test 5598 Bundle0699.v6 (EdenMoment.prices 5598) pk5598.result = true := by decide +kernel
theorem ok5598 : Done EdenMoment.prices 5598 := ⟨Bundle0699.v6,pk5598,check5598⟩

private noncomputable def pk5599 : Packet EdenMoment.prices 5599 Bundle0699.v7 :=
  witness% EdenMoment.prices 5599 Zone699.valid7 Bundle0699.v7
private theorem check5599 : test 5599 Bundle0699.v7 (EdenMoment.prices 5599) pk5599.result = true := by decide +kernel
theorem ok5599 : Done EdenMoment.prices 5599 := ⟨Bundle0699.v7,pk5599,check5599⟩
theorem ready : Complete prices 5596 5600 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5596) (EdenMoment.single ok5597)) (EdenMoment.merge (EdenMoment.single ok5598) (EdenMoment.single ok5599)))
end TiltSeg1399
#print axioms TiltSeg1399.ready
