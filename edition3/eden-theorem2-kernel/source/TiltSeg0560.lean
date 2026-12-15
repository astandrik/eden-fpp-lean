import TiltDB
import TiltImport
import Zone0280
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0560

private noncomputable def pk2240 : Packet EdenMoment.prices 2240 Bundle0280.v0 :=
  witness% EdenMoment.prices 2240 Zone280.valid0 Bundle0280.v0
private theorem check2240 : test 2240 Bundle0280.v0 (EdenMoment.prices 2240) pk2240.result = true := by decide +kernel
theorem ok2240 : Done EdenMoment.prices 2240 := ⟨Bundle0280.v0,pk2240,check2240⟩

private noncomputable def pk2241 : Packet EdenMoment.prices 2241 Bundle0280.v1 :=
  witness% EdenMoment.prices 2241 Zone280.valid1 Bundle0280.v1
private theorem check2241 : test 2241 Bundle0280.v1 (EdenMoment.prices 2241) pk2241.result = true := by decide +kernel
theorem ok2241 : Done EdenMoment.prices 2241 := ⟨Bundle0280.v1,pk2241,check2241⟩

private noncomputable def pk2242 : Packet EdenMoment.prices 2242 Bundle0280.v2 :=
  witness% EdenMoment.prices 2242 Zone280.valid2 Bundle0280.v2
private theorem check2242 : test 2242 Bundle0280.v2 (EdenMoment.prices 2242) pk2242.result = true := by decide +kernel
theorem ok2242 : Done EdenMoment.prices 2242 := ⟨Bundle0280.v2,pk2242,check2242⟩

private noncomputable def pk2243 : Packet EdenMoment.prices 2243 Bundle0280.v3 :=
  witness% EdenMoment.prices 2243 Zone280.valid3 Bundle0280.v3
private theorem check2243 : test 2243 Bundle0280.v3 (EdenMoment.prices 2243) pk2243.result = true := by decide +kernel
theorem ok2243 : Done EdenMoment.prices 2243 := ⟨Bundle0280.v3,pk2243,check2243⟩
theorem ready : Complete prices 2240 2244 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2240) (EdenMoment.single ok2241)) (EdenMoment.merge (EdenMoment.single ok2242) (EdenMoment.single ok2243)))
end TiltSeg0560
#print axioms TiltSeg0560.ready
