import TiltDB
import TiltImport
import Zone0516
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1033

private noncomputable def pk4132 : Packet EdenMoment.prices 4132 Bundle0516.v4 :=
  witness% EdenMoment.prices 4132 Zone516.valid4 Bundle0516.v4
private theorem check4132 : test 4132 Bundle0516.v4 (EdenMoment.prices 4132) pk4132.result = true := by decide +kernel
theorem ok4132 : Done EdenMoment.prices 4132 := ⟨Bundle0516.v4,pk4132,check4132⟩

private noncomputable def pk4133 : Packet EdenMoment.prices 4133 Bundle0516.v5 :=
  witness% EdenMoment.prices 4133 Zone516.valid5 Bundle0516.v5
private theorem check4133 : test 4133 Bundle0516.v5 (EdenMoment.prices 4133) pk4133.result = true := by decide +kernel
theorem ok4133 : Done EdenMoment.prices 4133 := ⟨Bundle0516.v5,pk4133,check4133⟩

private noncomputable def pk4134 : Packet EdenMoment.prices 4134 Bundle0516.v6 :=
  witness% EdenMoment.prices 4134 Zone516.valid6 Bundle0516.v6
private theorem check4134 : test 4134 Bundle0516.v6 (EdenMoment.prices 4134) pk4134.result = true := by decide +kernel
theorem ok4134 : Done EdenMoment.prices 4134 := ⟨Bundle0516.v6,pk4134,check4134⟩

private noncomputable def pk4135 : Packet EdenMoment.prices 4135 Bundle0516.v7 :=
  witness% EdenMoment.prices 4135 Zone516.valid7 Bundle0516.v7
private theorem check4135 : test 4135 Bundle0516.v7 (EdenMoment.prices 4135) pk4135.result = true := by decide +kernel
theorem ok4135 : Done EdenMoment.prices 4135 := ⟨Bundle0516.v7,pk4135,check4135⟩
theorem ready : Complete prices 4132 4136 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4132) (EdenMoment.single ok4133)) (EdenMoment.merge (EdenMoment.single ok4134) (EdenMoment.single ok4135)))
end TiltSeg1033
#print axioms TiltSeg1033.ready
