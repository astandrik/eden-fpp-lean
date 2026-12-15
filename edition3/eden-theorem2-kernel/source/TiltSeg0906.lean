import TiltDB
import TiltImport
import Zone0453
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0906

private noncomputable def pk3624 : Packet EdenMoment.prices 3624 Bundle0453.v0 :=
  witness% EdenMoment.prices 3624 Zone453.valid0 Bundle0453.v0
private theorem check3624 : test 3624 Bundle0453.v0 (EdenMoment.prices 3624) pk3624.result = true := by decide +kernel
theorem ok3624 : Done EdenMoment.prices 3624 := ⟨Bundle0453.v0,pk3624,check3624⟩

private noncomputable def pk3625 : Packet EdenMoment.prices 3625 Bundle0453.v1 :=
  witness% EdenMoment.prices 3625 Zone453.valid1 Bundle0453.v1
private theorem check3625 : test 3625 Bundle0453.v1 (EdenMoment.prices 3625) pk3625.result = true := by decide +kernel
theorem ok3625 : Done EdenMoment.prices 3625 := ⟨Bundle0453.v1,pk3625,check3625⟩

private noncomputable def pk3626 : Packet EdenMoment.prices 3626 Bundle0453.v2 :=
  witness% EdenMoment.prices 3626 Zone453.valid2 Bundle0453.v2
private theorem check3626 : test 3626 Bundle0453.v2 (EdenMoment.prices 3626) pk3626.result = true := by decide +kernel
theorem ok3626 : Done EdenMoment.prices 3626 := ⟨Bundle0453.v2,pk3626,check3626⟩

private noncomputable def pk3627 : Packet EdenMoment.prices 3627 Bundle0453.v3 :=
  witness% EdenMoment.prices 3627 Zone453.valid3 Bundle0453.v3
private theorem check3627 : test 3627 Bundle0453.v3 (EdenMoment.prices 3627) pk3627.result = true := by decide +kernel
theorem ok3627 : Done EdenMoment.prices 3627 := ⟨Bundle0453.v3,pk3627,check3627⟩
theorem ready : Complete prices 3624 3628 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3624) (EdenMoment.single ok3625)) (EdenMoment.merge (EdenMoment.single ok3626) (EdenMoment.single ok3627)))
end TiltSeg0906
#print axioms TiltSeg0906.ready
