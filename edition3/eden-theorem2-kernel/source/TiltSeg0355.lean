import TiltDB
import TiltImport
import Zone0177
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0355

private noncomputable def pk1420 : Packet EdenMoment.prices 1420 Bundle0177.v4 :=
  witness% EdenMoment.prices 1420 Zone177.valid4 Bundle0177.v4
private theorem check1420 : test 1420 Bundle0177.v4 (EdenMoment.prices 1420) pk1420.result = true := by decide +kernel
theorem ok1420 : Done EdenMoment.prices 1420 := ⟨Bundle0177.v4,pk1420,check1420⟩

private noncomputable def pk1421 : Packet EdenMoment.prices 1421 Bundle0177.v5 :=
  witness% EdenMoment.prices 1421 Zone177.valid5 Bundle0177.v5
private theorem check1421 : test 1421 Bundle0177.v5 (EdenMoment.prices 1421) pk1421.result = true := by decide +kernel
theorem ok1421 : Done EdenMoment.prices 1421 := ⟨Bundle0177.v5,pk1421,check1421⟩

private noncomputable def pk1422 : Packet EdenMoment.prices 1422 Bundle0177.v6 :=
  witness% EdenMoment.prices 1422 Zone177.valid6 Bundle0177.v6
private theorem check1422 : test 1422 Bundle0177.v6 (EdenMoment.prices 1422) pk1422.result = true := by decide +kernel
theorem ok1422 : Done EdenMoment.prices 1422 := ⟨Bundle0177.v6,pk1422,check1422⟩

private noncomputable def pk1423 : Packet EdenMoment.prices 1423 Bundle0177.v7 :=
  witness% EdenMoment.prices 1423 Zone177.valid7 Bundle0177.v7
private theorem check1423 : test 1423 Bundle0177.v7 (EdenMoment.prices 1423) pk1423.result = true := by decide +kernel
theorem ok1423 : Done EdenMoment.prices 1423 := ⟨Bundle0177.v7,pk1423,check1423⟩
theorem ready : Complete prices 1420 1424 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1420) (EdenMoment.single ok1421)) (EdenMoment.merge (EdenMoment.single ok1422) (EdenMoment.single ok1423)))
end TiltSeg0355
#print axioms TiltSeg0355.ready
