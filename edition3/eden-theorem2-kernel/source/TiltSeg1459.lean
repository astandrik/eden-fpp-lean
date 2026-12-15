import TiltDB
import TiltImport
import Zone0729
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1459

private noncomputable def pk5836 : Packet EdenMoment.prices 5836 Bundle0729.v4 :=
  witness% EdenMoment.prices 5836 Zone729.valid4 Bundle0729.v4
private theorem check5836 : test 5836 Bundle0729.v4 (EdenMoment.prices 5836) pk5836.result = true := by decide +kernel
theorem ok5836 : Done EdenMoment.prices 5836 := ⟨Bundle0729.v4,pk5836,check5836⟩

private noncomputable def pk5837 : Packet EdenMoment.prices 5837 Bundle0729.v5 :=
  witness% EdenMoment.prices 5837 Zone729.valid5 Bundle0729.v5
private theorem check5837 : test 5837 Bundle0729.v5 (EdenMoment.prices 5837) pk5837.result = true := by decide +kernel
theorem ok5837 : Done EdenMoment.prices 5837 := ⟨Bundle0729.v5,pk5837,check5837⟩

private noncomputable def pk5838 : Packet EdenMoment.prices 5838 Bundle0729.v6 :=
  witness% EdenMoment.prices 5838 Zone729.valid6 Bundle0729.v6
private theorem check5838 : test 5838 Bundle0729.v6 (EdenMoment.prices 5838) pk5838.result = true := by decide +kernel
theorem ok5838 : Done EdenMoment.prices 5838 := ⟨Bundle0729.v6,pk5838,check5838⟩

private noncomputable def pk5839 : Packet EdenMoment.prices 5839 Bundle0729.v7 :=
  witness% EdenMoment.prices 5839 Zone729.valid7 Bundle0729.v7
private theorem check5839 : test 5839 Bundle0729.v7 (EdenMoment.prices 5839) pk5839.result = true := by decide +kernel
theorem ok5839 : Done EdenMoment.prices 5839 := ⟨Bundle0729.v7,pk5839,check5839⟩
theorem ready : Complete prices 5836 5840 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5836) (EdenMoment.single ok5837)) (EdenMoment.merge (EdenMoment.single ok5838) (EdenMoment.single ok5839)))
end TiltSeg1459
#print axioms TiltSeg1459.ready
