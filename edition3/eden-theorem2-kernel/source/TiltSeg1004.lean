import TiltDB
import TiltImport
import Zone0502
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1004

private noncomputable def pk4016 : Packet EdenMoment.prices 4016 Bundle0502.v0 :=
  witness% EdenMoment.prices 4016 Zone502.valid0 Bundle0502.v0
private theorem check4016 : test 4016 Bundle0502.v0 (EdenMoment.prices 4016) pk4016.result = true := by decide +kernel
theorem ok4016 : Done EdenMoment.prices 4016 := ⟨Bundle0502.v0,pk4016,check4016⟩

private noncomputable def pk4017 : Packet EdenMoment.prices 4017 Bundle0502.v1 :=
  witness% EdenMoment.prices 4017 Zone502.valid1 Bundle0502.v1
private theorem check4017 : test 4017 Bundle0502.v1 (EdenMoment.prices 4017) pk4017.result = true := by decide +kernel
theorem ok4017 : Done EdenMoment.prices 4017 := ⟨Bundle0502.v1,pk4017,check4017⟩

private noncomputable def pk4018 : Packet EdenMoment.prices 4018 Bundle0502.v2 :=
  witness% EdenMoment.prices 4018 Zone502.valid2 Bundle0502.v2
private theorem check4018 : test 4018 Bundle0502.v2 (EdenMoment.prices 4018) pk4018.result = true := by decide +kernel
theorem ok4018 : Done EdenMoment.prices 4018 := ⟨Bundle0502.v2,pk4018,check4018⟩

private noncomputable def pk4019 : Packet EdenMoment.prices 4019 Bundle0502.v3 :=
  witness% EdenMoment.prices 4019 Zone502.valid3 Bundle0502.v3
private theorem check4019 : test 4019 Bundle0502.v3 (EdenMoment.prices 4019) pk4019.result = true := by decide +kernel
theorem ok4019 : Done EdenMoment.prices 4019 := ⟨Bundle0502.v3,pk4019,check4019⟩
theorem ready : Complete prices 4016 4020 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4016) (EdenMoment.single ok4017)) (EdenMoment.merge (EdenMoment.single ok4018) (EdenMoment.single ok4019)))
end TiltSeg1004
#print axioms TiltSeg1004.ready
