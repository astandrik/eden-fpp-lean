import TiltDB
import TiltImport
import Zone0610
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1221

private noncomputable def pk4884 : Packet EdenMoment.prices 4884 Bundle0610.v4 :=
  witness% EdenMoment.prices 4884 Zone610.valid4 Bundle0610.v4
private theorem check4884 : test 4884 Bundle0610.v4 (EdenMoment.prices 4884) pk4884.result = true := by decide +kernel
theorem ok4884 : Done EdenMoment.prices 4884 := ⟨Bundle0610.v4,pk4884,check4884⟩

private noncomputable def pk4885 : Packet EdenMoment.prices 4885 Bundle0610.v5 :=
  witness% EdenMoment.prices 4885 Zone610.valid5 Bundle0610.v5
private theorem check4885 : test 4885 Bundle0610.v5 (EdenMoment.prices 4885) pk4885.result = true := by decide +kernel
theorem ok4885 : Done EdenMoment.prices 4885 := ⟨Bundle0610.v5,pk4885,check4885⟩

private noncomputable def pk4886 : Packet EdenMoment.prices 4886 Bundle0610.v6 :=
  witness% EdenMoment.prices 4886 Zone610.valid6 Bundle0610.v6
private theorem check4886 : test 4886 Bundle0610.v6 (EdenMoment.prices 4886) pk4886.result = true := by decide +kernel
theorem ok4886 : Done EdenMoment.prices 4886 := ⟨Bundle0610.v6,pk4886,check4886⟩

private noncomputable def pk4887 : Packet EdenMoment.prices 4887 Bundle0610.v7 :=
  witness% EdenMoment.prices 4887 Zone610.valid7 Bundle0610.v7
private theorem check4887 : test 4887 Bundle0610.v7 (EdenMoment.prices 4887) pk4887.result = true := by decide +kernel
theorem ok4887 : Done EdenMoment.prices 4887 := ⟨Bundle0610.v7,pk4887,check4887⟩
theorem ready : Complete prices 4884 4888 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4884) (EdenMoment.single ok4885)) (EdenMoment.merge (EdenMoment.single ok4886) (EdenMoment.single ok4887)))
end TiltSeg1221
#print axioms TiltSeg1221.ready
