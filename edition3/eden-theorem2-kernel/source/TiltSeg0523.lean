import TiltDB
import TiltImport
import Zone0261
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0523

private noncomputable def pk2092 : Packet EdenMoment.prices 2092 Bundle0261.v4 :=
  witness% EdenMoment.prices 2092 Zone261.valid4 Bundle0261.v4
private theorem check2092 : test 2092 Bundle0261.v4 (EdenMoment.prices 2092) pk2092.result = true := by decide +kernel
theorem ok2092 : Done EdenMoment.prices 2092 := ⟨Bundle0261.v4,pk2092,check2092⟩

private noncomputable def pk2093 : Packet EdenMoment.prices 2093 Bundle0261.v5 :=
  witness% EdenMoment.prices 2093 Zone261.valid5 Bundle0261.v5
private theorem check2093 : test 2093 Bundle0261.v5 (EdenMoment.prices 2093) pk2093.result = true := by decide +kernel
theorem ok2093 : Done EdenMoment.prices 2093 := ⟨Bundle0261.v5,pk2093,check2093⟩

private noncomputable def pk2094 : Packet EdenMoment.prices 2094 Bundle0261.v6 :=
  witness% EdenMoment.prices 2094 Zone261.valid6 Bundle0261.v6
private theorem check2094 : test 2094 Bundle0261.v6 (EdenMoment.prices 2094) pk2094.result = true := by decide +kernel
theorem ok2094 : Done EdenMoment.prices 2094 := ⟨Bundle0261.v6,pk2094,check2094⟩

private noncomputable def pk2095 : Packet EdenMoment.prices 2095 Bundle0261.v7 :=
  witness% EdenMoment.prices 2095 Zone261.valid7 Bundle0261.v7
private theorem check2095 : test 2095 Bundle0261.v7 (EdenMoment.prices 2095) pk2095.result = true := by decide +kernel
theorem ok2095 : Done EdenMoment.prices 2095 := ⟨Bundle0261.v7,pk2095,check2095⟩
theorem ready : Complete prices 2092 2096 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2092) (EdenMoment.single ok2093)) (EdenMoment.merge (EdenMoment.single ok2094) (EdenMoment.single ok2095)))
end TiltSeg0523
#print axioms TiltSeg0523.ready
