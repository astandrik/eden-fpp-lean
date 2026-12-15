import TiltDB
import TiltImport
import Zone0195
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0391

private noncomputable def pk1564 : Packet EdenMoment.prices 1564 Bundle0195.v4 :=
  witness% EdenMoment.prices 1564 Zone195.valid4 Bundle0195.v4
private theorem check1564 : test 1564 Bundle0195.v4 (EdenMoment.prices 1564) pk1564.result = true := by decide +kernel
theorem ok1564 : Done EdenMoment.prices 1564 := ⟨Bundle0195.v4,pk1564,check1564⟩

private noncomputable def pk1565 : Packet EdenMoment.prices 1565 Bundle0195.v5 :=
  witness% EdenMoment.prices 1565 Zone195.valid5 Bundle0195.v5
private theorem check1565 : test 1565 Bundle0195.v5 (EdenMoment.prices 1565) pk1565.result = true := by decide +kernel
theorem ok1565 : Done EdenMoment.prices 1565 := ⟨Bundle0195.v5,pk1565,check1565⟩

private noncomputable def pk1566 : Packet EdenMoment.prices 1566 Bundle0195.v6 :=
  witness% EdenMoment.prices 1566 Zone195.valid6 Bundle0195.v6
private theorem check1566 : test 1566 Bundle0195.v6 (EdenMoment.prices 1566) pk1566.result = true := by decide +kernel
theorem ok1566 : Done EdenMoment.prices 1566 := ⟨Bundle0195.v6,pk1566,check1566⟩

private noncomputable def pk1567 : Packet EdenMoment.prices 1567 Bundle0195.v7 :=
  witness% EdenMoment.prices 1567 Zone195.valid7 Bundle0195.v7
private theorem check1567 : test 1567 Bundle0195.v7 (EdenMoment.prices 1567) pk1567.result = true := by decide +kernel
theorem ok1567 : Done EdenMoment.prices 1567 := ⟨Bundle0195.v7,pk1567,check1567⟩
theorem ready : Complete prices 1564 1568 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1564) (EdenMoment.single ok1565)) (EdenMoment.merge (EdenMoment.single ok1566) (EdenMoment.single ok1567)))
end TiltSeg0391
#print axioms TiltSeg0391.ready
