import TiltDB
import TiltImport
import Zone0274
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0549

private noncomputable def pk2196 : Packet EdenMoment.prices 2196 Bundle0274.v4 :=
  witness% EdenMoment.prices 2196 Zone274.valid4 Bundle0274.v4
private theorem check2196 : test 2196 Bundle0274.v4 (EdenMoment.prices 2196) pk2196.result = true := by decide +kernel
theorem ok2196 : Done EdenMoment.prices 2196 := ⟨Bundle0274.v4,pk2196,check2196⟩

private noncomputable def pk2197 : Packet EdenMoment.prices 2197 Bundle0274.v5 :=
  witness% EdenMoment.prices 2197 Zone274.valid5 Bundle0274.v5
private theorem check2197 : test 2197 Bundle0274.v5 (EdenMoment.prices 2197) pk2197.result = true := by decide +kernel
theorem ok2197 : Done EdenMoment.prices 2197 := ⟨Bundle0274.v5,pk2197,check2197⟩

private noncomputable def pk2198 : Packet EdenMoment.prices 2198 Bundle0274.v6 :=
  witness% EdenMoment.prices 2198 Zone274.valid6 Bundle0274.v6
private theorem check2198 : test 2198 Bundle0274.v6 (EdenMoment.prices 2198) pk2198.result = true := by decide +kernel
theorem ok2198 : Done EdenMoment.prices 2198 := ⟨Bundle0274.v6,pk2198,check2198⟩

private noncomputable def pk2199 : Packet EdenMoment.prices 2199 Bundle0274.v7 :=
  witness% EdenMoment.prices 2199 Zone274.valid7 Bundle0274.v7
private theorem check2199 : test 2199 Bundle0274.v7 (EdenMoment.prices 2199) pk2199.result = true := by decide +kernel
theorem ok2199 : Done EdenMoment.prices 2199 := ⟨Bundle0274.v7,pk2199,check2199⟩
theorem ready : Complete prices 2196 2200 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2196) (EdenMoment.single ok2197)) (EdenMoment.merge (EdenMoment.single ok2198) (EdenMoment.single ok2199)))
end TiltSeg0549
#print axioms TiltSeg0549.ready
