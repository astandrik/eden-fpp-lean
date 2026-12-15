import TiltDB
import TiltImport
import Zone0613
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1227

private noncomputable def pk4908 : Packet EdenMoment.prices 4908 Bundle0613.v4 :=
  witness% EdenMoment.prices 4908 Zone613.valid4 Bundle0613.v4
private theorem check4908 : test 4908 Bundle0613.v4 (EdenMoment.prices 4908) pk4908.result = true := by decide +kernel
theorem ok4908 : Done EdenMoment.prices 4908 := ⟨Bundle0613.v4,pk4908,check4908⟩

private noncomputable def pk4909 : Packet EdenMoment.prices 4909 Bundle0613.v5 :=
  witness% EdenMoment.prices 4909 Zone613.valid5 Bundle0613.v5
private theorem check4909 : test 4909 Bundle0613.v5 (EdenMoment.prices 4909) pk4909.result = true := by decide +kernel
theorem ok4909 : Done EdenMoment.prices 4909 := ⟨Bundle0613.v5,pk4909,check4909⟩

private noncomputable def pk4910 : Packet EdenMoment.prices 4910 Bundle0613.v6 :=
  witness% EdenMoment.prices 4910 Zone613.valid6 Bundle0613.v6
private theorem check4910 : test 4910 Bundle0613.v6 (EdenMoment.prices 4910) pk4910.result = true := by decide +kernel
theorem ok4910 : Done EdenMoment.prices 4910 := ⟨Bundle0613.v6,pk4910,check4910⟩

private noncomputable def pk4911 : Packet EdenMoment.prices 4911 Bundle0613.v7 :=
  witness% EdenMoment.prices 4911 Zone613.valid7 Bundle0613.v7
private theorem check4911 : test 4911 Bundle0613.v7 (EdenMoment.prices 4911) pk4911.result = true := by decide +kernel
theorem ok4911 : Done EdenMoment.prices 4911 := ⟨Bundle0613.v7,pk4911,check4911⟩
theorem ready : Complete prices 4908 4912 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4908) (EdenMoment.single ok4909)) (EdenMoment.merge (EdenMoment.single ok4910) (EdenMoment.single ok4911)))
end TiltSeg1227
#print axioms TiltSeg1227.ready
