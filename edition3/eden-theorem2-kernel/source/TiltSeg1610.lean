import TiltDB
import TiltImport
import Zone0805
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1610

private noncomputable def pk6440 : Packet EdenMoment.prices 6440 Bundle0805.v0 :=
  witness% EdenMoment.prices 6440 Zone805.valid0 Bundle0805.v0
private theorem check6440 : test 6440 Bundle0805.v0 (EdenMoment.prices 6440) pk6440.result = true := by decide +kernel
theorem ok6440 : Done EdenMoment.prices 6440 := ⟨Bundle0805.v0,pk6440,check6440⟩

private noncomputable def pk6441 : Packet EdenMoment.prices 6441 Bundle0805.v1 :=
  witness% EdenMoment.prices 6441 Zone805.valid1 Bundle0805.v1
private theorem check6441 : test 6441 Bundle0805.v1 (EdenMoment.prices 6441) pk6441.result = true := by decide +kernel
theorem ok6441 : Done EdenMoment.prices 6441 := ⟨Bundle0805.v1,pk6441,check6441⟩

private noncomputable def pk6442 : Packet EdenMoment.prices 6442 Bundle0805.v2 :=
  witness% EdenMoment.prices 6442 Zone805.valid2 Bundle0805.v2
private theorem check6442 : test 6442 Bundle0805.v2 (EdenMoment.prices 6442) pk6442.result = true := by decide +kernel
theorem ok6442 : Done EdenMoment.prices 6442 := ⟨Bundle0805.v2,pk6442,check6442⟩

private noncomputable def pk6443 : Packet EdenMoment.prices 6443 Bundle0805.v3 :=
  witness% EdenMoment.prices 6443 Zone805.valid3 Bundle0805.v3
private theorem check6443 : test 6443 Bundle0805.v3 (EdenMoment.prices 6443) pk6443.result = true := by decide +kernel
theorem ok6443 : Done EdenMoment.prices 6443 := ⟨Bundle0805.v3,pk6443,check6443⟩
theorem ready : Complete prices 6440 6444 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6440) (EdenMoment.single ok6441)) (EdenMoment.merge (EdenMoment.single ok6442) (EdenMoment.single ok6443)))
end TiltSeg1610
#print axioms TiltSeg1610.ready
