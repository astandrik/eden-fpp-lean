import TiltDB
import TiltImport
import Zone0632
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1264

private noncomputable def pk5056 : Packet EdenMoment.prices 5056 Bundle0632.v0 :=
  witness% EdenMoment.prices 5056 Zone632.valid0 Bundle0632.v0
private theorem check5056 : test 5056 Bundle0632.v0 (EdenMoment.prices 5056) pk5056.result = true := by decide +kernel
theorem ok5056 : Done EdenMoment.prices 5056 := ⟨Bundle0632.v0,pk5056,check5056⟩

private noncomputable def pk5057 : Packet EdenMoment.prices 5057 Bundle0632.v1 :=
  witness% EdenMoment.prices 5057 Zone632.valid1 Bundle0632.v1
private theorem check5057 : test 5057 Bundle0632.v1 (EdenMoment.prices 5057) pk5057.result = true := by decide +kernel
theorem ok5057 : Done EdenMoment.prices 5057 := ⟨Bundle0632.v1,pk5057,check5057⟩

private noncomputable def pk5058 : Packet EdenMoment.prices 5058 Bundle0632.v2 :=
  witness% EdenMoment.prices 5058 Zone632.valid2 Bundle0632.v2
private theorem check5058 : test 5058 Bundle0632.v2 (EdenMoment.prices 5058) pk5058.result = true := by decide +kernel
theorem ok5058 : Done EdenMoment.prices 5058 := ⟨Bundle0632.v2,pk5058,check5058⟩

private noncomputable def pk5059 : Packet EdenMoment.prices 5059 Bundle0632.v3 :=
  witness% EdenMoment.prices 5059 Zone632.valid3 Bundle0632.v3
private theorem check5059 : test 5059 Bundle0632.v3 (EdenMoment.prices 5059) pk5059.result = true := by decide +kernel
theorem ok5059 : Done EdenMoment.prices 5059 := ⟨Bundle0632.v3,pk5059,check5059⟩
theorem ready : Complete prices 5056 5060 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5056) (EdenMoment.single ok5057)) (EdenMoment.merge (EdenMoment.single ok5058) (EdenMoment.single ok5059)))
end TiltSeg1264
#print axioms TiltSeg1264.ready
