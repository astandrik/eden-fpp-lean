import TiltDB
import TiltImport
import Zone0217
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0435

private noncomputable def pk1740 : Packet EdenMoment.prices 1740 Bundle0217.v4 :=
  witness% EdenMoment.prices 1740 Zone217.valid4 Bundle0217.v4
private theorem check1740 : test 1740 Bundle0217.v4 (EdenMoment.prices 1740) pk1740.result = true := by decide +kernel
theorem ok1740 : Done EdenMoment.prices 1740 := ⟨Bundle0217.v4,pk1740,check1740⟩

private noncomputable def pk1741 : Packet EdenMoment.prices 1741 Bundle0217.v5 :=
  witness% EdenMoment.prices 1741 Zone217.valid5 Bundle0217.v5
private theorem check1741 : test 1741 Bundle0217.v5 (EdenMoment.prices 1741) pk1741.result = true := by decide +kernel
theorem ok1741 : Done EdenMoment.prices 1741 := ⟨Bundle0217.v5,pk1741,check1741⟩

private noncomputable def pk1742 : Packet EdenMoment.prices 1742 Bundle0217.v6 :=
  witness% EdenMoment.prices 1742 Zone217.valid6 Bundle0217.v6
private theorem check1742 : test 1742 Bundle0217.v6 (EdenMoment.prices 1742) pk1742.result = true := by decide +kernel
theorem ok1742 : Done EdenMoment.prices 1742 := ⟨Bundle0217.v6,pk1742,check1742⟩

private noncomputable def pk1743 : Packet EdenMoment.prices 1743 Bundle0217.v7 :=
  witness% EdenMoment.prices 1743 Zone217.valid7 Bundle0217.v7
private theorem check1743 : test 1743 Bundle0217.v7 (EdenMoment.prices 1743) pk1743.result = true := by decide +kernel
theorem ok1743 : Done EdenMoment.prices 1743 := ⟨Bundle0217.v7,pk1743,check1743⟩
theorem ready : Complete prices 1740 1744 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1740) (EdenMoment.single ok1741)) (EdenMoment.merge (EdenMoment.single ok1742) (EdenMoment.single ok1743)))
end TiltSeg0435
#print axioms TiltSeg0435.ready
