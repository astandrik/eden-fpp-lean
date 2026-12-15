import TiltDB
import TiltImport
import Zone0112
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0225

private noncomputable def pk900 : Packet EdenMoment.prices 900 Bundle0112.v4 :=
  witness% EdenMoment.prices 900 Zone112.valid4 Bundle0112.v4
private theorem check900 : test 900 Bundle0112.v4 (EdenMoment.prices 900) pk900.result = true := by decide +kernel
theorem ok900 : Done EdenMoment.prices 900 := ⟨Bundle0112.v4,pk900,check900⟩

private noncomputable def pk901 : Packet EdenMoment.prices 901 Bundle0112.v5 :=
  witness% EdenMoment.prices 901 Zone112.valid5 Bundle0112.v5
private theorem check901 : test 901 Bundle0112.v5 (EdenMoment.prices 901) pk901.result = true := by decide +kernel
theorem ok901 : Done EdenMoment.prices 901 := ⟨Bundle0112.v5,pk901,check901⟩

private noncomputable def pk902 : Packet EdenMoment.prices 902 Bundle0112.v6 :=
  witness% EdenMoment.prices 902 Zone112.valid6 Bundle0112.v6
private theorem check902 : test 902 Bundle0112.v6 (EdenMoment.prices 902) pk902.result = true := by decide +kernel
theorem ok902 : Done EdenMoment.prices 902 := ⟨Bundle0112.v6,pk902,check902⟩

private noncomputable def pk903 : Packet EdenMoment.prices 903 Bundle0112.v7 :=
  witness% EdenMoment.prices 903 Zone112.valid7 Bundle0112.v7
private theorem check903 : test 903 Bundle0112.v7 (EdenMoment.prices 903) pk903.result = true := by decide +kernel
theorem ok903 : Done EdenMoment.prices 903 := ⟨Bundle0112.v7,pk903,check903⟩
theorem ready : Complete prices 900 904 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok900) (EdenMoment.single ok901)) (EdenMoment.merge (EdenMoment.single ok902) (EdenMoment.single ok903)))
end TiltSeg0225
#print axioms TiltSeg0225.ready
