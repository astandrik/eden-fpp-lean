import TiltDB
import TiltImport
import Zone0174
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0348

private noncomputable def pk1392 : Packet EdenMoment.prices 1392 Bundle0174.v0 :=
  witness% EdenMoment.prices 1392 Zone174.valid0 Bundle0174.v0
private theorem check1392 : test 1392 Bundle0174.v0 (EdenMoment.prices 1392) pk1392.result = true := by decide +kernel
theorem ok1392 : Done EdenMoment.prices 1392 := ⟨Bundle0174.v0,pk1392,check1392⟩

private noncomputable def pk1393 : Packet EdenMoment.prices 1393 Bundle0174.v1 :=
  witness% EdenMoment.prices 1393 Zone174.valid1 Bundle0174.v1
private theorem check1393 : test 1393 Bundle0174.v1 (EdenMoment.prices 1393) pk1393.result = true := by decide +kernel
theorem ok1393 : Done EdenMoment.prices 1393 := ⟨Bundle0174.v1,pk1393,check1393⟩

private noncomputable def pk1394 : Packet EdenMoment.prices 1394 Bundle0174.v2 :=
  witness% EdenMoment.prices 1394 Zone174.valid2 Bundle0174.v2
private theorem check1394 : test 1394 Bundle0174.v2 (EdenMoment.prices 1394) pk1394.result = true := by decide +kernel
theorem ok1394 : Done EdenMoment.prices 1394 := ⟨Bundle0174.v2,pk1394,check1394⟩

private noncomputable def pk1395 : Packet EdenMoment.prices 1395 Bundle0174.v3 :=
  witness% EdenMoment.prices 1395 Zone174.valid3 Bundle0174.v3
private theorem check1395 : test 1395 Bundle0174.v3 (EdenMoment.prices 1395) pk1395.result = true := by decide +kernel
theorem ok1395 : Done EdenMoment.prices 1395 := ⟨Bundle0174.v3,pk1395,check1395⟩
theorem ready : Complete prices 1392 1396 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1392) (EdenMoment.single ok1393)) (EdenMoment.merge (EdenMoment.single ok1394) (EdenMoment.single ok1395)))
end TiltSeg0348
#print axioms TiltSeg0348.ready
