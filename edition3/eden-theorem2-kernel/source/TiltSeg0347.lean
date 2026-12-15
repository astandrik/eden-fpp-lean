import TiltDB
import TiltImport
import Zone0173
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0347

private noncomputable def pk1388 : Packet EdenMoment.prices 1388 Bundle0173.v4 :=
  witness% EdenMoment.prices 1388 Zone173.valid4 Bundle0173.v4
private theorem check1388 : test 1388 Bundle0173.v4 (EdenMoment.prices 1388) pk1388.result = true := by decide +kernel
theorem ok1388 : Done EdenMoment.prices 1388 := ⟨Bundle0173.v4,pk1388,check1388⟩

private noncomputable def pk1389 : Packet EdenMoment.prices 1389 Bundle0173.v5 :=
  witness% EdenMoment.prices 1389 Zone173.valid5 Bundle0173.v5
private theorem check1389 : test 1389 Bundle0173.v5 (EdenMoment.prices 1389) pk1389.result = true := by decide +kernel
theorem ok1389 : Done EdenMoment.prices 1389 := ⟨Bundle0173.v5,pk1389,check1389⟩

private noncomputable def pk1390 : Packet EdenMoment.prices 1390 Bundle0173.v6 :=
  witness% EdenMoment.prices 1390 Zone173.valid6 Bundle0173.v6
private theorem check1390 : test 1390 Bundle0173.v6 (EdenMoment.prices 1390) pk1390.result = true := by decide +kernel
theorem ok1390 : Done EdenMoment.prices 1390 := ⟨Bundle0173.v6,pk1390,check1390⟩

private noncomputable def pk1391 : Packet EdenMoment.prices 1391 Bundle0173.v7 :=
  witness% EdenMoment.prices 1391 Zone173.valid7 Bundle0173.v7
private theorem check1391 : test 1391 Bundle0173.v7 (EdenMoment.prices 1391) pk1391.result = true := by decide +kernel
theorem ok1391 : Done EdenMoment.prices 1391 := ⟨Bundle0173.v7,pk1391,check1391⟩
theorem ready : Complete prices 1388 1392 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1388) (EdenMoment.single ok1389)) (EdenMoment.merge (EdenMoment.single ok1390) (EdenMoment.single ok1391)))
end TiltSeg0347
#print axioms TiltSeg0347.ready
