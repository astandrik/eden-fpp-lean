import TiltDB
import TiltImport
import Zone0257
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0515

private noncomputable def pk2060 : Packet EdenMoment.prices 2060 Bundle0257.v4 :=
  witness% EdenMoment.prices 2060 Zone257.valid4 Bundle0257.v4
private theorem check2060 : test 2060 Bundle0257.v4 (EdenMoment.prices 2060) pk2060.result = true := by decide +kernel
theorem ok2060 : Done EdenMoment.prices 2060 := ⟨Bundle0257.v4,pk2060,check2060⟩

private noncomputable def pk2061 : Packet EdenMoment.prices 2061 Bundle0257.v5 :=
  witness% EdenMoment.prices 2061 Zone257.valid5 Bundle0257.v5
private theorem check2061 : test 2061 Bundle0257.v5 (EdenMoment.prices 2061) pk2061.result = true := by decide +kernel
theorem ok2061 : Done EdenMoment.prices 2061 := ⟨Bundle0257.v5,pk2061,check2061⟩

private noncomputable def pk2062 : Packet EdenMoment.prices 2062 Bundle0257.v6 :=
  witness% EdenMoment.prices 2062 Zone257.valid6 Bundle0257.v6
private theorem check2062 : test 2062 Bundle0257.v6 (EdenMoment.prices 2062) pk2062.result = true := by decide +kernel
theorem ok2062 : Done EdenMoment.prices 2062 := ⟨Bundle0257.v6,pk2062,check2062⟩

private noncomputable def pk2063 : Packet EdenMoment.prices 2063 Bundle0257.v7 :=
  witness% EdenMoment.prices 2063 Zone257.valid7 Bundle0257.v7
private theorem check2063 : test 2063 Bundle0257.v7 (EdenMoment.prices 2063) pk2063.result = true := by decide +kernel
theorem ok2063 : Done EdenMoment.prices 2063 := ⟨Bundle0257.v7,pk2063,check2063⟩
theorem ready : Complete prices 2060 2064 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2060) (EdenMoment.single ok2061)) (EdenMoment.merge (EdenMoment.single ok2062) (EdenMoment.single ok2063)))
end TiltSeg0515
#print axioms TiltSeg0515.ready
