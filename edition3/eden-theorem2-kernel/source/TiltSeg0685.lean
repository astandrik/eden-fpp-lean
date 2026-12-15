import TiltDB
import TiltImport
import Zone0342
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0685

private noncomputable def pk2740 : Packet EdenMoment.prices 2740 Bundle0342.v4 :=
  witness% EdenMoment.prices 2740 Zone342.valid4 Bundle0342.v4
private theorem check2740 : test 2740 Bundle0342.v4 (EdenMoment.prices 2740) pk2740.result = true := by decide +kernel
theorem ok2740 : Done EdenMoment.prices 2740 := ⟨Bundle0342.v4,pk2740,check2740⟩

private noncomputable def pk2741 : Packet EdenMoment.prices 2741 Bundle0342.v5 :=
  witness% EdenMoment.prices 2741 Zone342.valid5 Bundle0342.v5
private theorem check2741 : test 2741 Bundle0342.v5 (EdenMoment.prices 2741) pk2741.result = true := by decide +kernel
theorem ok2741 : Done EdenMoment.prices 2741 := ⟨Bundle0342.v5,pk2741,check2741⟩

private noncomputable def pk2742 : Packet EdenMoment.prices 2742 Bundle0342.v6 :=
  witness% EdenMoment.prices 2742 Zone342.valid6 Bundle0342.v6
private theorem check2742 : test 2742 Bundle0342.v6 (EdenMoment.prices 2742) pk2742.result = true := by decide +kernel
theorem ok2742 : Done EdenMoment.prices 2742 := ⟨Bundle0342.v6,pk2742,check2742⟩

private noncomputable def pk2743 : Packet EdenMoment.prices 2743 Bundle0342.v7 :=
  witness% EdenMoment.prices 2743 Zone342.valid7 Bundle0342.v7
private theorem check2743 : test 2743 Bundle0342.v7 (EdenMoment.prices 2743) pk2743.result = true := by decide +kernel
theorem ok2743 : Done EdenMoment.prices 2743 := ⟨Bundle0342.v7,pk2743,check2743⟩
theorem ready : Complete prices 2740 2744 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2740) (EdenMoment.single ok2741)) (EdenMoment.merge (EdenMoment.single ok2742) (EdenMoment.single ok2743)))
end TiltSeg0685
#print axioms TiltSeg0685.ready
