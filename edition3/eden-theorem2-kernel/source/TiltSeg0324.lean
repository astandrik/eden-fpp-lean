import TiltDB
import TiltImport
import Zone0162
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0324

private noncomputable def pk1296 : Packet EdenMoment.prices 1296 Bundle0162.v0 :=
  witness% EdenMoment.prices 1296 Zone162.valid0 Bundle0162.v0
private theorem check1296 : test 1296 Bundle0162.v0 (EdenMoment.prices 1296) pk1296.result = true := by decide +kernel
theorem ok1296 : Done EdenMoment.prices 1296 := ⟨Bundle0162.v0,pk1296,check1296⟩

private noncomputable def pk1297 : Packet EdenMoment.prices 1297 Bundle0162.v1 :=
  witness% EdenMoment.prices 1297 Zone162.valid1 Bundle0162.v1
private theorem check1297 : test 1297 Bundle0162.v1 (EdenMoment.prices 1297) pk1297.result = true := by decide +kernel
theorem ok1297 : Done EdenMoment.prices 1297 := ⟨Bundle0162.v1,pk1297,check1297⟩

private noncomputable def pk1298 : Packet EdenMoment.prices 1298 Bundle0162.v2 :=
  witness% EdenMoment.prices 1298 Zone162.valid2 Bundle0162.v2
private theorem check1298 : test 1298 Bundle0162.v2 (EdenMoment.prices 1298) pk1298.result = true := by decide +kernel
theorem ok1298 : Done EdenMoment.prices 1298 := ⟨Bundle0162.v2,pk1298,check1298⟩

private noncomputable def pk1299 : Packet EdenMoment.prices 1299 Bundle0162.v3 :=
  witness% EdenMoment.prices 1299 Zone162.valid3 Bundle0162.v3
private theorem check1299 : test 1299 Bundle0162.v3 (EdenMoment.prices 1299) pk1299.result = true := by decide +kernel
theorem ok1299 : Done EdenMoment.prices 1299 := ⟨Bundle0162.v3,pk1299,check1299⟩
theorem ready : Complete prices 1296 1300 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1296) (EdenMoment.single ok1297)) (EdenMoment.merge (EdenMoment.single ok1298) (EdenMoment.single ok1299)))
end TiltSeg0324
#print axioms TiltSeg0324.ready
