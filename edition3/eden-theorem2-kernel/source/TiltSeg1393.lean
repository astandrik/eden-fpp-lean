import TiltDB
import TiltImport
import Zone0696
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1393

private noncomputable def pk5572 : Packet EdenMoment.prices 5572 Bundle0696.v4 :=
  witness% EdenMoment.prices 5572 Zone696.valid4 Bundle0696.v4
private theorem check5572 : test 5572 Bundle0696.v4 (EdenMoment.prices 5572) pk5572.result = true := by decide +kernel
theorem ok5572 : Done EdenMoment.prices 5572 := ⟨Bundle0696.v4,pk5572,check5572⟩

private noncomputable def pk5573 : Packet EdenMoment.prices 5573 Bundle0696.v5 :=
  witness% EdenMoment.prices 5573 Zone696.valid5 Bundle0696.v5
private theorem check5573 : test 5573 Bundle0696.v5 (EdenMoment.prices 5573) pk5573.result = true := by decide +kernel
theorem ok5573 : Done EdenMoment.prices 5573 := ⟨Bundle0696.v5,pk5573,check5573⟩

private noncomputable def pk5574 : Packet EdenMoment.prices 5574 Bundle0696.v6 :=
  witness% EdenMoment.prices 5574 Zone696.valid6 Bundle0696.v6
private theorem check5574 : test 5574 Bundle0696.v6 (EdenMoment.prices 5574) pk5574.result = true := by decide +kernel
theorem ok5574 : Done EdenMoment.prices 5574 := ⟨Bundle0696.v6,pk5574,check5574⟩

private noncomputable def pk5575 : Packet EdenMoment.prices 5575 Bundle0696.v7 :=
  witness% EdenMoment.prices 5575 Zone696.valid7 Bundle0696.v7
private theorem check5575 : test 5575 Bundle0696.v7 (EdenMoment.prices 5575) pk5575.result = true := by decide +kernel
theorem ok5575 : Done EdenMoment.prices 5575 := ⟨Bundle0696.v7,pk5575,check5575⟩
theorem ready : Complete prices 5572 5576 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5572) (EdenMoment.single ok5573)) (EdenMoment.merge (EdenMoment.single ok5574) (EdenMoment.single ok5575)))
end TiltSeg1393
#print axioms TiltSeg1393.ready
