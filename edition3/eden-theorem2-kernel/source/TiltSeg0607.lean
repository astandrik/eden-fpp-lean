import TiltDB
import TiltImport
import Zone0303
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0607

private noncomputable def pk2428 : Packet EdenMoment.prices 2428 Bundle0303.v4 :=
  witness% EdenMoment.prices 2428 Zone303.valid4 Bundle0303.v4
private theorem check2428 : test 2428 Bundle0303.v4 (EdenMoment.prices 2428) pk2428.result = true := by decide +kernel
theorem ok2428 : Done EdenMoment.prices 2428 := ⟨Bundle0303.v4,pk2428,check2428⟩

private noncomputable def pk2429 : Packet EdenMoment.prices 2429 Bundle0303.v5 :=
  witness% EdenMoment.prices 2429 Zone303.valid5 Bundle0303.v5
private theorem check2429 : test 2429 Bundle0303.v5 (EdenMoment.prices 2429) pk2429.result = true := by decide +kernel
theorem ok2429 : Done EdenMoment.prices 2429 := ⟨Bundle0303.v5,pk2429,check2429⟩

private noncomputable def pk2430 : Packet EdenMoment.prices 2430 Bundle0303.v6 :=
  witness% EdenMoment.prices 2430 Zone303.valid6 Bundle0303.v6
private theorem check2430 : test 2430 Bundle0303.v6 (EdenMoment.prices 2430) pk2430.result = true := by decide +kernel
theorem ok2430 : Done EdenMoment.prices 2430 := ⟨Bundle0303.v6,pk2430,check2430⟩

private noncomputable def pk2431 : Packet EdenMoment.prices 2431 Bundle0303.v7 :=
  witness% EdenMoment.prices 2431 Zone303.valid7 Bundle0303.v7
private theorem check2431 : test 2431 Bundle0303.v7 (EdenMoment.prices 2431) pk2431.result = true := by decide +kernel
theorem ok2431 : Done EdenMoment.prices 2431 := ⟨Bundle0303.v7,pk2431,check2431⟩
theorem ready : Complete prices 2428 2432 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2428) (EdenMoment.single ok2429)) (EdenMoment.merge (EdenMoment.single ok2430) (EdenMoment.single ok2431)))
end TiltSeg0607
#print axioms TiltSeg0607.ready
