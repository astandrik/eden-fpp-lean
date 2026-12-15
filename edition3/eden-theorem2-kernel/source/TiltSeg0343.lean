import TiltDB
import TiltImport
import Zone0171
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0343

private noncomputable def pk1372 : Packet EdenMoment.prices 1372 Bundle0171.v4 :=
  witness% EdenMoment.prices 1372 Zone171.valid4 Bundle0171.v4
private theorem check1372 : test 1372 Bundle0171.v4 (EdenMoment.prices 1372) pk1372.result = true := by decide +kernel
theorem ok1372 : Done EdenMoment.prices 1372 := ⟨Bundle0171.v4,pk1372,check1372⟩

private noncomputable def pk1373 : Packet EdenMoment.prices 1373 Bundle0171.v5 :=
  witness% EdenMoment.prices 1373 Zone171.valid5 Bundle0171.v5
private theorem check1373 : test 1373 Bundle0171.v5 (EdenMoment.prices 1373) pk1373.result = true := by decide +kernel
theorem ok1373 : Done EdenMoment.prices 1373 := ⟨Bundle0171.v5,pk1373,check1373⟩

private noncomputable def pk1374 : Packet EdenMoment.prices 1374 Bundle0171.v6 :=
  witness% EdenMoment.prices 1374 Zone171.valid6 Bundle0171.v6
private theorem check1374 : test 1374 Bundle0171.v6 (EdenMoment.prices 1374) pk1374.result = true := by decide +kernel
theorem ok1374 : Done EdenMoment.prices 1374 := ⟨Bundle0171.v6,pk1374,check1374⟩

private noncomputable def pk1375 : Packet EdenMoment.prices 1375 Bundle0171.v7 :=
  witness% EdenMoment.prices 1375 Zone171.valid7 Bundle0171.v7
private theorem check1375 : test 1375 Bundle0171.v7 (EdenMoment.prices 1375) pk1375.result = true := by decide +kernel
theorem ok1375 : Done EdenMoment.prices 1375 := ⟨Bundle0171.v7,pk1375,check1375⟩
theorem ready : Complete prices 1372 1376 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1372) (EdenMoment.single ok1373)) (EdenMoment.merge (EdenMoment.single ok1374) (EdenMoment.single ok1375)))
end TiltSeg0343
#print axioms TiltSeg0343.ready
