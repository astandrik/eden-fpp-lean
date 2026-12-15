import TiltDB
import TiltImport
import Zone0752
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1504

private noncomputable def pk6016 : Packet EdenMoment.prices 6016 Bundle0752.v0 :=
  witness% EdenMoment.prices 6016 Zone752.valid0 Bundle0752.v0
private theorem check6016 : test 6016 Bundle0752.v0 (EdenMoment.prices 6016) pk6016.result = true := by decide +kernel
theorem ok6016 : Done EdenMoment.prices 6016 := ⟨Bundle0752.v0,pk6016,check6016⟩

private noncomputable def pk6017 : Packet EdenMoment.prices 6017 Bundle0752.v1 :=
  witness% EdenMoment.prices 6017 Zone752.valid1 Bundle0752.v1
private theorem check6017 : test 6017 Bundle0752.v1 (EdenMoment.prices 6017) pk6017.result = true := by decide +kernel
theorem ok6017 : Done EdenMoment.prices 6017 := ⟨Bundle0752.v1,pk6017,check6017⟩

private noncomputable def pk6018 : Packet EdenMoment.prices 6018 Bundle0752.v2 :=
  witness% EdenMoment.prices 6018 Zone752.valid2 Bundle0752.v2
private theorem check6018 : test 6018 Bundle0752.v2 (EdenMoment.prices 6018) pk6018.result = true := by decide +kernel
theorem ok6018 : Done EdenMoment.prices 6018 := ⟨Bundle0752.v2,pk6018,check6018⟩

private noncomputable def pk6019 : Packet EdenMoment.prices 6019 Bundle0752.v3 :=
  witness% EdenMoment.prices 6019 Zone752.valid3 Bundle0752.v3
private theorem check6019 : test 6019 Bundle0752.v3 (EdenMoment.prices 6019) pk6019.result = true := by decide +kernel
theorem ok6019 : Done EdenMoment.prices 6019 := ⟨Bundle0752.v3,pk6019,check6019⟩
theorem ready : Complete prices 6016 6020 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6016) (EdenMoment.single ok6017)) (EdenMoment.merge (EdenMoment.single ok6018) (EdenMoment.single ok6019)))
end TiltSeg1504
#print axioms TiltSeg1504.ready
