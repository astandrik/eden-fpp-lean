import TiltDB
import TiltImport
import Zone0592
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1185

private noncomputable def pk4740 : Packet EdenMoment.prices 4740 Bundle0592.v4 :=
  witness% EdenMoment.prices 4740 Zone592.valid4 Bundle0592.v4
private theorem check4740 : test 4740 Bundle0592.v4 (EdenMoment.prices 4740) pk4740.result = true := by decide +kernel
theorem ok4740 : Done EdenMoment.prices 4740 := ⟨Bundle0592.v4,pk4740,check4740⟩

private noncomputable def pk4741 : Packet EdenMoment.prices 4741 Bundle0592.v5 :=
  witness% EdenMoment.prices 4741 Zone592.valid5 Bundle0592.v5
private theorem check4741 : test 4741 Bundle0592.v5 (EdenMoment.prices 4741) pk4741.result = true := by decide +kernel
theorem ok4741 : Done EdenMoment.prices 4741 := ⟨Bundle0592.v5,pk4741,check4741⟩

private noncomputable def pk4742 : Packet EdenMoment.prices 4742 Bundle0592.v6 :=
  witness% EdenMoment.prices 4742 Zone592.valid6 Bundle0592.v6
private theorem check4742 : test 4742 Bundle0592.v6 (EdenMoment.prices 4742) pk4742.result = true := by decide +kernel
theorem ok4742 : Done EdenMoment.prices 4742 := ⟨Bundle0592.v6,pk4742,check4742⟩

private noncomputable def pk4743 : Packet EdenMoment.prices 4743 Bundle0592.v7 :=
  witness% EdenMoment.prices 4743 Zone592.valid7 Bundle0592.v7
private theorem check4743 : test 4743 Bundle0592.v7 (EdenMoment.prices 4743) pk4743.result = true := by decide +kernel
theorem ok4743 : Done EdenMoment.prices 4743 := ⟨Bundle0592.v7,pk4743,check4743⟩
theorem ready : Complete prices 4740 4744 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4740) (EdenMoment.single ok4741)) (EdenMoment.merge (EdenMoment.single ok4742) (EdenMoment.single ok4743)))
end TiltSeg1185
#print axioms TiltSeg1185.ready
