import TiltDB
import TiltImport
import Zone0607
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1215

private noncomputable def pk4860 : Packet EdenMoment.prices 4860 Bundle0607.v4 :=
  witness% EdenMoment.prices 4860 Zone607.valid4 Bundle0607.v4
private theorem check4860 : test 4860 Bundle0607.v4 (EdenMoment.prices 4860) pk4860.result = true := by decide +kernel
theorem ok4860 : Done EdenMoment.prices 4860 := ⟨Bundle0607.v4,pk4860,check4860⟩

private noncomputable def pk4861 : Packet EdenMoment.prices 4861 Bundle0607.v5 :=
  witness% EdenMoment.prices 4861 Zone607.valid5 Bundle0607.v5
private theorem check4861 : test 4861 Bundle0607.v5 (EdenMoment.prices 4861) pk4861.result = true := by decide +kernel
theorem ok4861 : Done EdenMoment.prices 4861 := ⟨Bundle0607.v5,pk4861,check4861⟩

private noncomputable def pk4862 : Packet EdenMoment.prices 4862 Bundle0607.v6 :=
  witness% EdenMoment.prices 4862 Zone607.valid6 Bundle0607.v6
private theorem check4862 : test 4862 Bundle0607.v6 (EdenMoment.prices 4862) pk4862.result = true := by decide +kernel
theorem ok4862 : Done EdenMoment.prices 4862 := ⟨Bundle0607.v6,pk4862,check4862⟩

private noncomputable def pk4863 : Packet EdenMoment.prices 4863 Bundle0607.v7 :=
  witness% EdenMoment.prices 4863 Zone607.valid7 Bundle0607.v7
private theorem check4863 : test 4863 Bundle0607.v7 (EdenMoment.prices 4863) pk4863.result = true := by decide +kernel
theorem ok4863 : Done EdenMoment.prices 4863 := ⟨Bundle0607.v7,pk4863,check4863⟩
theorem ready : Complete prices 4860 4864 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4860) (EdenMoment.single ok4861)) (EdenMoment.merge (EdenMoment.single ok4862) (EdenMoment.single ok4863)))
end TiltSeg1215
#print axioms TiltSeg1215.ready
