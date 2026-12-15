import TiltDB
import TiltImport
import Zone0037
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0074

private noncomputable def pk296 : Packet EdenMoment.prices 296 Bundle0037.v0 :=
  witness% EdenMoment.prices 296 Zone37.valid0 Bundle0037.v0
private theorem check296 : test 296 Bundle0037.v0 (EdenMoment.prices 296) pk296.result = true := by decide +kernel
theorem ok296 : Done EdenMoment.prices 296 := ⟨Bundle0037.v0,pk296,check296⟩

private noncomputable def pk297 : Packet EdenMoment.prices 297 Bundle0037.v1 :=
  witness% EdenMoment.prices 297 Zone37.valid1 Bundle0037.v1
private theorem check297 : test 297 Bundle0037.v1 (EdenMoment.prices 297) pk297.result = true := by decide +kernel
theorem ok297 : Done EdenMoment.prices 297 := ⟨Bundle0037.v1,pk297,check297⟩

private noncomputable def pk298 : Packet EdenMoment.prices 298 Bundle0037.v2 :=
  witness% EdenMoment.prices 298 Zone37.valid2 Bundle0037.v2
private theorem check298 : test 298 Bundle0037.v2 (EdenMoment.prices 298) pk298.result = true := by decide +kernel
theorem ok298 : Done EdenMoment.prices 298 := ⟨Bundle0037.v2,pk298,check298⟩

private noncomputable def pk299 : Packet EdenMoment.prices 299 Bundle0037.v3 :=
  witness% EdenMoment.prices 299 Zone37.valid3 Bundle0037.v3
private theorem check299 : test 299 Bundle0037.v3 (EdenMoment.prices 299) pk299.result = true := by decide +kernel
theorem ok299 : Done EdenMoment.prices 299 := ⟨Bundle0037.v3,pk299,check299⟩
theorem ready : Complete prices 296 300 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok296) (EdenMoment.single ok297)) (EdenMoment.merge (EdenMoment.single ok298) (EdenMoment.single ok299)))
end TiltSeg0074
#print axioms TiltSeg0074.ready
