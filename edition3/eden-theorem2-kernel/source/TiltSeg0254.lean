import TiltDB
import TiltImport
import Zone0127
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0254

private noncomputable def pk1016 : Packet EdenMoment.prices 1016 Bundle0127.v0 :=
  witness% EdenMoment.prices 1016 Zone127.valid0 Bundle0127.v0
private theorem check1016 : test 1016 Bundle0127.v0 (EdenMoment.prices 1016) pk1016.result = true := by decide +kernel
theorem ok1016 : Done EdenMoment.prices 1016 := ⟨Bundle0127.v0,pk1016,check1016⟩

private noncomputable def pk1017 : Packet EdenMoment.prices 1017 Bundle0127.v1 :=
  witness% EdenMoment.prices 1017 Zone127.valid1 Bundle0127.v1
private theorem check1017 : test 1017 Bundle0127.v1 (EdenMoment.prices 1017) pk1017.result = true := by decide +kernel
theorem ok1017 : Done EdenMoment.prices 1017 := ⟨Bundle0127.v1,pk1017,check1017⟩

private noncomputable def pk1018 : Packet EdenMoment.prices 1018 Bundle0127.v2 :=
  witness% EdenMoment.prices 1018 Zone127.valid2 Bundle0127.v2
private theorem check1018 : test 1018 Bundle0127.v2 (EdenMoment.prices 1018) pk1018.result = true := by decide +kernel
theorem ok1018 : Done EdenMoment.prices 1018 := ⟨Bundle0127.v2,pk1018,check1018⟩

private noncomputable def pk1019 : Packet EdenMoment.prices 1019 Bundle0127.v3 :=
  witness% EdenMoment.prices 1019 Zone127.valid3 Bundle0127.v3
private theorem check1019 : test 1019 Bundle0127.v3 (EdenMoment.prices 1019) pk1019.result = true := by decide +kernel
theorem ok1019 : Done EdenMoment.prices 1019 := ⟨Bundle0127.v3,pk1019,check1019⟩
theorem ready : Complete prices 1016 1020 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1016) (EdenMoment.single ok1017)) (EdenMoment.merge (EdenMoment.single ok1018) (EdenMoment.single ok1019)))
end TiltSeg0254
#print axioms TiltSeg0254.ready
