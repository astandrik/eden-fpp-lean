import TiltDB
import TiltImport
import Zone0537
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1074

private noncomputable def pk4296 : Packet EdenMoment.prices 4296 Bundle0537.v0 :=
  witness% EdenMoment.prices 4296 Zone537.valid0 Bundle0537.v0
private theorem check4296 : test 4296 Bundle0537.v0 (EdenMoment.prices 4296) pk4296.result = true := by decide +kernel
theorem ok4296 : Done EdenMoment.prices 4296 := ⟨Bundle0537.v0,pk4296,check4296⟩

private noncomputable def pk4297 : Packet EdenMoment.prices 4297 Bundle0537.v1 :=
  witness% EdenMoment.prices 4297 Zone537.valid1 Bundle0537.v1
private theorem check4297 : test 4297 Bundle0537.v1 (EdenMoment.prices 4297) pk4297.result = true := by decide +kernel
theorem ok4297 : Done EdenMoment.prices 4297 := ⟨Bundle0537.v1,pk4297,check4297⟩

private noncomputable def pk4298 : Packet EdenMoment.prices 4298 Bundle0537.v2 :=
  witness% EdenMoment.prices 4298 Zone537.valid2 Bundle0537.v2
private theorem check4298 : test 4298 Bundle0537.v2 (EdenMoment.prices 4298) pk4298.result = true := by decide +kernel
theorem ok4298 : Done EdenMoment.prices 4298 := ⟨Bundle0537.v2,pk4298,check4298⟩

private noncomputable def pk4299 : Packet EdenMoment.prices 4299 Bundle0537.v3 :=
  witness% EdenMoment.prices 4299 Zone537.valid3 Bundle0537.v3
private theorem check4299 : test 4299 Bundle0537.v3 (EdenMoment.prices 4299) pk4299.result = true := by decide +kernel
theorem ok4299 : Done EdenMoment.prices 4299 := ⟨Bundle0537.v3,pk4299,check4299⟩
theorem ready : Complete prices 4296 4300 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4296) (EdenMoment.single ok4297)) (EdenMoment.merge (EdenMoment.single ok4298) (EdenMoment.single ok4299)))
end TiltSeg1074
#print axioms TiltSeg1074.ready
