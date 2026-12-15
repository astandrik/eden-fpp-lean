import TiltDB
import TiltImport
import Zone0280
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0561

private noncomputable def pk2244 : Packet EdenMoment.prices 2244 Bundle0280.v4 :=
  witness% EdenMoment.prices 2244 Zone280.valid4 Bundle0280.v4
private theorem check2244 : test 2244 Bundle0280.v4 (EdenMoment.prices 2244) pk2244.result = true := by decide +kernel
theorem ok2244 : Done EdenMoment.prices 2244 := ⟨Bundle0280.v4,pk2244,check2244⟩

private noncomputable def pk2245 : Packet EdenMoment.prices 2245 Bundle0280.v5 :=
  witness% EdenMoment.prices 2245 Zone280.valid5 Bundle0280.v5
private theorem check2245 : test 2245 Bundle0280.v5 (EdenMoment.prices 2245) pk2245.result = true := by decide +kernel
theorem ok2245 : Done EdenMoment.prices 2245 := ⟨Bundle0280.v5,pk2245,check2245⟩

private noncomputable def pk2246 : Packet EdenMoment.prices 2246 Bundle0280.v6 :=
  witness% EdenMoment.prices 2246 Zone280.valid6 Bundle0280.v6
private theorem check2246 : test 2246 Bundle0280.v6 (EdenMoment.prices 2246) pk2246.result = true := by decide +kernel
theorem ok2246 : Done EdenMoment.prices 2246 := ⟨Bundle0280.v6,pk2246,check2246⟩

private noncomputable def pk2247 : Packet EdenMoment.prices 2247 Bundle0280.v7 :=
  witness% EdenMoment.prices 2247 Zone280.valid7 Bundle0280.v7
private theorem check2247 : test 2247 Bundle0280.v7 (EdenMoment.prices 2247) pk2247.result = true := by decide +kernel
theorem ok2247 : Done EdenMoment.prices 2247 := ⟨Bundle0280.v7,pk2247,check2247⟩
theorem ready : Complete prices 2244 2248 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2244) (EdenMoment.single ok2245)) (EdenMoment.merge (EdenMoment.single ok2246) (EdenMoment.single ok2247)))
end TiltSeg0561
#print axioms TiltSeg0561.ready
