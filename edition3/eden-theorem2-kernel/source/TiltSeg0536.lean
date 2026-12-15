import TiltDB
import TiltImport
import Zone0268
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0536

private noncomputable def pk2144 : Packet EdenMoment.prices 2144 Bundle0268.v0 :=
  witness% EdenMoment.prices 2144 Zone268.valid0 Bundle0268.v0
private theorem check2144 : test 2144 Bundle0268.v0 (EdenMoment.prices 2144) pk2144.result = true := by decide +kernel
theorem ok2144 : Done EdenMoment.prices 2144 := ⟨Bundle0268.v0,pk2144,check2144⟩

private noncomputable def pk2145 : Packet EdenMoment.prices 2145 Bundle0268.v1 :=
  witness% EdenMoment.prices 2145 Zone268.valid1 Bundle0268.v1
private theorem check2145 : test 2145 Bundle0268.v1 (EdenMoment.prices 2145) pk2145.result = true := by decide +kernel
theorem ok2145 : Done EdenMoment.prices 2145 := ⟨Bundle0268.v1,pk2145,check2145⟩

private noncomputable def pk2146 : Packet EdenMoment.prices 2146 Bundle0268.v2 :=
  witness% EdenMoment.prices 2146 Zone268.valid2 Bundle0268.v2
private theorem check2146 : test 2146 Bundle0268.v2 (EdenMoment.prices 2146) pk2146.result = true := by decide +kernel
theorem ok2146 : Done EdenMoment.prices 2146 := ⟨Bundle0268.v2,pk2146,check2146⟩

private noncomputable def pk2147 : Packet EdenMoment.prices 2147 Bundle0268.v3 :=
  witness% EdenMoment.prices 2147 Zone268.valid3 Bundle0268.v3
private theorem check2147 : test 2147 Bundle0268.v3 (EdenMoment.prices 2147) pk2147.result = true := by decide +kernel
theorem ok2147 : Done EdenMoment.prices 2147 := ⟨Bundle0268.v3,pk2147,check2147⟩
theorem ready : Complete prices 2144 2148 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2144) (EdenMoment.single ok2145)) (EdenMoment.merge (EdenMoment.single ok2146) (EdenMoment.single ok2147)))
end TiltSeg0536
#print axioms TiltSeg0536.ready
