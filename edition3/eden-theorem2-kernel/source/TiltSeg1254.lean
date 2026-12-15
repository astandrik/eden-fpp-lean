import TiltDB
import TiltImport
import Zone0627
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1254

private noncomputable def pk5016 : Packet EdenMoment.prices 5016 Bundle0627.v0 :=
  witness% EdenMoment.prices 5016 Zone627.valid0 Bundle0627.v0
private theorem check5016 : test 5016 Bundle0627.v0 (EdenMoment.prices 5016) pk5016.result = true := by decide +kernel
theorem ok5016 : Done EdenMoment.prices 5016 := ⟨Bundle0627.v0,pk5016,check5016⟩

private noncomputable def pk5017 : Packet EdenMoment.prices 5017 Bundle0627.v1 :=
  witness% EdenMoment.prices 5017 Zone627.valid1 Bundle0627.v1
private theorem check5017 : test 5017 Bundle0627.v1 (EdenMoment.prices 5017) pk5017.result = true := by decide +kernel
theorem ok5017 : Done EdenMoment.prices 5017 := ⟨Bundle0627.v1,pk5017,check5017⟩

private noncomputable def pk5018 : Packet EdenMoment.prices 5018 Bundle0627.v2 :=
  witness% EdenMoment.prices 5018 Zone627.valid2 Bundle0627.v2
private theorem check5018 : test 5018 Bundle0627.v2 (EdenMoment.prices 5018) pk5018.result = true := by decide +kernel
theorem ok5018 : Done EdenMoment.prices 5018 := ⟨Bundle0627.v2,pk5018,check5018⟩

private noncomputable def pk5019 : Packet EdenMoment.prices 5019 Bundle0627.v3 :=
  witness% EdenMoment.prices 5019 Zone627.valid3 Bundle0627.v3
private theorem check5019 : test 5019 Bundle0627.v3 (EdenMoment.prices 5019) pk5019.result = true := by decide +kernel
theorem ok5019 : Done EdenMoment.prices 5019 := ⟨Bundle0627.v3,pk5019,check5019⟩
theorem ready : Complete prices 5016 5020 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5016) (EdenMoment.single ok5017)) (EdenMoment.merge (EdenMoment.single ok5018) (EdenMoment.single ok5019)))
end TiltSeg1254
#print axioms TiltSeg1254.ready
