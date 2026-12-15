import TiltDB
import TiltImport
import Zone0092
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0185

private noncomputable def pk740 : Packet EdenMoment.prices 740 Bundle0092.v4 :=
  witness% EdenMoment.prices 740 Zone92.valid4 Bundle0092.v4
private theorem check740 : test 740 Bundle0092.v4 (EdenMoment.prices 740) pk740.result = true := by decide +kernel
theorem ok740 : Done EdenMoment.prices 740 := ⟨Bundle0092.v4,pk740,check740⟩

private noncomputable def pk741 : Packet EdenMoment.prices 741 Bundle0092.v5 :=
  witness% EdenMoment.prices 741 Zone92.valid5 Bundle0092.v5
private theorem check741 : test 741 Bundle0092.v5 (EdenMoment.prices 741) pk741.result = true := by decide +kernel
theorem ok741 : Done EdenMoment.prices 741 := ⟨Bundle0092.v5,pk741,check741⟩

private noncomputable def pk742 : Packet EdenMoment.prices 742 Bundle0092.v6 :=
  witness% EdenMoment.prices 742 Zone92.valid6 Bundle0092.v6
private theorem check742 : test 742 Bundle0092.v6 (EdenMoment.prices 742) pk742.result = true := by decide +kernel
theorem ok742 : Done EdenMoment.prices 742 := ⟨Bundle0092.v6,pk742,check742⟩

private noncomputable def pk743 : Packet EdenMoment.prices 743 Bundle0092.v7 :=
  witness% EdenMoment.prices 743 Zone92.valid7 Bundle0092.v7
private theorem check743 : test 743 Bundle0092.v7 (EdenMoment.prices 743) pk743.result = true := by decide +kernel
theorem ok743 : Done EdenMoment.prices 743 := ⟨Bundle0092.v7,pk743,check743⟩
theorem ready : Complete prices 740 744 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok740) (EdenMoment.single ok741)) (EdenMoment.merge (EdenMoment.single ok742) (EdenMoment.single ok743)))
end TiltSeg0185
#print axioms TiltSeg0185.ready
