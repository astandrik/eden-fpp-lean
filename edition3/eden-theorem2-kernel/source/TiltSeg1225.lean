import TiltDB
import TiltImport
import Zone0612
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1225

private noncomputable def pk4900 : Packet EdenMoment.prices 4900 Bundle0612.v4 :=
  witness% EdenMoment.prices 4900 Zone612.valid4 Bundle0612.v4
private theorem check4900 : test 4900 Bundle0612.v4 (EdenMoment.prices 4900) pk4900.result = true := by decide +kernel
theorem ok4900 : Done EdenMoment.prices 4900 := ⟨Bundle0612.v4,pk4900,check4900⟩

private noncomputable def pk4901 : Packet EdenMoment.prices 4901 Bundle0612.v5 :=
  witness% EdenMoment.prices 4901 Zone612.valid5 Bundle0612.v5
private theorem check4901 : test 4901 Bundle0612.v5 (EdenMoment.prices 4901) pk4901.result = true := by decide +kernel
theorem ok4901 : Done EdenMoment.prices 4901 := ⟨Bundle0612.v5,pk4901,check4901⟩

private noncomputable def pk4902 : Packet EdenMoment.prices 4902 Bundle0612.v6 :=
  witness% EdenMoment.prices 4902 Zone612.valid6 Bundle0612.v6
private theorem check4902 : test 4902 Bundle0612.v6 (EdenMoment.prices 4902) pk4902.result = true := by decide +kernel
theorem ok4902 : Done EdenMoment.prices 4902 := ⟨Bundle0612.v6,pk4902,check4902⟩

private noncomputable def pk4903 : Packet EdenMoment.prices 4903 Bundle0612.v7 :=
  witness% EdenMoment.prices 4903 Zone612.valid7 Bundle0612.v7
private theorem check4903 : test 4903 Bundle0612.v7 (EdenMoment.prices 4903) pk4903.result = true := by decide +kernel
theorem ok4903 : Done EdenMoment.prices 4903 := ⟨Bundle0612.v7,pk4903,check4903⟩
theorem ready : Complete prices 4900 4904 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4900) (EdenMoment.single ok4901)) (EdenMoment.merge (EdenMoment.single ok4902) (EdenMoment.single ok4903)))
end TiltSeg1225
#print axioms TiltSeg1225.ready
