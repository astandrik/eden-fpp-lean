import TiltDB
import TiltImport
import Zone0259
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0519

private noncomputable def pk2076 : Packet EdenMoment.prices 2076 Bundle0259.v4 :=
  witness% EdenMoment.prices 2076 Zone259.valid4 Bundle0259.v4
private theorem check2076 : test 2076 Bundle0259.v4 (EdenMoment.prices 2076) pk2076.result = true := by decide +kernel
theorem ok2076 : Done EdenMoment.prices 2076 := ⟨Bundle0259.v4,pk2076,check2076⟩

private noncomputable def pk2077 : Packet EdenMoment.prices 2077 Bundle0259.v5 :=
  witness% EdenMoment.prices 2077 Zone259.valid5 Bundle0259.v5
private theorem check2077 : test 2077 Bundle0259.v5 (EdenMoment.prices 2077) pk2077.result = true := by decide +kernel
theorem ok2077 : Done EdenMoment.prices 2077 := ⟨Bundle0259.v5,pk2077,check2077⟩

private noncomputable def pk2078 : Packet EdenMoment.prices 2078 Bundle0259.v6 :=
  witness% EdenMoment.prices 2078 Zone259.valid6 Bundle0259.v6
private theorem check2078 : test 2078 Bundle0259.v6 (EdenMoment.prices 2078) pk2078.result = true := by decide +kernel
theorem ok2078 : Done EdenMoment.prices 2078 := ⟨Bundle0259.v6,pk2078,check2078⟩

private noncomputable def pk2079 : Packet EdenMoment.prices 2079 Bundle0259.v7 :=
  witness% EdenMoment.prices 2079 Zone259.valid7 Bundle0259.v7
private theorem check2079 : test 2079 Bundle0259.v7 (EdenMoment.prices 2079) pk2079.result = true := by decide +kernel
theorem ok2079 : Done EdenMoment.prices 2079 := ⟨Bundle0259.v7,pk2079,check2079⟩
theorem ready : Complete prices 2076 2080 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2076) (EdenMoment.single ok2077)) (EdenMoment.merge (EdenMoment.single ok2078) (EdenMoment.single ok2079)))
end TiltSeg0519
#print axioms TiltSeg0519.ready
