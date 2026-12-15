import TiltDB
import TiltImport
import Zone0237
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0475

private noncomputable def pk1900 : Packet EdenMoment.prices 1900 Bundle0237.v4 :=
  witness% EdenMoment.prices 1900 Zone237.valid4 Bundle0237.v4
private theorem check1900 : test 1900 Bundle0237.v4 (EdenMoment.prices 1900) pk1900.result = true := by decide +kernel
theorem ok1900 : Done EdenMoment.prices 1900 := ⟨Bundle0237.v4,pk1900,check1900⟩

private noncomputable def pk1901 : Packet EdenMoment.prices 1901 Bundle0237.v5 :=
  witness% EdenMoment.prices 1901 Zone237.valid5 Bundle0237.v5
private theorem check1901 : test 1901 Bundle0237.v5 (EdenMoment.prices 1901) pk1901.result = true := by decide +kernel
theorem ok1901 : Done EdenMoment.prices 1901 := ⟨Bundle0237.v5,pk1901,check1901⟩

private noncomputable def pk1902 : Packet EdenMoment.prices 1902 Bundle0237.v6 :=
  witness% EdenMoment.prices 1902 Zone237.valid6 Bundle0237.v6
private theorem check1902 : test 1902 Bundle0237.v6 (EdenMoment.prices 1902) pk1902.result = true := by decide +kernel
theorem ok1902 : Done EdenMoment.prices 1902 := ⟨Bundle0237.v6,pk1902,check1902⟩

private noncomputable def pk1903 : Packet EdenMoment.prices 1903 Bundle0237.v7 :=
  witness% EdenMoment.prices 1903 Zone237.valid7 Bundle0237.v7
private theorem check1903 : test 1903 Bundle0237.v7 (EdenMoment.prices 1903) pk1903.result = true := by decide +kernel
theorem ok1903 : Done EdenMoment.prices 1903 := ⟨Bundle0237.v7,pk1903,check1903⟩
theorem ready : Complete prices 1900 1904 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1900) (EdenMoment.single ok1901)) (EdenMoment.merge (EdenMoment.single ok1902) (EdenMoment.single ok1903)))
end TiltSeg0475
#print axioms TiltSeg0475.ready
