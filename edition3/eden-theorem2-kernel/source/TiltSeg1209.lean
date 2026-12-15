import TiltDB
import TiltImport
import Zone0604
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1209

private noncomputable def pk4836 : Packet EdenMoment.prices 4836 Bundle0604.v4 :=
  witness% EdenMoment.prices 4836 Zone604.valid4 Bundle0604.v4
private theorem check4836 : test 4836 Bundle0604.v4 (EdenMoment.prices 4836) pk4836.result = true := by decide +kernel
theorem ok4836 : Done EdenMoment.prices 4836 := ⟨Bundle0604.v4,pk4836,check4836⟩

private noncomputable def pk4837 : Packet EdenMoment.prices 4837 Bundle0604.v5 :=
  witness% EdenMoment.prices 4837 Zone604.valid5 Bundle0604.v5
private theorem check4837 : test 4837 Bundle0604.v5 (EdenMoment.prices 4837) pk4837.result = true := by decide +kernel
theorem ok4837 : Done EdenMoment.prices 4837 := ⟨Bundle0604.v5,pk4837,check4837⟩

private noncomputable def pk4838 : Packet EdenMoment.prices 4838 Bundle0604.v6 :=
  witness% EdenMoment.prices 4838 Zone604.valid6 Bundle0604.v6
private theorem check4838 : test 4838 Bundle0604.v6 (EdenMoment.prices 4838) pk4838.result = true := by decide +kernel
theorem ok4838 : Done EdenMoment.prices 4838 := ⟨Bundle0604.v6,pk4838,check4838⟩

private noncomputable def pk4839 : Packet EdenMoment.prices 4839 Bundle0604.v7 :=
  witness% EdenMoment.prices 4839 Zone604.valid7 Bundle0604.v7
private theorem check4839 : test 4839 Bundle0604.v7 (EdenMoment.prices 4839) pk4839.result = true := by decide +kernel
theorem ok4839 : Done EdenMoment.prices 4839 := ⟨Bundle0604.v7,pk4839,check4839⟩
theorem ready : Complete prices 4836 4840 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4836) (EdenMoment.single ok4837)) (EdenMoment.merge (EdenMoment.single ok4838) (EdenMoment.single ok4839)))
end TiltSeg1209
#print axioms TiltSeg1209.ready
