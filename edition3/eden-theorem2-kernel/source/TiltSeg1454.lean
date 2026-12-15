import TiltDB
import TiltImport
import Zone0727
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1454

private noncomputable def pk5816 : Packet EdenMoment.prices 5816 Bundle0727.v0 :=
  witness% EdenMoment.prices 5816 Zone727.valid0 Bundle0727.v0
private theorem check5816 : test 5816 Bundle0727.v0 (EdenMoment.prices 5816) pk5816.result = true := by decide +kernel
theorem ok5816 : Done EdenMoment.prices 5816 := ⟨Bundle0727.v0,pk5816,check5816⟩

private noncomputable def pk5817 : Packet EdenMoment.prices 5817 Bundle0727.v1 :=
  witness% EdenMoment.prices 5817 Zone727.valid1 Bundle0727.v1
private theorem check5817 : test 5817 Bundle0727.v1 (EdenMoment.prices 5817) pk5817.result = true := by decide +kernel
theorem ok5817 : Done EdenMoment.prices 5817 := ⟨Bundle0727.v1,pk5817,check5817⟩

private noncomputable def pk5818 : Packet EdenMoment.prices 5818 Bundle0727.v2 :=
  witness% EdenMoment.prices 5818 Zone727.valid2 Bundle0727.v2
private theorem check5818 : test 5818 Bundle0727.v2 (EdenMoment.prices 5818) pk5818.result = true := by decide +kernel
theorem ok5818 : Done EdenMoment.prices 5818 := ⟨Bundle0727.v2,pk5818,check5818⟩

private noncomputable def pk5819 : Packet EdenMoment.prices 5819 Bundle0727.v3 :=
  witness% EdenMoment.prices 5819 Zone727.valid3 Bundle0727.v3
private theorem check5819 : test 5819 Bundle0727.v3 (EdenMoment.prices 5819) pk5819.result = true := by decide +kernel
theorem ok5819 : Done EdenMoment.prices 5819 := ⟨Bundle0727.v3,pk5819,check5819⟩
theorem ready : Complete prices 5816 5820 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5816) (EdenMoment.single ok5817)) (EdenMoment.merge (EdenMoment.single ok5818) (EdenMoment.single ok5819)))
end TiltSeg1454
#print axioms TiltSeg1454.ready
