import TiltDB
import TiltImport
import Zone0277
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0555

private noncomputable def pk2220 : Packet EdenMoment.prices 2220 Bundle0277.v4 :=
  witness% EdenMoment.prices 2220 Zone277.valid4 Bundle0277.v4
private theorem check2220 : test 2220 Bundle0277.v4 (EdenMoment.prices 2220) pk2220.result = true := by decide +kernel
theorem ok2220 : Done EdenMoment.prices 2220 := ⟨Bundle0277.v4,pk2220,check2220⟩

private noncomputable def pk2221 : Packet EdenMoment.prices 2221 Bundle0277.v5 :=
  witness% EdenMoment.prices 2221 Zone277.valid5 Bundle0277.v5
private theorem check2221 : test 2221 Bundle0277.v5 (EdenMoment.prices 2221) pk2221.result = true := by decide +kernel
theorem ok2221 : Done EdenMoment.prices 2221 := ⟨Bundle0277.v5,pk2221,check2221⟩

private noncomputable def pk2222 : Packet EdenMoment.prices 2222 Bundle0277.v6 :=
  witness% EdenMoment.prices 2222 Zone277.valid6 Bundle0277.v6
private theorem check2222 : test 2222 Bundle0277.v6 (EdenMoment.prices 2222) pk2222.result = true := by decide +kernel
theorem ok2222 : Done EdenMoment.prices 2222 := ⟨Bundle0277.v6,pk2222,check2222⟩

private noncomputable def pk2223 : Packet EdenMoment.prices 2223 Bundle0277.v7 :=
  witness% EdenMoment.prices 2223 Zone277.valid7 Bundle0277.v7
private theorem check2223 : test 2223 Bundle0277.v7 (EdenMoment.prices 2223) pk2223.result = true := by decide +kernel
theorem ok2223 : Done EdenMoment.prices 2223 := ⟨Bundle0277.v7,pk2223,check2223⟩
theorem ready : Complete prices 2220 2224 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2220) (EdenMoment.single ok2221)) (EdenMoment.merge (EdenMoment.single ok2222) (EdenMoment.single ok2223)))
end TiltSeg0555
#print axioms TiltSeg0555.ready
