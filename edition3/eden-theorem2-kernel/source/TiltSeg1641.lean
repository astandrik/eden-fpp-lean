import TiltDB
import TiltImport
import Zone0820
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1641

private noncomputable def pk6564 : Packet EdenMoment.prices 6564 Bundle0820.v4 :=
  witness% EdenMoment.prices 6564 Zone820.valid4 Bundle0820.v4
private theorem check6564 : test 6564 Bundle0820.v4 (EdenMoment.prices 6564) pk6564.result = true := by decide +kernel
theorem ok6564 : Done EdenMoment.prices 6564 := ⟨Bundle0820.v4,pk6564,check6564⟩

private noncomputable def pk6565 : Packet EdenMoment.prices 6565 Bundle0820.v5 :=
  witness% EdenMoment.prices 6565 Zone820.valid5 Bundle0820.v5
private theorem check6565 : test 6565 Bundle0820.v5 (EdenMoment.prices 6565) pk6565.result = true := by decide +kernel
theorem ok6565 : Done EdenMoment.prices 6565 := ⟨Bundle0820.v5,pk6565,check6565⟩

private noncomputable def pk6566 : Packet EdenMoment.prices 6566 Bundle0820.v6 :=
  witness% EdenMoment.prices 6566 Zone820.valid6 Bundle0820.v6
private theorem check6566 : test 6566 Bundle0820.v6 (EdenMoment.prices 6566) pk6566.result = true := by decide +kernel
theorem ok6566 : Done EdenMoment.prices 6566 := ⟨Bundle0820.v6,pk6566,check6566⟩
theorem ready : Complete prices 6564 6567 := (EdenMoment.merge (EdenMoment.single ok6564) (EdenMoment.merge (EdenMoment.single ok6565) (EdenMoment.single ok6566)))
end TiltSeg1641
#print axioms TiltSeg1641.ready
