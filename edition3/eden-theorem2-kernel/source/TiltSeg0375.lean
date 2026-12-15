import TiltDB
import TiltImport
import Zone0187
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0375

private noncomputable def pk1500 : Packet EdenMoment.prices 1500 Bundle0187.v4 :=
  witness% EdenMoment.prices 1500 Zone187.valid4 Bundle0187.v4
private theorem check1500 : test 1500 Bundle0187.v4 (EdenMoment.prices 1500) pk1500.result = true := by decide +kernel
theorem ok1500 : Done EdenMoment.prices 1500 := ⟨Bundle0187.v4,pk1500,check1500⟩

private noncomputable def pk1501 : Packet EdenMoment.prices 1501 Bundle0187.v5 :=
  witness% EdenMoment.prices 1501 Zone187.valid5 Bundle0187.v5
private theorem check1501 : test 1501 Bundle0187.v5 (EdenMoment.prices 1501) pk1501.result = true := by decide +kernel
theorem ok1501 : Done EdenMoment.prices 1501 := ⟨Bundle0187.v5,pk1501,check1501⟩

private noncomputable def pk1502 : Packet EdenMoment.prices 1502 Bundle0187.v6 :=
  witness% EdenMoment.prices 1502 Zone187.valid6 Bundle0187.v6
private theorem check1502 : test 1502 Bundle0187.v6 (EdenMoment.prices 1502) pk1502.result = true := by decide +kernel
theorem ok1502 : Done EdenMoment.prices 1502 := ⟨Bundle0187.v6,pk1502,check1502⟩

private noncomputable def pk1503 : Packet EdenMoment.prices 1503 Bundle0187.v7 :=
  witness% EdenMoment.prices 1503 Zone187.valid7 Bundle0187.v7
private theorem check1503 : test 1503 Bundle0187.v7 (EdenMoment.prices 1503) pk1503.result = true := by decide +kernel
theorem ok1503 : Done EdenMoment.prices 1503 := ⟨Bundle0187.v7,pk1503,check1503⟩
theorem ready : Complete prices 1500 1504 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1500) (EdenMoment.single ok1501)) (EdenMoment.merge (EdenMoment.single ok1502) (EdenMoment.single ok1503)))
end TiltSeg0375
#print axioms TiltSeg0375.ready
