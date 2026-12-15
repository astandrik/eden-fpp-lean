import TiltDB
import TiltImport
import Zone0113
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0227

private noncomputable def pk908 : Packet EdenMoment.prices 908 Bundle0113.v4 :=
  witness% EdenMoment.prices 908 Zone113.valid4 Bundle0113.v4
private theorem check908 : test 908 Bundle0113.v4 (EdenMoment.prices 908) pk908.result = true := by decide +kernel
theorem ok908 : Done EdenMoment.prices 908 := ⟨Bundle0113.v4,pk908,check908⟩

private noncomputable def pk909 : Packet EdenMoment.prices 909 Bundle0113.v5 :=
  witness% EdenMoment.prices 909 Zone113.valid5 Bundle0113.v5
private theorem check909 : test 909 Bundle0113.v5 (EdenMoment.prices 909) pk909.result = true := by decide +kernel
theorem ok909 : Done EdenMoment.prices 909 := ⟨Bundle0113.v5,pk909,check909⟩

private noncomputable def pk910 : Packet EdenMoment.prices 910 Bundle0113.v6 :=
  witness% EdenMoment.prices 910 Zone113.valid6 Bundle0113.v6
private theorem check910 : test 910 Bundle0113.v6 (EdenMoment.prices 910) pk910.result = true := by decide +kernel
theorem ok910 : Done EdenMoment.prices 910 := ⟨Bundle0113.v6,pk910,check910⟩

private noncomputable def pk911 : Packet EdenMoment.prices 911 Bundle0113.v7 :=
  witness% EdenMoment.prices 911 Zone113.valid7 Bundle0113.v7
private theorem check911 : test 911 Bundle0113.v7 (EdenMoment.prices 911) pk911.result = true := by decide +kernel
theorem ok911 : Done EdenMoment.prices 911 := ⟨Bundle0113.v7,pk911,check911⟩
theorem ready : Complete prices 908 912 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok908) (EdenMoment.single ok909)) (EdenMoment.merge (EdenMoment.single ok910) (EdenMoment.single ok911)))
end TiltSeg0227
#print axioms TiltSeg0227.ready
