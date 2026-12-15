import TiltDB
import TiltImport
import Zone0365
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0731

private noncomputable def pk2924 : Packet EdenMoment.prices 2924 Bundle0365.v4 :=
  witness% EdenMoment.prices 2924 Zone365.valid4 Bundle0365.v4
private theorem check2924 : test 2924 Bundle0365.v4 (EdenMoment.prices 2924) pk2924.result = true := by decide +kernel
theorem ok2924 : Done EdenMoment.prices 2924 := ⟨Bundle0365.v4,pk2924,check2924⟩

private noncomputable def pk2925 : Packet EdenMoment.prices 2925 Bundle0365.v5 :=
  witness% EdenMoment.prices 2925 Zone365.valid5 Bundle0365.v5
private theorem check2925 : test 2925 Bundle0365.v5 (EdenMoment.prices 2925) pk2925.result = true := by decide +kernel
theorem ok2925 : Done EdenMoment.prices 2925 := ⟨Bundle0365.v5,pk2925,check2925⟩

private noncomputable def pk2926 : Packet EdenMoment.prices 2926 Bundle0365.v6 :=
  witness% EdenMoment.prices 2926 Zone365.valid6 Bundle0365.v6
private theorem check2926 : test 2926 Bundle0365.v6 (EdenMoment.prices 2926) pk2926.result = true := by decide +kernel
theorem ok2926 : Done EdenMoment.prices 2926 := ⟨Bundle0365.v6,pk2926,check2926⟩

private noncomputable def pk2927 : Packet EdenMoment.prices 2927 Bundle0365.v7 :=
  witness% EdenMoment.prices 2927 Zone365.valid7 Bundle0365.v7
private theorem check2927 : test 2927 Bundle0365.v7 (EdenMoment.prices 2927) pk2927.result = true := by decide +kernel
theorem ok2927 : Done EdenMoment.prices 2927 := ⟨Bundle0365.v7,pk2927,check2927⟩
theorem ready : Complete prices 2924 2928 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2924) (EdenMoment.single ok2925)) (EdenMoment.merge (EdenMoment.single ok2926) (EdenMoment.single ok2927)))
end TiltSeg0731
#print axioms TiltSeg0731.ready
