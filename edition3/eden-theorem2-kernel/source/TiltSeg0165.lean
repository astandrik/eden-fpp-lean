import TiltDB
import TiltImport
import Zone0082
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0165

private noncomputable def pk660 : Packet EdenMoment.prices 660 Bundle0082.v4 :=
  witness% EdenMoment.prices 660 Zone82.valid4 Bundle0082.v4
private theorem check660 : test 660 Bundle0082.v4 (EdenMoment.prices 660) pk660.result = true := by decide +kernel
theorem ok660 : Done EdenMoment.prices 660 := ⟨Bundle0082.v4,pk660,check660⟩

private noncomputable def pk661 : Packet EdenMoment.prices 661 Bundle0082.v5 :=
  witness% EdenMoment.prices 661 Zone82.valid5 Bundle0082.v5
private theorem check661 : test 661 Bundle0082.v5 (EdenMoment.prices 661) pk661.result = true := by decide +kernel
theorem ok661 : Done EdenMoment.prices 661 := ⟨Bundle0082.v5,pk661,check661⟩

private noncomputable def pk662 : Packet EdenMoment.prices 662 Bundle0082.v6 :=
  witness% EdenMoment.prices 662 Zone82.valid6 Bundle0082.v6
private theorem check662 : test 662 Bundle0082.v6 (EdenMoment.prices 662) pk662.result = true := by decide +kernel
theorem ok662 : Done EdenMoment.prices 662 := ⟨Bundle0082.v6,pk662,check662⟩

private noncomputable def pk663 : Packet EdenMoment.prices 663 Bundle0082.v7 :=
  witness% EdenMoment.prices 663 Zone82.valid7 Bundle0082.v7
private theorem check663 : test 663 Bundle0082.v7 (EdenMoment.prices 663) pk663.result = true := by decide +kernel
theorem ok663 : Done EdenMoment.prices 663 := ⟨Bundle0082.v7,pk663,check663⟩
theorem ready : Complete prices 660 664 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok660) (EdenMoment.single ok661)) (EdenMoment.merge (EdenMoment.single ok662) (EdenMoment.single ok663)))
end TiltSeg0165
#print axioms TiltSeg0165.ready
