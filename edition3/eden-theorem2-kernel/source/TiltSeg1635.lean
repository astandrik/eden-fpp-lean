import TiltDB
import TiltImport
import Zone0817
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1635

private noncomputable def pk6540 : Packet EdenMoment.prices 6540 Bundle0817.v4 :=
  witness% EdenMoment.prices 6540 Zone817.valid4 Bundle0817.v4
private theorem check6540 : test 6540 Bundle0817.v4 (EdenMoment.prices 6540) pk6540.result = true := by decide +kernel
theorem ok6540 : Done EdenMoment.prices 6540 := ⟨Bundle0817.v4,pk6540,check6540⟩

private noncomputable def pk6541 : Packet EdenMoment.prices 6541 Bundle0817.v5 :=
  witness% EdenMoment.prices 6541 Zone817.valid5 Bundle0817.v5
private theorem check6541 : test 6541 Bundle0817.v5 (EdenMoment.prices 6541) pk6541.result = true := by decide +kernel
theorem ok6541 : Done EdenMoment.prices 6541 := ⟨Bundle0817.v5,pk6541,check6541⟩

private noncomputable def pk6542 : Packet EdenMoment.prices 6542 Bundle0817.v6 :=
  witness% EdenMoment.prices 6542 Zone817.valid6 Bundle0817.v6
private theorem check6542 : test 6542 Bundle0817.v6 (EdenMoment.prices 6542) pk6542.result = true := by decide +kernel
theorem ok6542 : Done EdenMoment.prices 6542 := ⟨Bundle0817.v6,pk6542,check6542⟩

private noncomputable def pk6543 : Packet EdenMoment.prices 6543 Bundle0817.v7 :=
  witness% EdenMoment.prices 6543 Zone817.valid7 Bundle0817.v7
private theorem check6543 : test 6543 Bundle0817.v7 (EdenMoment.prices 6543) pk6543.result = true := by decide +kernel
theorem ok6543 : Done EdenMoment.prices 6543 := ⟨Bundle0817.v7,pk6543,check6543⟩
theorem ready : Complete prices 6540 6544 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6540) (EdenMoment.single ok6541)) (EdenMoment.merge (EdenMoment.single ok6542) (EdenMoment.single ok6543)))
end TiltSeg1635
#print axioms TiltSeg1635.ready
