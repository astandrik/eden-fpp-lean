import TiltDB
import TiltImport
import Zone0571
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1143

private noncomputable def pk4572 : Packet EdenMoment.prices 4572 Bundle0571.v4 :=
  witness% EdenMoment.prices 4572 Zone571.valid4 Bundle0571.v4
private theorem check4572 : test 4572 Bundle0571.v4 (EdenMoment.prices 4572) pk4572.result = true := by decide +kernel
theorem ok4572 : Done EdenMoment.prices 4572 := ⟨Bundle0571.v4,pk4572,check4572⟩

private noncomputable def pk4573 : Packet EdenMoment.prices 4573 Bundle0571.v5 :=
  witness% EdenMoment.prices 4573 Zone571.valid5 Bundle0571.v5
private theorem check4573 : test 4573 Bundle0571.v5 (EdenMoment.prices 4573) pk4573.result = true := by decide +kernel
theorem ok4573 : Done EdenMoment.prices 4573 := ⟨Bundle0571.v5,pk4573,check4573⟩

private noncomputable def pk4574 : Packet EdenMoment.prices 4574 Bundle0571.v6 :=
  witness% EdenMoment.prices 4574 Zone571.valid6 Bundle0571.v6
private theorem check4574 : test 4574 Bundle0571.v6 (EdenMoment.prices 4574) pk4574.result = true := by decide +kernel
theorem ok4574 : Done EdenMoment.prices 4574 := ⟨Bundle0571.v6,pk4574,check4574⟩

private noncomputable def pk4575 : Packet EdenMoment.prices 4575 Bundle0571.v7 :=
  witness% EdenMoment.prices 4575 Zone571.valid7 Bundle0571.v7
private theorem check4575 : test 4575 Bundle0571.v7 (EdenMoment.prices 4575) pk4575.result = true := by decide +kernel
theorem ok4575 : Done EdenMoment.prices 4575 := ⟨Bundle0571.v7,pk4575,check4575⟩
theorem ready : Complete prices 4572 4576 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4572) (EdenMoment.single ok4573)) (EdenMoment.merge (EdenMoment.single ok4574) (EdenMoment.single ok4575)))
end TiltSeg1143
#print axioms TiltSeg1143.ready
