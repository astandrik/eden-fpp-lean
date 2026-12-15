import TiltDB
import TiltImport
import Zone0104
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0209

private noncomputable def pk836 : Packet EdenMoment.prices 836 Bundle0104.v4 :=
  witness% EdenMoment.prices 836 Zone104.valid4 Bundle0104.v4
private theorem check836 : test 836 Bundle0104.v4 (EdenMoment.prices 836) pk836.result = true := by decide +kernel
theorem ok836 : Done EdenMoment.prices 836 := ⟨Bundle0104.v4,pk836,check836⟩

private noncomputable def pk837 : Packet EdenMoment.prices 837 Bundle0104.v5 :=
  witness% EdenMoment.prices 837 Zone104.valid5 Bundle0104.v5
private theorem check837 : test 837 Bundle0104.v5 (EdenMoment.prices 837) pk837.result = true := by decide +kernel
theorem ok837 : Done EdenMoment.prices 837 := ⟨Bundle0104.v5,pk837,check837⟩

private noncomputable def pk838 : Packet EdenMoment.prices 838 Bundle0104.v6 :=
  witness% EdenMoment.prices 838 Zone104.valid6 Bundle0104.v6
private theorem check838 : test 838 Bundle0104.v6 (EdenMoment.prices 838) pk838.result = true := by decide +kernel
theorem ok838 : Done EdenMoment.prices 838 := ⟨Bundle0104.v6,pk838,check838⟩

private noncomputable def pk839 : Packet EdenMoment.prices 839 Bundle0104.v7 :=
  witness% EdenMoment.prices 839 Zone104.valid7 Bundle0104.v7
private theorem check839 : test 839 Bundle0104.v7 (EdenMoment.prices 839) pk839.result = true := by decide +kernel
theorem ok839 : Done EdenMoment.prices 839 := ⟨Bundle0104.v7,pk839,check839⟩
theorem ready : Complete prices 836 840 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok836) (EdenMoment.single ok837)) (EdenMoment.merge (EdenMoment.single ok838) (EdenMoment.single ok839)))
end TiltSeg0209
#print axioms TiltSeg0209.ready
