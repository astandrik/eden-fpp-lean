import TiltDB
import TiltImport
import Zone0275
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0551

private noncomputable def pk2204 : Packet EdenMoment.prices 2204 Bundle0275.v4 :=
  witness% EdenMoment.prices 2204 Zone275.valid4 Bundle0275.v4
private theorem check2204 : test 2204 Bundle0275.v4 (EdenMoment.prices 2204) pk2204.result = true := by decide +kernel
theorem ok2204 : Done EdenMoment.prices 2204 := ⟨Bundle0275.v4,pk2204,check2204⟩

private noncomputable def pk2205 : Packet EdenMoment.prices 2205 Bundle0275.v5 :=
  witness% EdenMoment.prices 2205 Zone275.valid5 Bundle0275.v5
private theorem check2205 : test 2205 Bundle0275.v5 (EdenMoment.prices 2205) pk2205.result = true := by decide +kernel
theorem ok2205 : Done EdenMoment.prices 2205 := ⟨Bundle0275.v5,pk2205,check2205⟩

private noncomputable def pk2206 : Packet EdenMoment.prices 2206 Bundle0275.v6 :=
  witness% EdenMoment.prices 2206 Zone275.valid6 Bundle0275.v6
private theorem check2206 : test 2206 Bundle0275.v6 (EdenMoment.prices 2206) pk2206.result = true := by decide +kernel
theorem ok2206 : Done EdenMoment.prices 2206 := ⟨Bundle0275.v6,pk2206,check2206⟩

private noncomputable def pk2207 : Packet EdenMoment.prices 2207 Bundle0275.v7 :=
  witness% EdenMoment.prices 2207 Zone275.valid7 Bundle0275.v7
private theorem check2207 : test 2207 Bundle0275.v7 (EdenMoment.prices 2207) pk2207.result = true := by decide +kernel
theorem ok2207 : Done EdenMoment.prices 2207 := ⟨Bundle0275.v7,pk2207,check2207⟩
theorem ready : Complete prices 2204 2208 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2204) (EdenMoment.single ok2205)) (EdenMoment.merge (EdenMoment.single ok2206) (EdenMoment.single ok2207)))
end TiltSeg0551
#print axioms TiltSeg0551.ready
